<!--- ==========================================================================

   Template:    SR_MD_downUp.cfm (DU)
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    wof 2.1
       Date:    10/11/18 3:24A Thursday 

Description:    download stock reserve (SR) and master cross reference (MD) from
                acenet and updoad to server
                
      Notes:    from specialOrderListing_mam or something like that
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>DU</TITLE>

<CFINCLUDE template="/opa/wof2/menu.inc">

<LINK REL="STYLESHEET" TYPE="text/css" HREF="/styleSheet_admin.css">
<STYLE>
    TD{vertical-align:top;padding:5}
    INPUT{font-family:tahoma;font-size:11px}    
    ul.circle {list-style-type: circle;}
</STYLE>


<CFIF IsDefined("FORM.submit_SR") OR IsDefined("FORM.submit_MD")>
    <CFIF FORM.file_sol NEQ "">
        <CFSETTING requestTimeOut = "3000">

        <CFSET path_destinationFolder       = "C:\Z\opa\">
        <CFSET path_destinationFolder_final = "C:\Z\opa\csv2tsv\">

        <!--- upload ====================================================================== --->
        <CFFILE ACTION="UPLOAD" FILEFIELD="file_sol" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">

        <CFSET fileName_original          = "#CFFILE.serverFile#">
        <CFSET fileName_new               = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "HHmmss") & "_" & fileName_original>
        <CFIF IsDefined("FORM.submit_SR")>
            <CFSET fileName_final             = "tb_SR_current.csv">
        <CFELSE>
            <CFSET fileName_final             = "tb_MD_current.csv">
        </CFIF>    
        <CFSET path_destinationFile_old   = path_destinationFolder       & fileName_original>
        <CFSET path_destinationFile_new   = path_destinationFolder       & fileName_new>
        <CFSET path_destinationFile_final = path_destinationFolder_final & fileName_final>

        <CFIF CFFILE.FileWasSaved EQ "YES"><!--- 
            <CFSET message = "<SPAN style=color:darkgreen><B>" & fileName_original & "</B><BR>was saved as<BR><B>" & fileName_new & "</B><BR>on the server successfully.</SPAN><BR>"> --->
            <CFIF IsDefined("FORM.submit_SR")>
                <CFSET messageSR = "<SPAN style=color:darkgreen;font-weight:bold>Stock Reserve upload successful.</SPAN><BR>">
                <CFSET messageMD = "">
            <CFELSEIF IsDefined("FORM.submit_MD")>
                <CFSET messageSR = "">
                <CFSET messageMD = "<SPAN style=color:darkgreen;font-weight:bold>
                                        MD upload successful.</SPAN><BR><BR><!--- 
                                        <SPAN style=color:black;font-weight:normal> --->
                                        1. text this: ""MD uploaded"" to this number: 4808186691<BR><BR>
                                        2. restart opa1<BR><BR>">
            <CFELSE>
                <CFSET messageSR = "">
                <CFSET messageMD = "">
            </CFIF>    
            <CFSET message2 = "">
        <CFELSE>
            <CFSET messageSR = "<SPAN STYLE=color:red>Nothing was uploaded! Tell Tony.<BR>">
            <CFSET messageMD = "<SPAN STYLE=color:red>Nothing was uploaded! Tell Tony.<BR>">
            <CFSET message2 = "">
            <CFEXIT> 
        </CFIF>

        <!--- rename -------------------------------------------------------------------------->
        <!--- prepend as-is filename with spacetime --->
        <CFFILE ACTION="RENAME" SOURCE="#path_destinationFile_old#" DESTINATION="#path_destinationFile_new#">
        <!--- copy-move-rename-overwrite to csv2tsv folder for further processing --->
        <CFFILE ACTION="COPY"   SOURCE="#path_destinationFile_new#" DESTINATION="#path_destinationFile_final#">

        <!--- ==================================================================================
        now that SR has been uploaded and renamed, need to
        converte to tsv, 
        drop current table (both)
        bcp it into table to use later before downloading MD ---------------------------------->
        <CFIF IsDefined("FORM.submit_SR")>
            <!--- convertCSVtoTSV (does both, actually) --------------------------------------->
            <CFEXECUTE 
                NAME     ="C:\Z\opa\csv2tsv\cd_then_vbs.cmd"
                TIMEOUT  ="420">
            </CFEXECUTE>

            <!--- drop tables, no, empty them (does both, actually) --------------------------->
            <CFQUERY NAME="q_drop" DATASOURCE="#application.bhsOrderInfo1#">
                IF OBJECT_ID('tb_SR_current', 'U') IS NOT NULL --I had only used this when I was testing a lot. I want to raise the error otherwise
                DELETE FROM tb_SR_current;

                IF OBJECT_ID('tb_MD_current', 'U') IS NOT NULL --I had only used this when I was testing a lot. I want to raise the error otherwise
                DELETE FROM tb_MD_current;
            </CFQUERY>

            <!--- bcp ------------------------------------------------------------------------->
            <CFEXECUTE 
                NAME     ="C:\Z\bcp_feeds\opa\runBcp_SR.bat"
                TIMEOUT  ="420" 
                VARIABLE ="var_cmdLineResults">
            </CFEXECUTE>

            <!--- check table ----------------------------------><!--- 
            <CFQUERY NAME="q_SR" DATASOURCE="#application.bhsOrderInfo1#">
                SELECT * 
                FROM tb_SR_current
            </CFQUERY>
            <CFDUMP VAR="#q_SR#" EXPAND="no"> --->
            <!--- displayed in next step so no need for it here --->

        <!--- else it's the MD --->
        <CFELSE>

        </CFIF>    






    <CFELSE>
        <CFSET message = "<SPAN STYLE=color:red>No file was submitted!</SPAN> Tell Tony.">
    </CFIF>
</CFIF>
    <DIV style="padding-top:12"></DIV>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
            <TD CLASS="header">
                DU  (Download/Upload Stock Reserve & MD)</TD>

        <TR>
            <TD>
                Download Stock Reserve and MD from Acenet, then upload to server, in order to 
                later print MD and bin tags.
        <TR>
            <TD>
                <B>Step 1.) Download SR</B><br>
                <OL>
                    <LI>go to <A HREF="https://acenet.aceservices.com/" target="_blank">Acenet</A>, "Manage Product", "Order Management", click "<B>Stock 
                    Reserve Listing</B></LI>

                    <LI>click export excel icon <IMG src="excel-export.svg" width="26" height="35" style="vertical-align: text-top;"></LI>
                        <OL type="a">
                            <LI>select "<B>Text</B>" then hit <B>OK</B> button</LI>
                            <LI>bottom left: hit up arrow, click "<B>Show in folder</B>"</LI>
                            <LI><B>right-click</B> on selected file, hold <B>Shift</B> key while clicking 
                                "<B>Copy</B>"</LI>
                        </OL>
                </OL>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
            <TD>
                <B>Step 2.) Upload SR</B><BR>
                    <OL>
                        <LI>
                            hit<B> Ctrl-V</B>, then <B>Enter</B> after clicking this button:
                            <INPUT TYPE="file" NAME="file_sol">
                        </LI>
                        
                        <LI style="padding-top:20">
                            click this button and wait for <B>Step 3.)</B> message to appear:
                            <INPUT 
                            TYPE="Submit" NAME="submit_SR" 
                            VALUE="upload Stock Reserve now" 
                            ONCLICK="this.value='wait for Step 3.) to load...;"></TD>
                        </LI>
                    </OL>

                    
            </TD>
            </FORM>
        </TR>
        <TR>
            <TD>
                <B>Step 3.) SR Confirmation</B><BR>
                <CFIF IsDefined("messageSR")>
                    <BLOCKQUOTE>
                        <CFOUTPUT>#messageSR#</CFOUTPUT>
                    </BLOCKQUOTE>
                </CFIF>    
                <BR><BR><!--- 
                If this looks right, proceed to step 4<BR>
                <CFQUERY NAME="q_SR" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT * 
                    FROM tb_SR_current
                </CFQUERY>
                <CFDUMP VAR="#q_SR#" EXPAND="no"> --->
            <!--- displayed in next step so no need for it here --->
        </TR>
   
        <TR>
            <TD>
                <B>Step 4.) Download MD</B><BR>
                <!--- so as to not show last week's ST? --->
                <CFIF IsDefined("FORM.submit_SR") OR IsDefined("FORM.submit_MD")>
                    <OL>
                        <LI>go to Acenet, "Manage Product", "Order Management", click "<B>Management & Receiving 
                        Docs"</B></LI>
                        <LI>on left, under "Receiving Docs", click "<B>Master Cross Reference</B>" 
                        <LI>in "Delivery Date" column, click <B>today's date</B>                        
                            <UL type="square">
                                <LI>if today's date doesn't appear yet, abort. try again later</LI>
                            </UL>
                        <LI style="color:blue">confirm that the "Total Lines" (bottom left-hand corner) is greater than
                            the "Lines" in the text/email from Tuesday's order confirmation.</LI>                       
                            <UL type="square"> 
                                <LI>if "Total Lines" is less than "Lines", look in "Outs and Exceptions" (in left menu). If adding these brings the total over, proceed. (otherwise, if adding both "Total Lines" is still less than "Lines", abort. try again later)</LI>
                                <UL type="disc">
                                    <LI>go back: on left, under "Receiving Docs", click "Master Cross Reference" </LI></UL>
                            </UL>


                        <LI>next to the comlumn header <B>"Item Type"</B>, click the little <B>down arrow</B> to bring 
                        all the "R"s to the top ("R list")  
                            <UL type="square">
                                <LI>if there are no "R"s, abort. try again later</LI>
                            </UL>
                        </LI>



                        <!--- ================================================================= --->
                        <LI>confirm each of the following SKUs appear in the "R" list (check off)
                            <CFQUERY NAME="q_thisWeeksSR" DATASOURCE="#application.bhsOrderInfo1#">
                                SELECT
                                    SKU               AS sku,
                                    [Description]     AS descc,
                                    EachesOrdered     AS qoo,
                                    DesiredRetail     AS opaRetail,

                                    DateSubmitted     AS dtSubmitted,                                
                                    Comments          AS comments, 
                                    LogonID           AS ahole
                                    
                                FROM tb_SR_current
                                WHERE ExpectedDeliveryDate = FORMAT(                CURRENT_TIMESTAMP ,'MMM dd yyyy') --today
                                OR    ExpectedDeliveryDate = FORMAT(DATEADD(hh, 24, CURRENT_TIMESTAMP),'MMM dd yyyy') --tomorrow
                                OR    ExtractDate          = FORMAT(DATEADD(hh, -48, CURRENT_TIMESTAMP),'MMM dd yyyy') --mon (if now is wed)
                                -- OR    ExpectedDeliveryDate = 'SEP 29 2022' --custom
                                -- WHERE [Expected Delivery Date] = '12/28/2018'
                                -- OR    [Expected Delivery Date] = FORMAT(DATEADD(hh, 24, '9/29/2022'),'MM/dd/yyyy') --tomorrow
                                -- ORDER BY dtSubmitted ASC
                                ORDER BY CAST(DateSubmitted AS datetime) ASC
                            </CFQUERY>
                            <blockquote>
                                <STYLE>
                                   TABLE.thisOneT{border-collapse: collapse;}
                                   TD.thisOneD   {padding:1;font-family:tahoma;font-size:10px;border:1px solid gray;border-collapse: collapse;vertical-align: middle;white-space: nowrap;}
                                </STYLE>
                                <TABLE class="thisOneT">
                                        <TR>
                                            <TD class="thisOneD">
                                               </TD>
                                            <TD class="thisOneD">
                                                sku </TD>
                                            <TD class="thisOneD">
                                                qoo </TD>
                                            <TD class="thisOneD">
                                                descc </TD>
                                            <TD class="thisOneD">
                                                opaRetail</TD>
                                            <TD class="thisOneD">
                                                dtSubmitted</TD>
                                            <TD class="thisOneD">   
                                                comments</TD>
                                            <TD class="thisOneD">
                                                ahole</TD>
                                        </TR>
                                    <CFOUTPUT query="q_thisWeeksSR">
                                        <TR>
                                            <TD class="thisOneD">
                                               <INPUT type="checkbox" xstyle="position:relative;top:0px"></TD>
                                            <TD class="thisOneD">
                                                #sku#</TD>
                                            <TD class="thisOneD" align="center" style="padding-left:4;padding-right:4">
                                                &nbsp;#qoo# </TD>
                                            <TD class="thisOneD" style="padding-left:4;padding-right:4">
                                                #descc# </TD>
                                            <TD class="thisOneD" align="right" style="padding-left:4;padding-right:4">
                                                #opaRetail#</TD>
                                            <TD class="thisOneD">
                                                #dtSubmitted#</TD>
                                            <TD class="thisOneD">
                                                #comments#</TD>
                                            <TD class="thisOneD">
                                                #ahole#</TD>
                                        </TR>
                                    </CFOUTPUT>
                                    <TR>
                                        <TD colspan="8">
                                            <UL type="disc">
                                                <LI>if most are missing, abort. try again later
                                                <LI>if only one or two are missing, look in "Outs and Exceptions" (in left menu). if not
                                                    there either, abort. try again later.</TD>
                                    </TR>
                                </TABLE>
                            </blockquote>

                        <!--- ================================================================= --->
                        </LI>


                        <LI>on left, under "Receiving Docs", click "<B>Master Cross Reference</B>" 
                        (to put back in original sort order)

                        <LI>hit <B>Export</B></LI>
                            <OL type="a">
                                <LI>select "<B>text</B>" then hit <B>ok</B> button</LI>
                                <LI>bottom left: hit up arrow, click "<B>Show in folder</B>"</LI>
                                <LI><B>right-click</B> on selected file, hold <B>Shift</B> key while clicking 
                                    "<B>Copy</B>"</LI>
                            </OL>
                    </OL>
                </CFIF>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
            <TD>
                <B>Step 5.)</B><BR>
                    <OL>
                        <LI>
                            hit<B> Ctrl-V</B>, then <B>Enter</B> after clicking this button:
                            <INPUT TYPE="file" NAME="file_sol">
                        </LI>
                        
                        <LI style="padding-top:20">
                            click this button and wait for <B>Step 6.)</B> message to appear:
                            <INPUT 
                            TYPE="Submit" NAME="submit_MD" 
                            VALUE="upload MD now" 
                            ONCLICK="this.value='wait for Step 6.) to load...;"></TD>
                        </LI>
                    </OL>

                    
            </TD>
            </FORM>
        </TR>
        <TR>
            <TD>
                <B>Step 6.)</B><BR>
                <CFIF IsDefined("messageMD")>
                    <BLOCKQUOTE>
                        <CFOUTPUT>#messageMD#</CFOUTPUT>
                    </BLOCKQUOTE>
                </CFIF>    
        </TR>


    </TABLE>
