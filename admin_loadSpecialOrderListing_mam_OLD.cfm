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

        <CFSET path_destinationFolder   = "e:\sites\buyHardwareSupplies\acenet\specialOrderListing\">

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
                <TD>RSC</TD>

                <TD>OrdQty</TD>
                <TD>CreateDate</TD>
                <TD>ExtractDate</TD>

                <TD>ShippingMethod</TD>
                <TD>UPSTrackingN</TD>

                <TD>TotalCost</TD>
                <TD>ShippingPickupInfo</TD>

                <TD>aceInvoiceNumber_acenet</TD>

                <TD>OrderNum</TD>
                <TD>OrderLineNum</TD>
                <TD>CommentsStorePON</TD>
                <TD>LogonID</TD>

                <TD>OrderStatus</TD>
                <TD>Name</TD>
                <TD>Address1</TD>

                <TD>Address2</TD>
                <TD>Address3</TD>
                <TD>LineCharge</TD>

                <TD>UpsCost</TD>
                <TD>PickupName</TD>
                <TD>PickupDate</TD>

                <TD>PickupTime</TD>
            </TR>
        <CFSET counterInserted = 0>
        <CFSET counterUpdated = 0>
        <CFLOOP index="record" list="#file_todaysSOL#" delimiters="#chr(10)##chr(13)#">

                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  "#chr(9)#",  "~|",  "all")>

                <!--- for when ace idiots make changes --->
                <CFSET length = ListLen(record,"~")>
                <CFIF length NEQ 31>
                        <SPAN style="font-size:24px;color:red;">ACE CHANGED SOL AGAIN! TELL TONY!</SPAN><br />
                        <cfoutput>
                            <B>#length#</B><br />
                            #Replace(ListGetAt(record,1,"#chr(10)##chr(13)#"),"~|","~|<br />","all")#
                        </cfoutput><!---
                        <CFEXIT> --->
                </CFIF>

                <!---don't get first line which has column names (first heading had # which was fucking things up) --->
                <CFIF Left(ListGetAt(record,1,"~"),3) NEQ "Cus">

                    <CFSCRIPT>
                            this_CustomerPON             = Replace(ListGetAt(record,1,"~"),"|","","all");
                            this_StockNumber             = Replace(ListGetAt(record,2,"~"),"|","","all");
                            this_RSC                     = Replace(ListGetAt(record,3,"~"),"|","","all");

                            this_OrdQty                  = Replace(ListGetAt(record,4,"~"),"|","","all");
                            this_CreateDate              = Replace(ListGetAt(record,6,"~"),"|","","all");
                            this_ExtractDate             = Replace(ListGetAt(record,7,"~"),"|","","all");
                            this_ShippingMethod          = Replace(ListGetAt(record,8,"~"),"|","","all");

                            this_UPSTrackingN            = Left(Replace(ListGetAt(record,30,"~"),"|","","all"),18);

                            this_TotalCost   = cleanFormat(Replace(ListGetAt(record,10,"~"),"|","","all"));
                            this_ShippingPickupInfo      = Replace(ListGetAt(record,11,"~"),"|","","all");

                            this_aceInvoiceNumber_acenet = Replace(ListGetAt(record,12,"~"),"|","","all");

                            this_OrderNum                = Replace(ListGetAt(record,13,"~"),"|","","all");
                            this_OrderLineNum            = Replace(ListGetAt(record,14,"~"),"|","","all");
                            this_CommentsStorePON        = Replace(ListGetAt(record,16,"~"),"|","","all");
                            this_LogonID                 = Replace(ListGetAt(record,17,"~"),"|","","all");

                            this_OrderStatus             = Replace(ListGetAt(record,18,"~"),"|","","all");
                            this_Name                    = Replace(ListGetAt(record,19,"~"),"|","","all");
                            this_Address1                = Replace(ListGetAt(record,20,"~"),"|","","all");

                            this_Address2                = REReplace(Replace(ListGetAt(record,21,"~"),"|","","all"),"[^a-zA-Z0-9 ]","","all");
                            this_Address3                = Replace(ListGetAt(record,22,"~"),"|","","all");
                            this_LineCharge  = cleanFormat(Replace(ListGetAt(record,23,"~"),"|","","all"));

                            this_UpsCost     = cleanFormat(Replace(ListGetAt(record,24,"~"),"|","","all"));
                            this_PickupName              = Replace(ListGetAt(record,25,"~"),"|","","all");
                            this_PickupDate              = Replace(ListGetAt(record,26,"~"),"|","","all");

                            this_PickupTime              = Replace(ListGetAt(record,27,"~"),"|","","all");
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
                                <!--- see http://spreadsheets.google.com/a/buyhardwaresupplies.com/ccc?key=tAWOABbxX_1Ce_XYjrVaUMA&hl=en --->
                                vc_customerPON,
                                vc_stockNumber,
                                ch_rsc,

                                in_ordQty,
                                dt_createDate,
                                dt_ExtractDate,
                                vc_shippingMethod,

                                ch_upsTrackingN,

                                sm_totalCost,
                                vc_shippingPickupInfo,

                                vc_aceInvoiceNumber_acenet,

                                ch_orderNumber,
                                vc_orderLineNum,
                                vc_commentsStorePON,
                                vc_logonID,

                                ch_orderStatus,
                                vc_name,
                                vc_address1,

                                vc_address2,
                                vc_address3,
                                sm_lineCharge,

                                sm_upsCost,
                                vc_pickupName,
                                vc_pickupDate,

                                vc_pickupTime
                                )
                            VALUES(
                                '#this_CustomerPON#',
                                '#this_StockNumber#',
                                '#this_RSC#',

                                #this_OrdQty#,
                                '#this_CreateDate#',
                                '#this_ExtractDate#',

                                '#this_ShippingMethod#',
                                '#this_UPSTrackingN#',

                                #this_TotalCost#,
                                '#this_ShippingPickupInfo#',

                                '#this_aceInvoiceNumber_acenet#',

                                '#this_OrderNum#',
                                '#this_OrderLineNum#',
                                '#this_CommentsStorePON#',
                                '#this_LogonID#',

                                '#this_OrderStatus#',
                                '#this_Name#',
                                '#this_Address1#',

                                '#this_Address2#',
                                '#this_Address3#',
                                #this_LineCharge#,

                                #this_UpsCost#,
                                '#this_PickupName#',
                                '#this_PickupDate#',

                                '#this_PickupTime#'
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

                            vc_customerPON              = '#this_CustomerPON#',
                            <!--- vc_stockNumber        used below --->
                            ch_rsc                      = '#this_RSC#',

                            in_ordQty                   =  #this_OrdQty#,
                            dt_createDate               = '#this_CreateDate#',
                            dt_ExtractDate              = '#this_ExtractDate#',

                            vc_shippingMethod           = '#this_ShippingMethod#',
                            ch_upsTrackingN             = '#this_UPSTrackingN#',

                            sm_totalCost                = #this_TotalCost#,
                            vc_shippingPickupInfo       = '#this_ShippingPickupInfo#',

                            vc_aceInvoiceNumber_acenet  = '#this_aceInvoiceNumber_acenet#',

                            <!--- ch_orderNumber        used below --->
                            vc_commentsStorePON         = '#this_CommentsStorePON#',
                            vc_logonID                  = '#this_LogonID#',

                            ch_orderStatus              = '#this_OrderStatus#',
                            vc_name                     = '#this_Name#',
                            vc_address1                 = '#this_Address1#',

                            vc_address2                 = '#this_Address2#',
                            vc_address3                 = '#this_Address3#',
                            sm_lineCharge               = #this_LineCharge#,

                            sm_upsCost                  = #this_UpsCost#,
                            vc_pickupName               = '#this_PickupName#',
                            vc_pickupDate               = '#this_PickupDate#',

                            vc_pickupTime               = '#this_PickupTime#'

                            WHERE vc_stockNumber  = '#this_StockNumber#'
                            AND   ch_orderNumber  = '#this_OrderNum#'
                        </CFQUERY>
                        <CFSET counterUpdated = counterUpdated + 1>
                    </CFIF>
                    <CFOUTPUT>
                        <TR STYLE="color:<CFIF q_checkIfPresent.RecordCount EQ 0>red<CFELSE>blue</CFIF>" ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
                            <TD>#this_CustomerPON#</TD>
                            <TD>#this_StockNumber#</TD>
                            <TD>#this_RSC#</TD>

                            <TD>#this_OrdQty#</TD>
                            <TD>#this_CreateDate#</TD>
                            <TD>#this_ExtractDate#</TD>

                            <TD>#this_ShippingMethod#</TD>
                            <TD>#this_UPSTrackingN#</TD>

                            <TD>#this_TotalCost#</TD>
                            <TD>#this_ShippingPickupInfo#</TD>

                            <TD>#this_aceInvoiceNumber_acenet#</TD>

                            <TD>#this_OrderNum#</TD>
                            <TD>#this_OrderLineNum#</TD>
                            <TD>#this_CommentsStorePON#</TD>
                            <TD>#this_LogonID#</TD>

                            <TD>#this_OrderStatus#</TD>
                            <TD>#this_Name#</TD>
                            <TD>#this_Address1#</TD>

                            <TD>#this_Address2#</TD>
                            <TD>#this_Address3#</TD>
                            <TD>#this_LineCharge#</TD>

                            <TD>#this_UpsCost#</TD>
                            <TD>#this_PickupName#</TD>
                            <TD>#this_PickupDate#</TD>

                            <TD>#this_PickupTime#</TD>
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
                ace invoice number, etc.<BR><BR>

        <TR>
            <TD>
                <B>Step 1.)</B><br>
                <B>Log into <A HREF="javascript:openAcenet('http://www.acehardware-acenet.com','win_acenet')">Acenet</A></B><!--- <BR>
                Store #:  9053<BR>
                User ID:  gloria<BR>
                Password: kuki3341<BR> ---></TD>
        </TR>
        <TR>
            <TD>
                <B>Step 2.)</B><br>
                a.) Ordering/Invoicing<BR>
                b.) Ordering<BR>
                c.) Special Ordering<BR>
                d.) Special Order Listing<BR></TD>
        </TR>
        <TR>
            <TD NOWRAP>
                <B>Step 3.)</B><br>
                a.) Click on "Export"<BR>
                b.) Go to the SOL folder<BR>
                c.) Click on SpecialOrderListing.txt which is already there<BR>
                d.) "Do you want to replace?" Click "Yes"<BR>
                e.) "Export was successful" Click "Ok"<BR>
                f.) Close the Acenet window<BR></TD>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
            <TD>
                <B>Step 4.)</B><BR>
                a.) Click the Browse button and go to the SOL folder, then click on SpecialOrderListing.txt<BR>
                <INPUT TYPE="file" NAME="file_sol" STYLE="width:400"><BR>
                b.) Click the button below and wait for results.<BR>
                <INPUT TYPE="Submit" NAME="submit_uploadSOL" VALUE="Upload SpecialOrderListing.txt now." ONCLICK="this.value='Please wait, gracias.';"></TD>
            </TD>
            </FORM>
        </TR>
    </TABLE>
</CFIF>

