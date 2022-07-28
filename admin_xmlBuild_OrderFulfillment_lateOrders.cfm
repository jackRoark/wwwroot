<!--- ==========================================================================

Template:           admin_xmlBuild_OrderFulfillment.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/31/2006 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">

                    <CFIF IsDefined("FORM.checkbox_")>
                    Cfdump: if you just want to see what was returned.<BR>
                    <cfdump var="#form#">
                    <HR>
                    CFLOOP Collection:<BR>
                    <cfloop item="key" collection="#form#">
                        <CFOUTPUT>#key# - #form[key]#</CFOUTPUT><br>
                    </cfloop>
                    <HR>
                    CFLOOP list:<BR>
                    <cfloop index="x" list="#FORM.checkbox_#" DELIMITERS=",">
                        <CFOUTPUT>#x# - #FORM.checkbox_#<br></CFOUTPUT>
                    </cfloop>
                    <HR>
                    <CFSET list_checkOrderNumbers = FORM.checkbox_>
                    <CFOUTPUT>#list_checkOrderNumbers#</CFOUTPUT>
                    
                    <CFPARAM NAME="writeFile" DEFAULT="true">
                    <CFXML VARIABLE="xml_orderFulfillment">
                        <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
                            <Header>
                                <DocumentVersion>1.01</DocumentVersion>
                                <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
                            </Header>
                            <MessageType>OrderFulfillment</MessageType>
                                <CFQUERY NAME="q_lateOrdersToBeShipConfirmed" DATASOURCE="#application.bhsOrderInfo1#">
                                    SELECT  tb_sellerCentralOrders.ch_AmazonOrderID, 
                                            tb_sellerCentralOrders.ch_OrderPostedDate, 
                                            tb_sellerCentralOrderLines.ch_AmazonOrderItemCode, 
                                            tb_sellerCentralOrderLines.in_Quantity
                                    FROM tb_sellerCentralOrders, tb_sellerCentralOrderLines
                                    WHERE tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID            
                                    AND tb_sellerCentralOrders.ch_AmazonOrderID IN (#Replace(list_checkOrderNumbers,"''","'","ALL")#)

                                </CFQUERY>
                                <CFOUTPUT QUERY="q_lateOrdersToBeShipConfirmed">        
                                     <Message>
                                        <MessageID>
                                            #CurrentRow#
                                        </MessageID>
                                         <OrderFulfillment>
                                            <AmazonOrderID>#ch_AmazonOrderID#</AmazonOrderID>
                                            <!--- build date: date ---><!---  WAIT, PASS THIS DATE FROM FORM? OR CALCULATE HERE AS WELL?
                                            <CFSET extractDate_formatted = "#DateFormat(DateAdd("D",2,Left(ch_OrderPostedDate,10)),'yyyy-mm-dd')#"> --->
                                            <CFSET extractDate_forSC = extractDate_formatted & "T00:00:01-04:00">
                                            <FulfillmentDate>#extractDate_forSC#</FulfillmentDate>
                                            <FulfillmentData>
                                                <CarrierCode>UPS</CarrierCode><!--- 
                                                <ShipperTrackingNumber><!--- #ch_upsTrackingN# ---></ShipperTrackingNumber> --->
                                            </FulfillmentData>
                                            <Item>
                                                <AmazonOrderItemCode>#ch_AmazonOrderItemCode#</AmazonOrderItemCode>
                                                <Quantity>#in_Quantity#</Quantity>
                                            </Item>
                                        </OrderFulfillment>    
                                     </Message>
                                     <!--- nothing gets "fulfilled", we're just undoing "late order"
                                     when t# finally appears, it's get updated in admin_xmlBuild_OrderFulfillment.cfm
                                     and b_isFulfilled will get set to 1
                                    <CFQUERY NAME="u_isFulfilled" DATASOURCE="#application.bhsOrderInfo1#">
                                        UPDATE tb_sellerCentralOrderLines
                                        SET b_isFulfilled = 1
                                        WHERE fk_orderID = #q_SOAs.pk_sellerCentralOrderID#
                                        AND vc_SKU = '#vc_SKU#'
                                    </CFQUERY> ---><!--- 
                                    <CFQUERY NAME="u_isLateOrder" DATASOURCE="#application.bhsOrderInfo1#">
                                        UPDATE tb_sellerCentralOrders
                                        SET b_isLateOrder = 0
                                        WHERE ch_AmazonOrderID = #ch_AmazonOrderID#
                                    </CFQUERY> --->
                                </CFOUTPUT><!--- 
                            </CFLOOP> --->
                        </AmazonEnvelope>
                    </CFXML>
                    
                    <CFSET jobName = "">
                    <CFSET records = "#q_lateOrdersToBeShipConfirmed.RecordCount#">
                    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & records>
                    <CFSET fileName = "OrderFulfillment_LO_" & fileNameSuffix & ".xml">
                    <CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\checkItFirst\">
                    <CFSET fullPath = path & fileName>
                    <CFSET string_orderFulfillment = ToString(xml_orderFulfillment)>
                    <CFIF writeFile IS true>
                        <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_orderFulfillment#">
                        <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing. <!--- 
                        <CFDUMP VAR="#xml_orderFulfillment#"> --->
                    <CFELSE>
                        <BR><B STYLE="color:red"><CFOUTPUT>#fileName#</CFOUTPUT></B> was NOT written.
                    </CFIF>
<CFELSE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>TD,A,BODY{font-family:tahoma;font-size:11px;padding:2}</STYLE>
    <SPAN CLASS="header">Late Orders in Seller Central</SPAN>
        <UL>
            <LI>"order date" is the date the customer placed the order</LI>
            <LI>"rcvd date" is the date BHS received the order from amz</LI>
            <LI>"ship confirm" is the date this admin will tell amazon we shipped it if you check the box and click submit</LI>
            <LI>If the rcvd date is <SPAN STYLE="color:red">red</SPAN>, it's probably not late yet because it was sent to us late by amz</LI>
        </UL>
<OL>
	<LI>Click on each order number to bring it up in the admin</LI>
	<LI>Determine whether you want to ship confirm or cancel.</LI>
	<OL>
        <LI>If canceling, cancel from admin ("show links", "amz cancel/refund/shipConfirm")</LI>
        <LI>If ship confirming</LI>
        	<OL>
            	<LI>If common carrier, ship confirm from admin and enter PRO</LI>
                
                    <OL>
                    	<LI>Ship Date: [<= 2 days from rcvd date]</LI>
                    	<LI>Carrier: Specify carrier</LI>
                    	<LI>[other box]: [conway|yellow|ccx|etc]</LI>
                    	<LI>Shipping Service: [blank]</LI>
                    	<LI>Tracking ID: [Delivery Confirmation number]</LI>
                    </OL>                
                
            	<LI>If USPS, ship confirm from admin and enter USPS Delivery Confirmation number</LI>
                    <OL>
                    	<LI>Ship Date: [<= 2 days from rcvd date]</LI>
                    	<LI>Carrier: USPS</LI>
                    	<LI>Shipping Service: [blank]</LI>
                    	<LI>Tracking ID: [the PRO number]</LI>
                    </OL> 
            	<LI>Otherwise check the box(es) and hit submit at the bottom</LI>
            	<LI>In 15-30 min. check <A HREF="https://sellercentral.amazon.com/gp/orders/list-orders.html/?dateRange=30&statusFilter=ItemsToShip&sortBy=OrderDateAscending" 
                TARGET="_blank">late orders in SC</A>to confirm that list coincides with this one</LI>
            </OL>
    </OL>
	<LI>Done.</LI>
</OL>
    
    <CFQUERY NAME="q_lateOrdersNotShipConfirmed" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT  *
        FROM tb_sellerCentralOrders
        WHERE b_isLateOrder = 1
        ORDER BY ch_OrderPostedDate
    </CFQUERY>
     
    <CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\done" NAME="fileList_orderReportsDone">
    
    <FORM METHOD="post" NAME="form_shipConfirm">
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
            <TD>&nbsp;</TD>
            <TD>order #</TD>
            <TD>order date</TD>
            <TD>rcvd date</TD>
            <TD>ship confirm</TD>
        </TR>
        <CFLOOP QUERY="q_lateOrdersNotShipConfirmed">
            <CFQUERY NAME="q_directory" DBTYPE="query">
                SELECT datelastModified
                FROM fileList_orderReportsDone
                wHERE [name] = '#q_lateOrdersNotShipConfirmed.vc_xmlFileName#'
            </CFQUERY>
            <CFSCRIPT>
                dateOrder_customer        = DateFormat(Left(ch_OrderPostedDate,10),"mm/dd");
                dateOrder_downloadedByBHS = DateFormat(q_directory.datelastModified,"mm/dd");
                dateShipConfirm           = DateFormat(DateAdd("D",2,dateOrder_downloadedByBHS), "mm/dd");
                dateToday                 = DateFormat(Now(), "mm/dd");
            </CFSCRIPT>
            <CFOUTPUT>
                <TR>
                    <TD>#q_lateOrdersNotShipConfirmed.CurrentRow#</TD>
                    <TD ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';"><A HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A></TD>
                    <TD ALIGN="center">#dateOrder_customer#</TD>
                    <TD<CFIF dateOrder_customer NEQ dateOrder_downloadedByBHS> STYLE=color:red</CFIF> ALIGN="center">#dateOrder_downloadedByBHS#</TD>
                    <TD><INPUT TYPE="CheckBox" NAME="checkbox_" VALUE="'#ch_AmazonOrderID#'">#dateShipConfirm#</TD>
                </TR>
            </CFOUTPUT>
        </CFLOOP>
    </TABLE>
    <INPUT TYPE="Submit" VALUE="ship confirm checked orders now">
    </FORM>
</CFIF>