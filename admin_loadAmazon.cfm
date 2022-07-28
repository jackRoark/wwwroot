<!--- ==========================================================================

Template:           admin_loadAmazon.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/21/2004 

Description:        automatically update database with exported files from 
                    amazon 

Notes:              the first has the commission (catalog-generic-export)
                    the second has all the info minus the commission
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<!---Seller Account | Get Paid | View your Amazon Payments account and billing history | Search your Payments transactions | Search Transactions | Export Transactions --->
<CFSET thisFileName1  = "export_xa.xls">
<!---Seller Account | Manage Your Inventory | Generate and download listing and fulfillment reports | Generate reports now | Order Fulfillment Report--->
<CFSET thisFileName2  = "catalog-generic-export">

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath1  = "C:\buyHardwareSupplies\marketing\amazon\" & thisFileName1>
    <CFSET thisFullPath2  = "C:\buyHardwareSupplies\marketing\amazon\" & thisFileName2>
<CFELSE>
    <CFSET thisFullPath1  = "E:\sites\buyHardwareSupplies\marketing\amazon\" & thisFileName1>
    <CFSET thisFullPath2  = "E:\sites\buyHardwareSupplies\marketing\amazon\" & thisFileName2>
</CFIF>
                       

<CFFILE ACTION="READ"
     FILE="#thisFullPath1#"
     VARIABLE="fileCommission">
<CFFILE ACTION="READ"
     FILE="#thisFullPath2#"
     VARIABLE="fileNameAddress">
     
<CFSET bothFiles = fileCommission & fileNameAddress>
     
<STYLE>TD{font-family:tahoma;font-size:11px;padding:3px}</STYLE>  
<CFSET thisOrderNumber = 0>
    <CFSET counter = 1>
<CFLOOP index="record" list="#bothFiles#" delimiters="#chr(10)##chr(13)#">
    <!---workaround for CF's treatment of consecutive delimiters as one--->
    <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
    <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
     <CFOUTPUT><BR>#counter# 
            <!---1.) export_xa: orderNumberAMZ, etc--->            
            <CFIF ListLen(record,chr(9)) EQ 9 AND ListGetAt(record,1,chr(9)) NEQ "Payment Date"><!---and not headers--->
                <CFSCRIPT>
                    PSTdateTime   = ListGetAt(record,1,chr(9));
                    dateOrder       = DateAdd("H",  3,  PSTdateTime);//convert to EST 
                    //transactionType = ListGetAt(record,2,chr(9));
                    orderNumberAMZ  = ListGetAt(record,3,chr(9));
                    listingID       = ListGetAt(record,4,chr(9));
                    aceNumber       = REReplaceNoCase(ListGetAt(record,5,chr(9)),"[[:alpha:]]","","ALL");
                    //sold items with no ace number
                    if (aceNumber EQ "~"){
                        aceNumber = 7432;
                    }
                    description     = Left(ListGetAt(record,6,chr(9)),100);
                    //emailBuyer      = Left(ListGetAt(record,7,chr(9)),100);
                    qty             = ListGetAt(record,7,chr(9));
                    amountDueSeller = cleanFormat(ListGetAt(record,8,chr(9)));
                    //status        = ListGetAt(record,10,chr(9));
                </CFSCRIPT>
                    
                <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_amazonOrders
                    WHERE vc_orderNumberAMZ = '#orderNumberAMZ#'
                </CFQUERY>
                <!---if not refund --->            
                <CFIF amountDueSeller GT 0>
                    <CFIF q_checkIfPresent.RecordCount EQ 0>
                        <CFQUERY Name="q_insertAMZ1" Datasource="#application.bhsOrderInfo1#">
                            INSERT tb_amazonOrders(
                                dt_dateOrder,
                                vc_orderNumberAMZ,
                                vc_listingID,
                                in_aceNumber,
                                vc_description,<!---
                                vc_emailBuyer,--->
                                in_qty, 
                                sm_amountDueSeller                            
                                )
                            VALUES(
                                #dateOrder#,
                                '#orderNumberAMZ#',
                                '#listingID#',
                                #aceNumber#,
                                '#description#',<!---
                                '#emailBuyer#',--->
                                #qty#,
                                #amountDueSeller#
                                )
                        </CFQUERY><!--- no need to update, just insert? --->
                        inserted: #dateOrder#,
                                '#orderNumberAMZ#',
                                '#listingID#',
                                #aceNumber#,
                                '#description#',<!---
                                '#emailBuyer#',--->
                                #qty#,
                                #amountDueSeller#<HR>
                    <CFELSE>
                        <CFQUERY Name="q_updateAMZ1" Datasource="#application.bhsOrderInfo1#">
                            UPDATE tb_amazonOrders
                            SET dt_dateOrder        = #dateOrder#,
                                vc_orderNumberAMZ   = '#orderNumberAMZ#',
                                vc_listingID        = '#listingID#',
                                in_aceNumber        = #aceNumber#,
                                vc_description      = '#description#',<!---
                                vc_emailBuyer       = '#emailBuyer#',--->
                                in_qty              = #qty#,
                                sm_amountDueSeller  = #amountDueSeller#
                                
                            WHERE pk_amzID = #q_checkIfPresent.pk_amzID#
                        </CFQUERY>
                        updated: #dateOrder#,
                                '#orderNumberAMZ#',
                                '#listingID#',
                                #aceNumber#,
                                '#description#',<!---
                                '#emailBuyer#',--->
                                #qty#,<HR>
                    </CFIF>
                <!---if refund, flag it (only need to do it once, not again for commission--->
                <CFELSE>
                ccc <!---also done by hand in tb_orderDetails --->
                    <CFQUERY NAME="q_updateRefund" DATASOURCE="#application.bhsOrderInfo1#">
                        UPDATE tb_amazonOrders
                        SET b_refund = 1
                        WHERE vc_orderNumberAMZ = '#orderNumberAMZ#'
                    </CFQUERY>
                    updated refund ((#orderNumberAMZ#))<HR>
                </CFIF>
            <!---2.) export_xa: commission--->
            <CFELSEIF ListLen(record,chr(9)) EQ 8>ddd
                <CFSCRIPT>
                    //label           = ListGetAt(record,1,chr(9));
                    commission      = Replace(ListGetAt(record,8,chr(9)),"$",  "");
                </CFSCRIPT>
                <!---LT 0 is not refund --->
                <CFIF commission LT 0>
                    <!---orderNumber from previous run--->
                    <CFQUERY NAME="q_updateCommission" DATASOURCE="#application.bhsOrderInfo1#">
                        UPDATE tb_amazonOrders
                        SET sm_commission = #commission#
                        WHERE vc_orderNumberAMZ = '#orderNumberAMZ#'
                    </CFQUERY>
                </CFIF>(((#ListLen(record,chr(9))#))) (((#ListGetAt(record,1,chr(9))#))) (#commission#)<BR>updated commission ERROR HERE<HR>
            <!---3.) catalog-generic-export: rest of amz order details --->
            <CFELSEIF ListLen(record,chr(9)) EQ 26 AND ListGetAt(record,1,chr(9)) NEQ "payments-status">rest of amz order details <!---and not headers--->
                <CFSCRIPT>
                    //payments_status  = ListGetAt(record,3,chr(9));
                    order_id        = ListGetAt(record,2,chr(9));//for SQL constraint only (already inserted above)
                    //order_item_id  = ListGetAt(record,3,chr(9));
                    //payments_date  = ListGetAt(record,3,chr(9));
                    //payments_transaction_id  = ListGetAt(record,3,chr(9));
                    //item_name  = ListGetAt(record,3,chr(9));
                    //listing_id  = ListGetAt(record,3,chr(9));
                    //sku  = ListGetAt(record,3,chr(9));
                    price           = Replace(ListGetAt(record,9,chr(9)),"$",  "" );
                    shipping_fee    = Replace(ListGetAt(record,10,chr(9)),"$",  "" );
                    //quantity_purchased  = ListGetAt(record,3,chr(9));
                    //total_price  = ListGetAt(record,3,chr(9));
                    //purchase_date  = ListGetAt(record,3,chr(9));
                    //batch_id  = ListGetAt(record,3,chr(9));
                    buyer_email  = Left(ListGetAt(record,15,chr(9)),100);
                    buyer_name      = Left(ListGetAt(record,16,chr(9)),50);
                    recipient_name  = Left(ListGetAt(record,17,chr(9)),50);
                    ship_address_1  = Left(ListGetAt(record,18,chr(9)),50);
                    ship_address_2  = Left(ListGetAt(record,19,chr(9)),50);
                    ship_city       = Left(ListGetAt(record,20,chr(9)),50);
                    ship_state      = Left(ListGetAt(record,21,chr(9)),50);
                    ship_zip        = Left(ListGetAt(record,22,chr(9)),5);
                    //ship_country  = ListGetAt(record,3,chr(9));
                    //special_comments  = ListGetAt(record,3,chr(9));
                    //upc  = ListGetAt(record,3,chr(9));
                    ship_method     = ListGetAt(record,26,chr(9));
                    if(ship_method EQ "standard"){
                        b_ship_method = 0;
                    }else{
                        b_ship_method = 1;
                    }
                </CFSCRIPT>
                <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_amazonOrders
                    WHERE vc_orderNumberAMZ = '#order_id#'
                </CFQUERY>
                <CFIF q_checkIfPresent.RecordCount EQ 0>
                    <CFQUERY Name="q_insertAMZ3" Datasource="#application.bhsOrderInfo1#">
                        INSERT tb_amazonOrders(
                            vc_orderNumberAMZ,
                            sm_price,
                            sm_shippingFee,
                            
                                vc_emailBuyer,
                            vc_buyerName,
                            vc_recipientName,
                            vc_shipAddress1,
                            
                            vc_shipAddress2, 
                            vc_shipCity,
                            vc_shipState,
                            
                            in_shipZip,
                            b_shipMethod
                            )
                        VALUES(  
                            '#order_id#',
                            #Replace(ListGetAt(record,9,chr(9)),"$",  "" )#,
                            #Replace(ListGetAt(record,10,chr(9)),"$",  "" )#,
                            
                                '#buyer_email#',
                            '#buyer_name#',
                            '#recipient_name#',
                            '#ship_address_1#',
                            
                            '#ship_address_2#', 
                            '#ship_city#',
                            '#ship_state#',
                            
                            #ship_zip#,
                            #b_ship_method#           
                            )
                    </CFQUERY><!--- no need to update, just insert? --->
                    inserted  
                                '#buyer_email#',
                                '#buyer_name#',
                            '#recipient_name#',
                            '#ship_address_1#',
                            '#ship_address_2#', 
                            '#ship_city#',
                            '#ship_state#',
                            #ship_zip#,
                            #b_ship_method#   <HR>      
                <CFELSE>
                    <CFQUERY Name="q_updateAMZ3" Datasource="#application.bhsOrderInfo1#">
                        UPDATE tb_amazonOrders
                        SET sm_price            = #Replace(ListGetAt(record,9,chr(9)),"$",  "" )#,
                            sm_shippingFee      = #Replace(ListGetAt(record,10,chr(9)),"$",  "" )#,
                                vc_emailBuyer =  '#buyer_email#',
                            vc_buyerName        = '#buyer_name#',
                            vc_recipientName    = '#recipient_name#',
                            vc_shipAddress1     = '#ship_address_1#',
                            vc_shipAddress2     = '#ship_address_2#', 
                            vc_shipCity         = '#ship_city#',
                            vc_shipState        = '#ship_state#',
                            in_shipZip          = #ship_zip#,
                            b_shipMethod        = #b_ship_method#
                            
                        WHERE pk_amzID = #q_checkIfPresent.pk_amzID#
                    </CFQUERY>  updated   
                        '#buyer_email#',
                                '#buyer_name#',
                            '#recipient_name#',
                            '#ship_address_1#',
                            '#ship_address_2#', 
                            '#ship_city#',
                            '#ship_state#',
                            #ship_zip#,
                            #b_ship_method#   <HR>   
                </CFIF>
            </CFIF>
            
    <CFSET counter = counter + 1>
    </CFOUTPUT>
 </CFLOOP>
 
<BR> end