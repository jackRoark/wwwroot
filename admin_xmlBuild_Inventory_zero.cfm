<!--- ==========================================================================

Template:           admin_xmlBuild_Inventory_zero.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/3/2007  

Description:        for zero-ing them out instead of deleting, to
                    keep my formatting and name out there, so have to use 
                    
Notes:              not using loop--use only for SCI
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="writeFile" DEFAULT="true">
<CFPARAM NAME="switch" DEFAULT="1">
<CFPARAM NAME="jobName" DEFAULT="CDstillInAmz">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

<CFXML VARIABLE="xml_thisXMLvariable">
<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>
        <DocumentVersion>1.01</DocumentVersion>
        <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
    </Header>
    <MessageType>Inventory</MessageType>
    <CFQUERY NAME="q_tbDetail" DATASOURCE="#application.bhs_inventory1#">    
        <!--- for zero-ing SKUs that were deleted from bhs_inventory1 via cn-cw --->
        SELECT sku
            FROM tb_sellerCentral_live
            WHERE sku NOT IN(
                SELECT stk_num
                FROM tb_detail
                )
            AND quantity > 0
    </CFQUERY>
    <CFIF q_tbDetail.RecordCount EQ 0>
        <CFSET writeFile = false>
    <CFELSE>
        <CFOUTPUT QUERY="q_tbDetail">       
             <Message>
                <MessageID>#CurrentRow#</MessageID>
                <OperationType>Update</OperationType>
                <Inventory>
                    <SKU>#sku#</SKU>
                    <Quantity>0</Quantity>
                </Inventory>
             </Message>
        </CFOUTPUT>
    </CFIF>
</AmazonEnvelope>
</CFXML>




<CFSET records = "#q_tbDetail.RecordCount#">
<CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records>
<CFSET fileName = "Inventory_zero_" & fileNameSuffix & ".xml">
<CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\">
<CFSET fullPath = path & fileName>
<CFSET string_thisString = ToString(xml_thisXMLvariable)>
<CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">

<CFIF writeFile IS true>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written.<!--- 
    <CFDUMP VAR="#xml_thisXMLvariable#"> --->
<CFELSE>
    <BR><B STYLE="color:red"><CFOUTPUT>#fileName#</CFOUTPUT></B> was NOT written. (q_tbDetail.RecordCount EQ <CFOUTPUT>#q_tbDetail.RecordCount#</CFOUTPUT>)
</CFIF>

<!--- 
<CFQUERY NAME="q_itemsZeroed" DATASOURCE="#application.bhs_inventory1#">

        SELECT sku
            FROM tb_sellerCentral_live
            WHERE sku NOT IN(
                SELECT stk_num
                FROM tb_detail
                )


</CFQUERY> --->

the following items were set to qty=0 in amz (because they were removed from the bhs database):
<OL>
    <CFLOOP QUERY="q_tbDetail">
        <CFQUERY NAME="q_skuDesc" DATASOURCE="#application.bhs_inventory1#">
            SELECT description
            FROM tb_detail_newDeleted
            WHERE stk_num = #sku#
        </CFQUERY>
        <CFOUTPUT>
            <LI><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#sku#" TARGET="_blank">#sku#</A> #titleCase(q_skuDesc.description)#<BR>
        </CFOUTPUT>
        
    </CFLOOP>
</OL>























