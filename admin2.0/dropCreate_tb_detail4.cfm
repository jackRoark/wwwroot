<!--- ==========================================================================

Template:           dropCreate_tb_detail4.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               Tony 12/15/16 4:02P Thursday  

Description:        insert everything from cat2 into tb_detail4

Notes:              like this: 
                    1.) extract
                    2.) remove headers & shit lines
                    3.) drop it, create it TEMP  <--new
                    4.) fill it via bcp
                    5.) drop/create tb_detail4 <--new
                    6.) fill it from TEMP <--new

                    see "cats flow" onenote
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<TITLE>tb_4</TITLE>
<STYLE>
    BODY{font-family: verdana}
</STYLE>
<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_4</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<!--- 444444444444444444444444444444444444444444444444444444444444444444444 --->
<CFIF IsDefined("URL.bcpFillIt")>
    <CFQUERY NAME="q_emptyQ" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_detail4
    </CFQUERY>  <!--- 
    why the fuck is 1 being returned
    <CFDUMP VAR="#q_emptyQ.RecordCount#" EXPAND="yes"><CFEXIT> --> because it's COUNT(*), not *, dumbass--->
    <CFIF q_emptyQ.numberOfRows GT 0>
        <DIV STYLE="color: red;">there are already <CFOUTPUT>#NumberFormat(q_emptyQ.numberOfRows,'___,__,___')#</CFOUTPUT> rows in tb4! WFT are you doing?</DIV>
        <CFEXIT>
    <CFELSE>
        <CFOUTPUT>#q_emptyQ.RecordCount#</CFOUTPUT>
    </CFIF>    
    1.) Wait about <!--- 17 seconds  --->4 minutes for box to appear below:<BR>
    <CFOUTPUT>#Now()#</CFOUTPUT><BR>
    <CFFLUSH>
    <TEXTAREA STYLE="width:400;height:100;" readonly>
        <CFEXECUTE <!--- 
            NAME     ="c:\WINDOWS\system32\cmd.exe"  ---><!--- 
            NAME     ="C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" --->
            NAME     ="C:\Z\extractedCat2Cat1\runBcp_live_cat2.bat"<!--- 
            ARGUMENTS="/c C:\Z\extractedCat2Cat1\runBcp_live_cat2.bat"  ---><!--- 
            ARGUMENTS="C:\Z\extractedCat2Cat1\runBcp_live_cat2.bat"  --->
            TIMEOUT  ="600" <!--- 
            VARIABLE ="var_cmdLineResults" --->
            errorVariable="errorv">
        </CFEXECUTE>
    </TEXTAREA><!--- <BR>
    <cfif len(errorv)> Handle the error... <CFOUTPUT>#errorv#</CFOUTPUT><cfelse> Handle the good result... </cfif><!---  --->
     ---><BR><BR>
    <!--- confirm no errors in error_cat2_noBullshit.txt --->
    <CFFILE action="read" file="C:\Z\extractedCat2Cat1\error_cat2_noBullshit.txt" variable="var_errorFile">
        <CFIF Len(var_errorFile) GT 1>
            <H1 style="color:red">ERROR! TELL TONY!</H1>
        <CFELSE>
            (no errors)
        </CFIF>   
        <CFOUTPUT><pre>#var_errorFile#</pre></CFOUTPUT><BR>
    2.) Copy the last 4 lines from the box above and IM to Tony
    <CFOUTPUT>#Now()#</CFOUTPUT><BR>
    <BR><BR>
    3.) Make sure the number of "rows copied" above is the same as the number of "fresh rows" below (click <U STYLE="cursor:hand" ID="id_span_tb4NewCount">here</U> to see):

    <DIV align=left ID="id_div_tb4NewCount" style="width:200;align:left" ONCLICK="this.select()">
        <BR>&nbsp;<BR>
    </DIV> 
    <SCRIPT>
        $( "#id_span_tb4NewCount" ).click(function() {
            $("#id_div_tb4NewCount").html("Please wait...");
            $("#id_div_tb4NewCount").css({"border":"1px solid green", "background-color":"lightgreen"});
            $("#id_div_tb4NewCount").load('dropCreate_tb_detail4_tb4NewCount.cfm'); 
            //$("#id_div_tb4NewCount").html("See below:");                   
        });
        // $( "#id_div_tb4NewCount" ).click(function() {
        //     $("#id_div_tb4NewCount").html("Please wait...");
        //     $("#id_div_tb4NewCount").css({"border":"1px solid green", "background-color":"lightgreen"});
        //     $("#id_div_tb4NewCount").load('dropCreate_tb_detail4_tb4NewCount.cfm');                    
        // });
    </SCRIPT>
    <BR><!--- 
        <BLOCKQUOTE>
            <!--- if not, click this button:<BR>
                <button onclick="var ifr=document.getElementsByName('Right')[0]; ifr.src=ifr.src;">
                    Refresh Iframe</button><BR> --->
            a.) If they are equal, copy green message and IM to Tony
            <BR>    <BR>or<BR><BR>
            b.) If they are NOT equal, start over from <A HREF="dropCreate_tb_detail4.cfm">here</A>
        </BLOCKQUOTE> --->
    4.) Copy contents of green box and send to Tony <BR><BR>
    5.) Close this window  and go back to DT
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(4 of 4)</SPAN>
<!--- 333333333333333333333333333333333333333333333333333333333333333333333 --->
<CFELSEIF IsDefined("URL.go")>
    <CFQUERY NAME="q_dropCreate" DATASOURCE="#application.bhs_inventory1#">
        IF OBJECT_ID('dbo.tb_detail4', 'U') IS NOT NULL
          DROP TABLE tb_detail4; 

        CREATE TABLE tb_detail4(
            vc_sku                 varchar  (7),
            ch_rsc                 char     (4),
            ch_articleStatus       char     (1),
            vc_shortDesc           varchar (50),
            vc_mfg                 varchar (50),
            si_om                  smallint,
            si_retailUnits         smallint,

            dc_length              decimal (4,1),
            dc_width               decimal (4,1),
            dc_height              decimal (4,1),
            dc_cubic               decimal (7,4),<!--- 131.2510 --->
         -- dc_weight              decimal (5,1),<!--- 4350.0 --->    --the fuckheads are rounding here, hence the 0.0 for items that weigh less than 0.05 (ex: 5988662, 5767397)
            dc_weight              decimal (8,4),<!--- 4350.0000 ---> --in hopes that they fix one day, 

            si_rscQty              int,          <!--- formerly smallint, hence "si_" --->
            ch_expectedArrivalDate char      (8),
            sm_eachCost            smallmoney,
            vc_priceStrategy       varchar   (2),
            sm_aceRetail           smallmoney,

            sm_level1              smallmoney,
            sm_level2              smallmoney,
            sm_ahCom               smallmoney,
            ch_velocity            char      (1),
            vc_GTIN                varchar  (14),
                
            vc_vendorNumber        varchar (5),
            ch_commGroup           char    (2), 
            ch_merchClass          char    (3),
            ch_prodGroup           char    (2),
            vc_prodDefinition      varchar (2),

            ch_discoveryItem       char     (1),
            ch_lastPurchaseDate    varchar (8),
            ch_countryOfOrigin     char (2)    
        );

        -- https://grok.com/c/7df470c8-8d59-4046-9578-3a2e6389740b?rid=91011e4e-2def-4c84-8437-159994878b60
        CREATE NONCLUSTERED INDEX IX_tb_detail4_vc_sku_ch_rsc 
        ON tb_detail4 (vc_sku, ch_rsc)
        INCLUDE (si_rscQty);
    </CFQUERY> 

    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_detail4
    </CFQUERY>  
    total rows in tb_4 -->  <SPAN style="color:red"><CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT></SPAN><BR><BR>
    if the red number above = 0, click here:<BR>
    <A HREF="?bcpFillIt">bcpFillIt execute runBcp.bat</A><BR>
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(3 of 4)</SPAN>

<!--- 222222222222222222222222222222222222222222222222222222222222222222222 ---> 
<CFELSEIF IsDefined("URL.delHead")>
    takes about 20 sec....<BR>
    <CFFLUSH>
    <CFEXECUTE 
        NAME     ="c:\WINDOWS\system32\cmd.exe" 
        ARGUMENTS="/c C:\Z\extractedCat2Cat1\deleteHeadersAnd3shitSKUs.bat" 
        TIMEOUT  ="180" 
        VARIABLE ="var_cmdLineResults"<!--- 
    outputFile = "C:\Z\theRealTemp\output.txt" ---> >
    </CFEXECUTE> 
    <TEXTAREA STYLE="width:400;height:100;" READONLY><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT></TEXTAREA><BR>
    <BR><BR>
    If the last line of above message says "brilliant",<BR>
    click here:<BR>
    <A HREF="?go">drop/create tb_detail4</A><BR>
   <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(2 of 4)</SPAN>

<!--- 111111111111111111111111111111111111111111111111111111111111111111111 ---> 
<CFELSEIF IsDefined("URL.execute")>
    5 seconds:<BR>
    <CFFLUSH />
    <CFEXECUTE 
        NAME     ="c:\WINDOWS\system32\cmd.exe" 
        ARGUMENTS="/c C:\Z\extractedCat2Cat1\letTheCatsOut.bat" 
        TIMEOUT  ="180" 
        VARIABLE ="var_cmdLineResults"<!--- 
    outputFile = "C:\Z\theRealTemp\output.txt" ---> >
    </CFEXECUTE> 
    <TEXTAREA STYLE="width:400;height:100;" READONLY><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT></TEXTAREA><BR>
    <BR><BR>
    If last line of above message says "All OK",<BR>
    click here: <A HREF="?delHead">del. head.</A><BR>
   <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(1 of 4)</SPAN>

<!--- 000000000000000000000000000000000000000000000000000000000000000000000 --->    
<CFELSE>
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\extractedCat2Cat1\" NAME="fileList_cat2" SORT="datelastmodified ASC" TYPE="file">
    file info:<BR>
    <CFOUTPUT QUERY="fileList_cat2">
        <CFIF FindNoCase("archive_cat2",Left(name, 12),1)>
            #name#, <SPAN style="color:purple">#DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#</SPAN><!--- , #NumberFormat(size/1000,"____._")#k ---><BR>
        </CFIF>
    </CFOUTPUT>
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\extractedCat2Cat1\" NAME="fileList_cats" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_cats">
        <CFIF FindNoCase("archive_cat1",Left(name, 12),1)>
            #name#, <SPAN style="color:blue">#DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#</SPAN><!--- , #NumberFormat(size/1000,"____._")#k ---><BR>
        </CFIF>     
    </CFOUTPUT>
    <BR>
    1.) Confirm the files are from a little while ago<BR><BR>
    2.) Click this button: 
    <INPUT type="button" value="let the cats out"
        onClick="location.href='?execute'; this.disabled=true; this.value='Sending..................'; "><!--- 
            <BR><BR>
            or
            <BR><BR>
            b.) If not, click this button:
            <INPUT TYPE="button" ID="id_button_specialRefresh" value="special refresh"><BR>
            <DIV ID="id_div_specialRefresh" style="color:darkgreen;width:200"></DIV>  
            <SCRIPT>
                $( "#id_button_specialRefresh" ).click(function() {
                    //$("#id_div_specialRefresh").load('killStartGoogleDriveOnServer.cfm');                    
                    //$("#id_div_specialRefresh").css({"border":"1px solid green", "background-color":"lightgreen"});
                    $("#id_button_specialRefresh").val("Please wait 5 seconds for page to refresh....");
                    $("#id_button_specialRefresh").prop('disabled', true);
                    setTimeout(function(){location.href='?<CFOUTPUT>#rand()#</CFOUTPUT>'}, 5000);
                });
            </SCRIPT> --->
   <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(0 of 4)</SPAN>


</CFIF>


<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SCRIPT>
    $("a").click(function() {
        $("a").html("please wait :-)");
        $("a").css('color', 'red');
    });
</SCRIPT>   



