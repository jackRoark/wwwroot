<!--- ==========================================================================

Template:           admin_xmlBuild_Product.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/11/2007   

Description:        Step 1 of 4 for update amz
                    (Product, Price, Inventory, ProductImage)

Notes:              this needs to be changed to  incremental once it'sj running
                    like a well oiled macine!
                    
                            TURN OFF DEBUGGING!!!
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_bullets_amz.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_amzSearchTerms.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFINCLUDE TEMPLATE="udf_tonyXMLFormat.inc">
<CFSET cacheDays = "#CreateTimeSpan(0, 0, 0, 0)#">
<CFPARAM NAME="writeFile" DEFAULT="true">
<CFPARAM NAME="uPDATEoRpARTIALuPDATE" DEFAULT="Update"><!--- 
<CFPARAM NAME="jobName" DEFAULT="500">
<CFPARAM NAME="start" DEFAULT="5011">
<CFPARAM NAME="finish" DEFAULT="500"> --->
<CFPARAM NAME="debugName" DEFAULT="cuizinart">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#">
<!--- 
SELECT CAST(ace_retail AS money) AS "ace_retail",
	CAST(each_cost AS money) AS "each_cost", 
	CAST(wgt AS real) AS "wgt",
	stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, prod_grp_cod, dom_qty, uom_text, abb_cntry_name

FROM tb_detail
WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 8.5 ---><!--- 
--AND (uom_text = 'EA' OR uom_text = '') 
--AND CAST(wgt AS real) < 65    --->
<!--- AND     stk_num NOT IN (
    SELECT stk_num <!--- --work around  --->
    FROM tb_detail
    WHERE stk_num  IN ( 
        SELECT sku
        FROM tb_sellerCentral_live
    )
) --->

SELECT *
FROM tb_detail<!--- if you're going to update a single item then replace 61 with 1 in the loop --->
WHERE stk_num = 63026<!--- 
WHERE stk_num = 1339498 ---><!--- 
WHERE stk_num = 6138952 ---><!--- 
WHERE stk_num = 5011887  ---> <!---
WHERE stk_num = 5124573 --->  
<!--- WHERE not mixed ---><!--- 
WHERE stk_num NOT IN (
                        SELECT vc_sku
                        FROM tb_mixedNumbers                    
                        ) --->
                        <!--- 
AND stk_num = 1014133 --->

    <!--- because I'm only updating the date and don't want to have to deal iwht the failed ones again ---><!--- 
    AND stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_sellerCentral_failedProductCfm                    
                            ) --->
ORDER BY stk_num
</CFQUERY><!--- 
<CFSET debugName = "_" & ""> --->


<CFIF q_allInventory.RecordCount EQ 0>
    <BR><B STYLE="color:red">Nothing was written. (q_allInventory.RecordCount EQ <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT>)
<CFELSE>
    <CFSET start = 1>
    <CFSET records = "#q_allInventory.RecordCount#">
    <CFSET howManyPerFile = 1000>
    <CFSET maxLoop = Ceiling((records - start + 1) / howManyPerFile)>
    <CFSET finish = start + howManyPerFile>
    <CFSET adder = finish - 1>
    <!--- 
    <CFTRY> --->
    <CFLOOP INDEX="i" FROM="1" TO="#maxLoop#">
        <CFSET jobName = start & "_" & finish><!--- 
        <CFSET jobName = "_polyProTEch"> --->
    
        <CFXML VARIABLE="xml_thisXMLvariable">
            <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
                <Header>
                    <DocumentVersion>1.01</DocumentVersion>
                    <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
                </Header>
                <MessageType>Product</MessageType>
                    <CFLOOP QUERY="q_allInventory" STARTROW="#start#" ENDROW="#finish#">
                        <!---vendor--->
                        <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
                            SELECT vendorName
                            FROM tb_vendorNumNam
                            WHERE vendorNumber = #q_allInventory.vendor_no#
                        </CFQUERY><!--- 
                        <CFQUERY name="q_itemType" datasource="#application.bhs_inventory1_AMZ#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
                            SELECT vc_template, vc_itemType
                            FROM tb_merchCls_AMZ
                            WHERE merchCls_id = #q_allInventory.merch_cls_code#
                        </CFQUERY> --->
                        <CFSET bullets          = getBullets(stk_num)>
                        <CFSET this_searchTerms = makeSearchTerms(bullets.periodSeparated)>
                        
                        
                        <!--- min unit 2222222222222222222 --->
                        <CFSET this_priceMinUnits   = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat", "amz")>
                        <CFSET this_price           = this_priceMinUnits.price>
                        <CFSET this_minUnits        = this_priceMinUnits.minUnits>
                        <CFIF this_minUnits GT 1>
                            <CFSET unitBlurb = "#this_minUnits# UNITS at $#this_price# per unit.">
                        <CFELSE>
                            <CFSET unitBlurb = "one unit.">
                        </CFIF>
                        
                        <!--- om text 111111111111111 --->
                        <CFSET rv_OMtext        = buildOMtext(dom_qty, uom_text)>
                        <CFIF rv_OMtext.omText EQ "each" AND this_minUnits EQ 1>
                            <CFSET omText_title = "">
                            <CFSET numberOfUnits = 1>
                        <CFELSE>
                            <CFSET omText_title = omText & " x " & this_minUnits * dom_qty  & ": ">
                            <CFIF omText IS "">
                                <CFSET omText_title = this_minUnits * dom_qty  & " each: ">
                            </CFIF>
                            <CFSET numberOfUnits = this_minUnits * dom_qty>
                        </CFIF> 
                        
                        
                        
                        <!--- 
                        <CFSET omText_fixed     = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""))> --->
                        <CFSET country          = Trim(titleCase(abb_cntry_name))>
                        <CFIF country IS "United States">
                            <CFSET country = "(TBA)">
                        </CFIF>
                        <CFSCRIPT>
                            SKU                 = Trim(stk_num);
                            //why the FUCK am I encoding, decoding, and then formatting? --see commnet at http://livedocs.adobe.com/coldfusion/7/htmldocs/00000668.htm#139554
                            Title               = tonyXMLFormat(Left(Replace(omText_title & bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") ", 500));
                            //Brand               = if{what's in quotes of bullet one}else{Trim(titleCase(q_vendor.vendorname));}
                            Brand               = tonyXMLFormat(Trim(titleCase(q_vendor.vendorname)));
                            Description2        = tonyXMLFormat("Sold as " & #unitBlurb# & " (1 unit = " & #rv_OMtext.omText# & ".) " & Replace(Left(bullets.periodSeparated & " Manufacturer number: " & Trim(mfr_num) & ". SKU ##: " & Trim(stk_num) & ". Country of origin: " & country & ". Distributed by " & Trim(titleCase(q_vendor.vendorname)) & ".", 2000),"..",  "." ,  "ALL" ));
                            //Description3        = Replace(Description2, "&##x19", " ", "ALL");
                            //Description3        = Replace(Description2, "*", ". ", "ALL");
                            BulletPoint1        = tonyXMLFormat(bullets.1);
                            BulletPoint2        = tonyXMLFormat(bullets.2);
                            BulletPoint3        = tonyXMLFormat(bullets.3);
                            BulletPoint4        = tonyXMLFormat(bullets.4);
                            BulletPoint5        = tonyXMLFormat(bullets.5);
                            //ItemDimensions      = tonyXMLFormat(Trim(wgt));
                            ShippingWeight      = tonyXMLFormat(Trim(wgt) * this_minUnits);
                            MerchantCatalogNumber = tonyXMLFormat(Trim(mfr_num));
                            //MSRP                = level2 + 20% rounded up to .99
                            Manufacturer        = tonyXMLFormat(Left(Trim(titleCase(q_vendor.vendorname)),50));
                            MfrPartNumber       = tonyXMLFormat(Trim(mfr_num));
                            SearchTerms1        = tonyXMLFormat(this_searchTerms.1);
                            SearchTerms2        = tonyXMLFormat(this_searchTerms.2);
                            SearchTerms3        = tonyXMLFormat(this_searchTerms.3);
                            SearchTerms4        = tonyXMLFormat(this_searchTerms.4);
                            SearchTerms5        = tonyXMLFormat(this_searchTerms.5);     
                            //ItemType            = Trim(q_itemType.vc_itemType);
                            //ProductData         = Trim(q_itemType.vc_template);
                        </CFSCRIPT>
                        <CFOUTPUT>
                            <Message>
                                <MessageID>#q_allInventory.CurrentRow#</MessageID>
                                <OperationType>#uPDATEoRpARTIALuPDATE#</OperationType>
                                <Product>
                                    <SKU>#SKU#</SKU> 
                                    <StandardProductID>
                                        <Type>UPC</Type>
                                        <Value>#upc#</Value>
                                    </StandardProductID> 
                                    <ProductTaxCode>A_GEN_NOTAX</ProductTaxCode>
                                         <LaunchDate>2009-07-01T15:21:49-08:00</LaunchDate>
                                    <DiscontinueDate>2010-07-01T15:21:49-08:00</DiscontinueDate> 
                                        <ReleaseDate>2009-07-01T15:21:49-08:00</ReleaseDate>  
                                    <Condition>
                                        <ConditionType>New</ConditionType>
                                        <ConditionNote>Price indicated is for #unitBlurb# (1 unit = #rv_OMtext.omText#.) We only sell direct-from-warehouse, brand new merchandise.</ConditionNote>
                                    </Condition><!--- 
                                    <ItemPackageQuantity>12</ItemPackageQuantity>
                                    <NumberOfItems>24</NumberOfItems> --->
                                    <DescriptionData>
                                        <Title>#Title#</Title><!--- 
                                        <Brand>what's in qutoes, else, mfg name</Brand> --->
                                        <CFIF Len(Brand) GT 0><Brand>#Brand#</Brand></CFIF> 
                                        <Description>#Description2#</Description>
                                        <CFIF Len(BulletPoint1) GT 0 AND Len(BulletPoint1) LTE 100 AND BulletPoint1 NEQ "the"><BulletPoint>#BulletPoint1#</BulletPoint></CFIF>
                                        <CFIF Len(BulletPoint2) GT 0 AND Len(BulletPoint2) LTE 100 AND BulletPoint2 NEQ "the"><BulletPoint>#BulletPoint2#</BulletPoint></CFIF>
                                        <CFIF Len(BulletPoint3) GT 0 AND Len(BulletPoint3) LTE 100 AND BulletPoint3 NEQ "the"><BulletPoint>#BulletPoint3#</BulletPoint></CFIF>
                                        <CFIF Len(BulletPoint4) GT 0 AND Len(BulletPoint4) LTE 100 AND BulletPoint4 NEQ "the"><BulletPoint>#BulletPoint4#</BulletPoint></CFIF>
                                        <CFIF Len(BulletPoint5) GT 0 AND Len(BulletPoint5) LTE 100 AND BulletPoint5 NEQ "the"><BulletPoint>#BulletPoint5#</BulletPoint></CFIF><!--- 
                                        comes out twice in under Product Details
                                        <ItemDimensions>
                                            <Weight unitOfMeasure="LB">#ItemDimensions#</Weight>
                                        </ItemDimensions> --->
                                        <ShippingWeight unitOfMeasure="LB">#ShippingWeight#</ShippingWeight>
                                        <MerchantCatalogNumber>#MerchantCatalogNumber#</MerchantCatalogNumber><!--- 
                                        <MSRP></MSRP> --->
                                        <CFIF Len(Manufacturer) GT 0 AND Len(BulletPoint1) LTE 100><Manufacturer>#Manufacturer#</Manufacturer></CFIF>
                                        <MfrPartNumber>#MfrPartNumber#</MfrPartNumber>
                                        <CFIF Len(SearchTerms1) GT 0 AND Len(SearchTerms1) LTE 100 AND SearchTerms1 NEQ "a"><SearchTerms>#SearchTerms1#</SearchTerms></CFIF>
                                        <CFIF Len(SearchTerms2) GT 0 AND Len(SearchTerms2) LTE 100 AND SearchTerms2 NEQ "a"><SearchTerms>#SearchTerms2#</SearchTerms></CFIF>
                                        <CFIF Len(SearchTerms3) GT 0 AND Len(SearchTerms3) LTE 100 AND SearchTerms3 NEQ "a"><SearchTerms>#SearchTerms3#</SearchTerms></CFIF>
                                        <CFIF Len(SearchTerms4) GT 0 AND Len(SearchTerms4) LTE 100 AND SearchTerms4 NEQ "a"><SearchTerms>#SearchTerms4#</SearchTerms></CFIF>
                                        <CFIF Len(SearchTerms5) GT 0 AND Len(SearchTerms5) LTE 100 AND SearchTerms5 NEQ "a"><SearchTerms>#SearchTerms5#</SearchTerms></CFIF><!--- 
                                        <CFIF Len(ItemType) GT 0 AND Len(BulletPoint1) LTE 100><ItemType>#ItemType#</ItemType></CFIF> --->
                                        <IsGiftWrapAvailable>false</IsGiftWrapAvailable>
                                        <IsGiftMessageAvailable>false</IsGiftMessageAvailable>
                                    </DescriptionData><!--- 
                                    <ProductData>#ProductData#</ProductData> 
                                    above probably goes in 
                                    <Product><ProductData><Home></Home></ProductData></Product>
                                    or 
                                    <HomeImprovement><ProductType></ProductType></HomeImprovement>
                                    --->
                                    <ProductData>
                                        <Tools>
                                            <NumberOfItemsInPackage>#numberOfUnits#</NumberOfItemsInPackage> 
                                        </Tools><!--- 
                                        neither below work
                                        <Home>
                                            <ProductType>SeedsAndPlants</ProductType>
                                            <ItemPackageQuantity>4</ItemPackageQuantity> 
                                        </Home>
                                        <Home>
                                            <Parentage>variation-parent</Parentage> 
                                            <VariationData>
                                                <VariationTheme>Size-Color</VariationTheme> 
                                            </VariationData>
                                            <Material>cotton</Material> 
                                            <ThreadCount>500</ThreadCount> 
                                            <ItemPackageQuantity>4</ItemPackageQuantity> 
                                        </Home> --->
                                    </ProductData>
                                </Product>
                            </Message>
                        </CFOUTPUT>
                    </CFLOOP>
            </AmazonEnvelope>
        </CFXML>
        <CFSET records = "#q_allInventory.RecordCount#">
        <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records & debugName><!--- 
        <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & q_tbDetail.RecordCount> --->
        <CFSET fileName = "Product_" & fileNameSuffix & ".xml">
        <CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\"><!--- checkItFirst\ --->
        <CFSET fullPath = path & fileName>
        <CFSET string_thisString = ToString(xml_thisXMLvariable)>
        <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
        <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing.
        
        <CFSET start = finish + 1>
        <CFSET finish = start + adder>
    </CFLOOP>
    
<!---     <CFCATCH><!--- 
        <CFOUTPUT>
        sku: #sku#
        title: #title# 
        <OL>
        	<LI>d2. #Description2#</LI>
        	<LI>#BulletPoint1#</LI>
        	<LI>#BulletPoint2#</LI>
        	<LI>#BulletPoint3#</LI>
        	<LI>#BulletPoint4#</LI>
        	<LI>#BulletPoint5#</LI>
        	<LI>dimensions #ItemDimensions#</LI>
        	<LI>wgt #ShippingWeight#</LI>
        	<LI>mfg #MerchantCatalogNumber#</LI>
        	<LI>brand #Manufacturer#</LI>
        	<LI>mfg #MfrPartNumber#</LI>
        	<LI>#SearchTerms1#</LI>
        	<LI>#SearchTerms2#</LI>
        	<LI>#SearchTerms3#'</LI>
        	<LI>Searc</LI>
        	<LI>rms4#</LI>
        	<LI>#SearchTerms5#</LI>
        </OL>
        </CFOUTPUT>  --->
            <CFABORT SHOWERROR="cfcaught">
    </CFCATCH> ---><!--- 
    </CFTRY> --->

</CFIF>
  <BR><BR>
alana