<!--- ==========================================================================

Template:           admin_xmlBuild_Product_delete.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/11/2006 

Description:        for deleting SKUs that were deleted from bhs_inventory1 via 
                    cn-cw ...but this one is all at onces from 
                    tb_sellerCentral_live so do one for cn-cw? 

Notes:              taken from admin_xmlBuild_Product.cfm 
                    others will be: 
                        admin_xmlBuild_Price.cfm 
                        admin_xmlBuild_Inventory_zero.cfm 
                        
                    UPDATE: zero-ing them out instead of deleting, to
                    keep my formatting and name out there, so have to use 
                    Inventory instead of Product (admin_xmlBuild_Inventory[_zero].cfm)
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="writeFile" DEFAULT="true">

<CFXML VARIABLE="xml_thisXMLvariable">
<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>
        <DocumentVersion>1.01</DocumentVersion>
        <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
    </Header>
    <MessageType>Product</MessageType>
    <CFQUERY NAME="q_tbDetail" DATASOURCE="#application.bhs_inventory1#">
        SELECT sku
            FROM tb_sellerCentral_live
            WHERE sku NOT IN(
                SELECT stk_num
                FROM tb_detail
                )
    </CFQUERY>
    <CFIF q_tbDetail.RecordCount EQ 0>
        <CFSET writeFile = false>
    <CFELSE>
        <CFOUTPUT QUERY="q_tbDetail">       
             <Message>
                <MessageID>#CurrentRow#</MessageID>
                <OperationType>Delete</OperationType>
                <Product>
                    <SKU>#sku#</SKU>
                </Product>
             </Message>
            <CFQUERY NAME="d_scLive" DATASOURCE="#application.bhs_inventory1#">
                    DELETE
                    FROM tb_sellerCentral_live
                    WHERE sku = '#sku#'
            </CFQUERY> 
        </CFOUTPUT>
    </CFIF>
</AmazonEnvelope>
</CFXML>

<CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & q_tbDetail.RecordCount>
<CFSET fileName = "Inventory_delete_" & fileNameSuffix & ".xml">
<CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\">
<CFSET fullPath = path & fileName>
<CFSET string_thisString = ToString(xml_thisXMLvariable)>
<CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">

<CFIF writeFile IS true>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written.
    <CFDUMP VAR="#xml_thisXMLvariable#">
<CFELSE>
    <BR><B STYLE="color:red"><CFOUTPUT>#fileName#</CFOUTPUT></B> was NOT written. (q_tbDetail.RecordCount EQ <CFOUTPUT>#q_tbDetail.RecordCount#</CFOUTPUT>)
</CFIF>

























