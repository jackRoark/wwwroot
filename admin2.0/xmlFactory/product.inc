<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header> 
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>Product</MessageType>
    <PurgeAndReplace>false</PurgeAndReplace>
    <CFSCRIPT>
        its5or4         = GetTimeZoneInfo().utcHourOffset;
        nowUTC_noEncode = dateFormat(DateAdd("d",-1,now()), 'yyyy-mm-dd') & "T" & timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss') & "Z";
    </CFSCRIPT>
    <CFQUERY NAME="q_itemsToList" DATASOURCE="#application.bhs_inventory1#">
      SELECT  TOP <CFOUTPUT>#howManyThisTime#</CFOUTPUT> *
      FROM tb_forAMZ
      WHERE si_ItemPackageQuantity = 1
      AND vc_sku NOT IN (SELECT vc_sku FROM tb_tempKeepTrack)
    </CFQUERY>
    <CFOUTPUT QUERY="q_itemsToList">
        <Message>
                    <MessageID>#CurrentRow#</MessageID>
                    <OperationType>Update</OperationType>
                    <Product>
                        <SKU>#vc_skuAlias#</SKU>
                        <StandardProductID>
                            <Type>GTIN</Type>
                            <Value>#vc_GTIN14#</Value>
                        </StandardProductID>
                        <RelatedProductID>
                            <Type>EAN</Type>
                            <Value>#vc_EAN13#</Value>
                        </RelatedProductID>
                        <ProductTaxCode>A_GEN_TAX</ProductTaxCode>
                        <LaunchDate>#nowUTC_noEncode#</LaunchDate>
                        <ReleaseDate>#nowUTC_noEncode#</ReleaseDate>
                        <Condition>
                            <ConditionType>New</ConditionType><!--- 
                            <ConditionNote>#vc_ConditionNote#</ConditionNote> --->
                        </Condition>
                        <CFIF Len(si_ItemPackageQuantity) GT 1 AND NOT IsNull(vc_BulletPoint2)>
                            <ItemPackageQuantity>#si_ItemPackageQuantity#</ItemPackageQuantity>
                        </CFIF>    
                        <CFIF Len(si_NumberOfItems) GT 1 AND NOT IsNull(si_NumberOfItems)>
                        <NumberOfItems>#si_NumberOfItems#</NumberOfItems>
                        </CFIF>
                        <DescriptionData>
                            <Title>#XMLFormat(vc_Title)#</Title>
                            <Brand>#XMLFormat(vc_Brand)#</Brand>
                            <Description>#XMLFormat(vc_Description)#</Description>
                            <BulletPoint>#XMLFormat(vc_BulletPoint1)#</BulletPoint>
                            <CFIF Len(vc_BulletPoint2) GT 1>
                                <BulletPoint>#XMLFormat(vc_BulletPoint2)#</BulletPoint>
                            </CFIF>
                            <CFIF Len(vc_BulletPoint3) GT 1>
                                <BulletPoint>#XMLFormat(vc_BulletPoint3)#</BulletPoint>
                            </CFIF>
                            <CFIF Len(vc_BulletPoint4) GT 1>
                                <BulletPoint>#XMLFormat(vc_BulletPoint4)#</BulletPoint>
                            </CFIF>
                            <CFIF Len(vc_BulletPoint5) GT 1>
                                <BulletPoint>#XMLFormat(vc_BulletPoint5)#</BulletPoint>
                            </CFIF>
                            <ItemDimensions>
                                <Length unitOfMeasure="IN">#dc_ItemDimensionsL#</Length>
                                <Width  unitOfMeasure="IN">#dc_ItemDimensionsW#</Width>
                                <Height unitOfMeasure="IN">#dc_ItemDimensionsH#</Height>
                                <Weight unitOfMeasure="LB">#dc_ItemDimensionsM#</Weight>
                            </ItemDimensions>
                            <PackageDimensions>
                                <Length unitOfMeasure="IN">#dc_PackageDimensionsL#</Length>
                                <Width  unitOfMeasure="IN">#dc_PackageDimensionsW#</Width>
                                <Height unitOfMeasure="IN">#dc_PackageDimensionsH#</Height>
                            </PackageDimensions>
                            <PackageWeight  unitOfMeasure="LB">#dc_PackageWeight#</PackageWeight>
                            <ShippingWeight unitOfMeasure="LB">#dc_ShippingWeight#</ShippingWeight>
 <!---===== M F G ================ see here -----=======================================================---><!--- 
                             <MerchantCatalogNumber>#XMLFormat(vc_MerchantCatalogNumber)#</MerchantCatalogNumber> --->
                            <MerchantCatalogNumber>#XMLFormat(vc_mfg)#</MerchantCatalogNumber>
                            <CFIF sm_MSRP NEQ 0 AND  NOT IsNull(sm_MSRP)>
                                <MSRP currency="USD">#Trim(cleanFormat(sm_MSRP))#</MSRP>
                            </CFIF>    
                            <CFIF Len(si_MaxOrderQuantity) GT 1 AND  NOT IsNull(si_MaxOrderQuantity)>
                            <MaxOrderQuantity>#si_MaxOrderQuantity#</MaxOrderQuantity>
                            </CFIF>    
                            <Prop65>false</Prop65>
                            <Manufacturer>#XMLFormat(vc_Manufacturer)#</Manufacturer>
 <!---===== M F G ================ see here -----=======================================================--->
                            <MfrPartNumber>#XMLFormat(vc_mfg)#</MfrPartNumber>
                            <CFIF Len(vc_SearchTerms1) GT 1>
                                <SearchTerms>#XMLFormat(vc_SearchTerms1)#</SearchTerms>
                            </CFIF>    
                            <CFIF Len(vc_SearchTerms2) GT 1>
                                <SearchTerms>#XMLFormat(vc_SearchTerms2)#</SearchTerms>
                            </CFIF>    
                            <CFIF Len(vc_SearchTerms3) GT 1>
                                <SearchTerms>#XMLFormat(vc_SearchTerms3)#</SearchTerms>
                            </CFIF>    
                            <Memorabilia>false</Memorabilia>
                            <Autographed>false</Autographed>
                            <ItemType>#vc_ItemType#</ItemType>
                            <IsGiftWrapAvailable>false</IsGiftWrapAvailable>
                            <IsGiftMessageAvailable>false</IsGiftMessageAvailable>
                            <IsDiscontinuedByManufacturer>false</IsDiscontinuedByManufacturer>
                            <MaxAggregateShipQuantity>#si_MaxAggregateShipQuantity#</MaxAggregateShipQuantity>
                        </DescriptionData>
                        <ProductData>
                            <#vc_ProductData#>
                                <ProductType>
                                    <#vc_ProductType#></#vc_ProductType#>
                                </ProductType>
                            </#vc_ProductData#>
                        </ProductData>
                    </Product>
        </Message>
        <CFQUERY NAME="i_itemsATtempted" DATASOURCE="#application.bhs_inventory1#">
          INSERT INTO tb_tempKeepTrack(
            vc_sku)
          VALUES('#vc_sku#')
        </CFQUERY>
    </CFOUTPUT>
</AmazonEnvelope>