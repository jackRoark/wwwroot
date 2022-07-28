<!--- ==========================================================================

Template:           admin_xmlBuild_Product_upc.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/3/2007  

Description:        for inserting all the missing UPCs (and updating the ones 
                    that need it, which will move them to existing listings with
                    existing UPCs) because amz is demanding it.

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="writeFile" DEFAULT="true">
<CFSET jobName = "weightUPCupdate">

<CFXML VARIABLE="xml_thisXMLvariable">
<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>
        <DocumentVersion>1.01</DocumentVersion>
        <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
    </Header>
    <MessageType>Product</MessageType>
    <CFQUERY NAME="q_tbDetail" DATASOURCE="#application.bhs_inventory1#" MAXROWS="5">  
        SELECT stk_num, upc, mfr_num, wgt
        FROM tb_detail
        WHERE  (upc IS NOT NULL AND upc <> '' AND LEN(upc) = 12 AND upc <> '000000000000')
        AND stk_num IN(
            SELECT sku
              FROM tb_sellerCentral_live
        )<!--- 
        AND (stk_num LIKE '1%' OR stk_num LIKE '2%') ---><!--- 
        AND (stk_num LIKE '3%' OR stk_num LIKE '4%' OR stk_num LIKE '5%') --->
        AND (stk_num LIKE '6%' OR stk_num LIKE '7%' OR stk_num LIKE '8%' OR stk_num LIKE '9%')
    </CFQUERY>
    <CFIF q_tbDetail.RecordCount EQ 0>
        <CFSET writeFile = false>
    <CFELSE>
        <CFOUTPUT QUERY="q_tbDetail">       
             <Message>
                <MessageID>#CurrentRow#</MessageID>
                <OperationType>PartialUpdate</OperationType>
                <Product>
                    <SKU>#stk_num#</SKU> 
                    <StandardProductID>
                        <Type>UPC</Type>
                        <Value>#upc#</Value>
                    </StandardProductID>
                    <ProductTaxCode>A_GEN_NOTAX</ProductTaxCode>
                    <DescriptionData> 
                        <Title>Decorative Bell Aerator</Title>
                        <Brand>Danco</Brand>
                        <Description>Decor Aerator Chrome. Bell shaped. 15/16" male-female thread. Fits most faucets. Carded. Chrome. Made in Taiwan by Danco Corp. Sold as 2 each.</Description>
                        <BulletPoint>Bell shaped,15/16" male-female thread</BulletPoint>
                        <BulletPoint>Fits most faucets  </BulletPoint>
                        <BulletPoint>Carded </BulletPoint>
                        <BulletPoint>Fits most faucets  </BulletPoint>
                        <BulletPoint>Carded </BulletPoint><!--- ---><!--- 
                        <ShippingWeight unitOfMeasure="LB">#Trim(wgt)#</ShippingWeight> ---><!--- 
                        <CFSET mfr_num_clean = Trim(REReplaceNoCase(Lcase(mfr_num), "[^a-zA-Z0-9_-]", "", "ALL"))> ---><!--- 
                        <MerchantCatalogNumber>#mfr_num_clean#</MerchantCatalogNumber> ---><!--- 
                        <MSRP currency="USD">50.00</MSRP> ---><!--- 
                        <Manufacturer ModelNumber="#Trim(mfr_num_clean)#">Danco Corp.</Manufacturer> ---><!--- --->
                        <MfrPartNumber>#Trim(mfr_num)#</MfrPartNumber> <!--- 
                        <Manufacturer ModelNumber="#Trim(mfr_num_clean)#" /> ---><!--- 
                        <IsGiftWrapAvailable>false</IsGiftWrapAvailable>
                        <IsGiftMessageAvailable>false</IsGiftMessageAvailable> --->
                    </DescriptionData> 
                </Product>
            </Message>
        </CFOUTPUT>
    </CFIF>
</AmazonEnvelope>
</CFXML>
  
<CFSET records = "#q_tbDetail.RecordCount#">
<CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records><!--- 
<CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & q_tbDetail.RecordCount> --->
<CFSET fileName = "Product_upc_" & fileNameSuffix & ".xml">
<CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\">
<CFSET fullPath = path & fileName>
<CFSET string_thisString = ToString(xml_thisXMLvariable)>
<CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">

<CFIF writeFile IS true>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing. <!--- 
    <CFDUMP VAR="#xml_thisXMLvariable#"> --->
<CFELSE>
    <BR><B STYLE="color:red"><CFOUTPUT>#fileName#</CFOUTPUT></B> was NOT written. (q_tbDetail.RecordCount EQ <CFOUTPUT>#q_tbDetail.RecordCount#</CFOUTPUT>)
</CFIF>