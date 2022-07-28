<!--- ==========================================================================

Template:           admin_loadSpecialOrderListing_mam.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               7/14/2005

Description:        mam's admin for loading special order listings

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<HEAD>
    <TITLE>SOL</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>TD{vertical-align:top;padding:5}
        INPUT{font-family:tahoma;font-size:11px}</STYLE>
    <SCRIPT>
        self.resizeTo(500,800);
        self.moveTo(0,0);
        function openAcenet(url,windoww){
            window.open(url,windoww,'width=770,height=550,screenX=500,screenY=0,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
        }
    </SCRIPT>
</HEAD>
<CFIF IsDefined("FORM.submit_uploadSOL")>

    <CFIF FORM.file_sol NEQ "">
        <CFSETTING requestTimeOut = "3000">
        <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm"><!---
        <CFINCLUDE TEMPLATE="admin_udf_createInvoiceNumber.inc"> --->

        <CFSET path_destinationFolder   = "z:\extractedCat2Cat1\">

        <!--- upload ---------------------------------------------------------->
        <CFFILE ACTION="UPLOAD" FILEFIELD="file_sol" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">

        <CFSET fileName_original        = "#CFFILE.serverFile#">
        <CFSET fileName_new             = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "HHmmss") & "_" & fileName_original>
        <CFSET path_destinationFile_old = path_destinationFolder & fileName_original>
        <CFSET path_destinationFile_new = path_destinationFolder & fileName_new>

        <CFIF CFFILE.FileWasSaved EQ "YES">
            <CFSET message = "<B>" & fileName_original & "</B><BR>was saved as<BR><B>" & fileName_new & "</B><BR>on the BHS server successfully.<BR>">
            <CFSET message2 = "">
        <CFELSE>
            <CFSET message = "<SPAN STYLE=color:red>Nothing was uploaded! Tell Tony.<BR>">
            <CFSET message2 = "">
            <CFEXIT>
        </CFIF>
        <cfparam name="message3" type="string" default="message3: ">
        <cfparam name="message4" type="string" default="message4: ">

        <!--- rename ---------------------------------------------------------->
        <CFFILE ACTION="RENAME" SOURCE="#path_destinationFile_old#" DESTINATION="#path_destinationFile_new#">
        <!--- read and insert/update ------------------------------------------>
        <CFFILE ACTION="READ" FILE="#path_destinationFile_new#" VARIABLE="file_todaysSOL">

        <SCRIPT>
            function copyToClipBoard(thisObject){
                thisObject.innerText = thisObject.value;
                thisValue = thisObject.createTextRange();
                thisValue.execCommand("Copy");
                thisObject.style.backgroundColor = 'FFFFCC';
                alert("Text was copied!");
            }
            function selectThis(thisObject){
                thisObject.select();
            }
        </SCRIPT>
        <STYLE>BODY,TD{font-size:10px;font-family:tahoma;white-space: nowrap}</STYLE>
        <DIV ALIGN="center" STYLE="padding:150"></DIV>
        <TABLE CELLPADDING="1" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
            <TR>
                <TD>CustomerPON</TD>
                <TD>StockNumber</TD>
                <TD>OrdQty</TD>
                <TD>TotalCost</TD>
                <TD>MFGNumber</TD>
                <TD>CreateDate</TD>
                <TD>ExtractDate</TD>
                <TD>OrderNum</TD>
                <TD>RSC</TD>
                <TD>ShippingMethod</TD>
                <TD>UPSTrackingN</TD>
                <TD>ShippingPickupInfo</TD>
                <TD>aceInvoiceNumber_acenet</TD>
                <TD>vendorName</TD>
                <TD>CommentsStorePON</TD>
                <TD>LogonID</TD>
            </TR>
        <CFSET counterInserted = 0>
        <CFSET counterUpdated = 0>
        <CFLOOP index="record" list="#file_todaysSOL#" delimiters="#chr(10)##chr(13)#">

                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  ",",  "~|",  "all")>

                <!--- for when ace idiots make changes --->
                <CFSET length = ListLen(record,"~")>
                <CFIF length NEQ 17><!--- 16 + 1 comma at end --->
                        <SPAN style="font-size:24px;color:red;">ACE CHANGED SOL AGAIN! TELL TONY!</SPAN><br />
                        <cfoutput>
                            <B>#length#</B> instead of 17<br />
                            #Replace(ListGetAt(record,1,","),"~|","--A<br />B--","all")#
                        </cfoutput>
                        <CFEXIT>
                </CFIF>

                <!---don't get first line which has column names (first heading had # which was fucking things up) --->
                <!--- see http://spreadsheets.google.com/a/buyhardwaresupplies.com/ccc?key=tAWOABbxX_1Ce_XYjrVaUMA&hl=en --->
                <CFIF Left(ListGetAt(record,1,"~"),3) NEQ "Cus">

                    <CFSCRIPT>
                            this_CustomerPON             = Replace(ListGetAt(record,1,"~"),"|","","all");    
                            this_StockNumber             = Replace(ListGetAt(record,2,"~"),"|","","all");
                            this_OrdQty                  = Replace(ListGetAt(record,3,"~"),"|","","all");
                            this_TotalCost               = Replace(ListGetAt(record,4,"~"),"|","","all");
                            this_MFGNumber               = Replace(ListGetAt(record,5,"~"),"|","","all");
                            this_CreateDate              = Replace(ListGetAt(record,6,"~"),"|","","all");
                            this_ExtractDate             = Replace(ListGetAt(record,7,"~"),"|","","all");
                            this_OrderNum                = Replace(ListGetAt(record,8,"~"),"|","","all");   
                            this_RSC                     = Replace(ListGetAt(record,9,"~"),"|","","all");
                            this_ShippingMethod          = Replace(ListGetAt(record,10,"~"),"|","","all");
                            this_UPSTrackingN       = Left(Replace(ListGetAt(record,11,"~"),"|","","all"),200);
                            this_ShippingPickupInfo      = Replace(ListGetAt(record,12,"~"),"|","","all");
                            this_aceInvoiceNumber_acenet = Replace(ListGetAt(record,13,"~"),"|","","all");   
                            this_vendorName              = Replace(ListGetAt(record,14,"~"),"|","","all");                               
                            this_CommentsStorePON        = Replace(ListGetAt(record,15,"~"),"|","","all");   
                            this_LogonID                 = Replace(ListGetAt(record,16,"~"),"|","","all");   
                    </CFSCRIPT>
                    <!---stockNumber/orderNumber combination is always unique and each is always present--->
                    <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT *
                        FROM tb_specialOrderListings
                        WHERE vc_stockNumber = '#this_StockNumber#'
                        AND ch_orderNumber = '#this_OrderNum#'
                    </CFQUERY>
                    <CFIF q_checkIfPresent.RecordCount EQ 0>
                        <CFIF Trim(this_UPSTrackingN) NEQ "" AND Left(Trim(this_UPSTrackingN),2) NEQ "1Z">
                            <CFSET message4 = message4 & "A strange t## for #this_CustomerPON# was inserted!~">
                        </CFIF>
                        <CFQUERY Name="q_sol" Datasource="#application.bhsOrderInfo1#">
                            INSERT tb_specialOrderListings(
                                vc_customerPON,
                                vc_stockNumber,
                                in_ordQty,
                                
                                sm_totalCost,
                                vc_MFGnumber,
                                dt_createDate,
                                
                                dt_ExtractDate,
                                ch_orderNumber,
                                ch_rsc,
                                
                                vc_shippingMethod,
                                ch_upsTrackingN,
                                vc_shippingPickupInfo,

                                vc_aceInvoiceNumber_acenet,
                                vc_vendorName,
                                vc_commentsStorePON,
                                vc_logonID
                                )
                            VALUES(
                                '#this_CustomerPON#',
                                '#this_StockNumber#',
                                #this_OrdQty#,
                                
                                #this_TotalCost#,
                                '#this_MFGNumber#',
                                '#this_CreateDate#',
                                
                                '#this_ExtractDate#',
                                '#this_OrderNum#',
                                '#this_RSC#',
                                
                                '#this_ShippingMethod#',
                                '#this_UPSTrackingN#',
                                '#this_ShippingPickupInfo#',
                                
                                '#this_aceInvoiceNumber_acenet#',
                                '#this_vendorName#',
                                '#this_CommentsStorePON#',
                                '#this_LogonID#'
                                )
                        </CFQUERY>
                        <CFSET counterInserted = counterInserted + 1>
                    <CFELSE>
                        <CFIF Trim(q_checkIfPresent.ch_upsTrackingN) NEQ "" AND Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) NEQ "1Z">
                            <CFSET message3 = message3 & "#this_CustomerPON# t## was udpated!~">
                        </CFIF>
                        <CFQUERY Name="q_updateAMZ1" Datasource="#application.bhsOrderInfo1#">
                            UPDATE tb_specialOrderListings
                            SET
                            vc_customerPON             = '#this_CustomerPON#',            
                            <!--- vc_stockNumber          used below --->           
                            in_ordQty                  = #this_OrdQty#,

                            sm_totalCost               = #this_TotalCost#,                
                            vc_MFGnumber               = '#this_MFGNumber#',              
                            dt_createDate              = '#this_CreateDate#',             

                            dt_ExtractDate             = '#this_ExtractDate#',            
                            <!--- ch_orderNumber        used below --->             
                            ch_rsc                     = '#this_RSC#',

                            vc_shippingMethod          = '#this_ShippingMethod#',         
                            ch_upsTrackingN            = '#this_UPSTrackingN#',           
                            vc_shippingPickupInfo      = '#this_ShippingPickupInfo#',
                            
                            vc_aceInvoiceNumber_acenet = '#this_aceInvoiceNumber_acenet#',
                            vc_vendorName              = '#this_vendorName#',             
                            vc_commentsStorePON        = '#this_CommentsStorePON#',       
                            vc_logonID                 = '#this_LogonID#'
                            
                            WHERE vc_stockNumber  = '#this_StockNumber#'
                            AND   ch_orderNumber  = '#this_OrderNum#'
                        </CFQUERY>
                        <CFSET counterUpdated = counterUpdated + 1>
                    </CFIF>
                    <CFOUTPUT>
                        <TR STYLE="color:<CFIF q_checkIfPresent.RecordCount EQ 0>red<CFELSE>blue</CFIF>" ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
                            <TD>#this_CustomerPON#</TD>
                            <TD>#this_StockNumber#</TD>
                            <TD>#this_OrdQty#</TD>
                            
                            <TD>#this_TotalCost#</TD>
                            <TD>#this_MFGNumber#</TD>
                            <TD>#this_CreateDate#</TD>
                            
                            <TD>#this_ExtractDate#</TD>
                            <TD>#this_OrderNum#</TD>
                            <TD>#this_RSC#</TD>
                            
                            <TD>#this_ShippingMethod#</TD>
                            <TD>#this_UPSTrackingN#</TD>
                            <TD>#this_ShippingPickupInfo#</TD>
                            
                            <TD>#this_aceInvoiceNumber_acenet#</TD>
                            <TD>#this_vendorName#</TD>
                            <TD>#this_CommentsStorePON#</TD>
                            <TD>#this_LogonID#</TD>
                        </TR>
                    </CFOUTPUT>
            </CFIF>
        </CFLOOP>
        </TABLE>
        <CFSET total = counterInserted + counterUpdated>
        <CFSET message2 = "<SPAN STYLE=color:blueviolet>Inserted: " & counterInserted & "</SPAN><BR><SPAN STYLE=color:blue>Updated: " & counterUpdated & "</SPAN><BR>Total orders for the past 30 days: " & total>
    <CFELSE>
        <CFSET message = "<SPAN STYLE=color:red>No file was submitted!</SPAN> Tell Tony.">
    </CFIF>
        <CFOUTPUT>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" STYLE="position:absolute;top:10;left:10">
                <TR>
                    <TD NOWRAP STYLE="font-size:12px">
                        <B>Step 5.) </B><br>Click on results below and IM to Tony:  </TD>
                </TR>
                <TR>
                    <TD ONCLICK="copyToClipBoard(id_textToCopy);this.style.backgroundColor='FFFFCC'" STYLE="font-size:12px">
                        #DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "hh:mm tt")#<BR><BR>
                        #message#<BR>
                        #message2#</TD>
                </TR><!---
                <TR>
                    <TD NOWRAP STYLE="font-size:12px">
                        <BR>
                        <B>Step 6.)</B><br>
                        a.) <A HREF="javascript:openAcenet('http://buyhardwaresupplies.com/admin_xmlBuild_OrderFulfillment.cfm','win_xml')">Send the Order Fulfillment XML</A> to amz.<BR>
                        b.) IM the results Tony. </TD>
                </TR> --->
                <TR>
                    <TD><BR>
                        <A HREF=admin_loadSpecialOrderListing_mam.cfm>click here to start over</A></TD>
                </TR>
            </TABLE>

            <textarea ID="id_textToCopy" ONCLICK="copyToClipBoard(this)" STYLE="font-size:10px;font-family:tahoma;width250;height:150;visibility:hidden">
            #chr(10)##DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "hh:mm tt")##chr(10)##fileName_original##chr(10)# was saved as#chr(10)##fileName_new##chr(13)#on the BHS server successfully.#chr(13)#Inserted: #counterInserted# #chr(13)#Updated: #counterUpdated##chr(13)#Total orders for the past 30 days: #total##chr(13)##message3##chr(13)##message4#
            </textarea>

            </TABLE>
        </CFOUTPUT>
<CFELSE>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
            <TD CLASS="header">
                Special Order Listing (SOL)</TD>

        <TR>
            <TD>
                This admin loads information from the Ace database into the BHS database. Some of
                this information includes UPS tracking numbers, date order was processed,
                ace invoice number, etc.
        <TR>
            <TD>
                <B>Step 1.)</B><br>
                a.) Open Google Chrome from the Start menu and move it to the <BR>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;right of this window.<BR>
                b.) In Google Chrome, click the "Acenet" shortcut<BR>
                c.) Log in<!--- <BR>
                Store #:  9053<BR>
                User ID:  gloria<BR>
                Password: kuki3341<BR> ---></TD>
        </TR>
        <TR>
            <TD>
                <B>Step 2.)</B><br>
                a.) mouse over: "FIND & ORDER PRODUCT"<BR>
                b.) click: "Special Order Listing"<BR></TD>
        </TR>
        <TR>
            <TD NOWRAP>
                <B>Step 3.)</B><br>
                a.) Hide the menu on the left<br />
                b.) Click on "Export", "Text", "OK" button<BR><!--- 
                c.) Go to the SOL folder (Gloria\Documents\BHS\SOL)<BR>
                d.) Double-click on "SpecialOrderListing.txt" which is already there from previous day.<BR>
                e.) "Do you want to replace?" Click "Yes"<BR>
                e.) "Export was successful" Click "Ok"<BR>  --->
                c.) Close the Acenet window (if you don't neet it).<BR></TD>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
            <TD>
                <B>Step 4.)</B><BR><!--- 
                a.) Copy this: c:\temp\ <BR> --->
                a.) Click the "Browse..." button, then click "My Documents" then "temp" folder<br />
                b.) Make sure files are in <B>Details</B> view<br />
                c.) Click on "Date modified" until arrow points down.<!--- column is in <I>reverse<br />
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;chronological order</I>. ---><BR>
                d.) Double-click on the first file named "ACENET - Special Orders Listing" (which has the<br />
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;date and time from a couple minutes ago).<BR><!--- 
                b.) Go to the SOL folder (Gloria\Documents\BHS\SOL)<BR>                    
                c.) Double-click on the "SpecialOrderListing.txt" which has the
                    date and time<br /> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;from a couple minutes ago.<BR> --->
                <INPUT TYPE="file" NAME="file_sol" STYLE="width:400"><BR>
                e.) Click the button below and wait for results.<BR>
                <INPUT TYPE="Submit" NAME="submit_uploadSOL" VALUE="Upload SpecialOrderListing.txt now." ONCLICK="this.value='Please wait, gracias.';"></TD>
            </TD>
            </FORM>
        </TR>
    </TABLE>
</CFIF>

