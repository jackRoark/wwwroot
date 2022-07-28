<!--- ==========================================================================

Template:           admin_xmlBuild_OrderAcknowledgement.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/29/2006 

Description:        

Notes:              this is called from admin_xmlParse_OrderReport.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="dontWriteFile" DEFAULT="false">
<CFXML VARIABLE="xml_orderAcknowledgment">
<!--- gets added by CF --->
<!--- 
<?xml version="1.0"?> --->
<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>
        <DocumentVersion>1.01</DocumentVersion>
        <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
    </Header>
    <MessageType>OrderAcknowledgement</MessageType>
    <CFQUERY NAME="q_orders" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_sellerCentralOrders
        WHERE b_isAcknowledged = 0
    </CFQUERY>
    <CFIF q_orders.RecordCount EQ 0>
        <CFSET dontWriteFile = true>
    </CFIF>
    <CFOUTPUT QUERY="q_orders">        
         <Message>
            <MessageID>
                #CurrentRow#
            </MessageID>
            <OrderAcknowledgement>
                <AmazonOrderID>#ch_AmazonOrderID#</AmazonOrderID><!--- 
                <MerchantOrderID>1234567</MerchantOrderID> --->
                <StatusCode>Success</StatusCode>
                <CFQUERY NAME="q_items" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_sellerCentralOrderLines
                    WHERE fk_orderID = #pk_sellerCentralOrderID#
                </CFQUERY>
                <CFLOOP QUERY="q_items">
                    <Item>
                        <AmazonOrderItemCode>#ch_AmazonOrderItemCode#</AmazonOrderItemCode><!--- 
                        <MerchantOrderItemID>1234567</MerchantOrderItemID> --->
                    </Item>
                </CFLOOP>
            </OrderAcknowledgement>
        </Message>
        <CFQUERY NAME="u_isAcknowledged" DATASOURCE="#application.bhsOrderInfo1#">
            UPDATE tb_sellerCentralOrders
            SET b_isAcknowledged = 1
            WHERE pk_sellerCentralOrderID = #q_orders.pk_sellerCentralOrderID#
        </CFQUERY>
    </CFOUTPUT>
</AmazonEnvelope>
</CFXML>

<CFSET jobName = "">
<CFSET records = "#q_orders.RecordCount#">
<CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & jobName & records>
<CFSET fileName = "OrderAcknowledgement_" & fileNameSuffix & ".xml">
<CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\">
<CFSET fullPath = path & fileName>
<CFSET string_orderAcknowledgment = ToString(xml_orderAcknowledgment)>
<CFIF dontWriteFile IS false>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_orderAcknowledgment#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written. <BR>
    moved to "outgoing"
<CFELSE>
    <BR><B STYLE="color:red"><CFOUTPUT>#fileName#</CFOUTPUT></B> was NOT written because.
</CFIF>
