<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header>  
    <MessageType>Product</MessageType>
    <PurgeAndReplace>false</PurgeAndReplace>

<!--- 

****************************************-==============================
IT WAS THE DATE THAT WAS BEING ENCODED! (or NOT encoded?)
=========================================================================
 --->



    <CFSCRIPT>
            its5or4         = GetTimeZoneInfo().utcHourOffset;
            nowUTC_noEncode = dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss') & "Z";
            // thisAmazonOrderID         = AmazonOrderID; 
            // thisShippingMethodL       = ShippingMethodL;                              
            // thisShippingMethodLC      = ShippingMethodLC;                               
            // thisAmazonOrderItemCode   = AmazonOrderItemCode;                                  
            // thisQuantity              = Quantity;                             
            // thisFulfillmentDate       = FulfillmentDate;                              
            // thisShipperTrackingNumber = ShipperTrackingNumber;
    
            // //adjustments:   
            // if(Left(thisShippingMethodL, 3) IS "Exp"  OR  Left(thisShippingMethodLC, 3) IS "Exp"){
            //     thisShippingMethod = "Expedited";
            // }else{
            //     thisShippingMethod = "Standard";
            // }
            // thisFulfillmentDateUTC = dateFormat(DateAdd("h",5,thisFulfillmentDate), 'yyyy-mm-dd') & "T" & timeFormat(DateAdd("h",5,thisFulfillmentDate), 'HH:mm:ss') & "Z";
            // thisCurrentRow         = CurrentRow;
        </CFSCRIPT><!--- 
        <CFLOOP QUERY="q_product"> --->
            <CFOUTPUT>
                <Message>
                    <MessageID>1</MessageID>
                    <OperationType>Update</OperationType>
                    <Product>
                        <SKU>54F503</SKU>
                        <StandardProductID>
                            <Type>GTIN</Type>
                            <Value>00031857550820</Value>
                        </StandardProductID>
                        <RelatedProductID>
                            <Type>EAN</Type>
                            <Value>0031857550820</Value>
                        </RelatedProductID>
                        <ProductTaxCode>A_GEN_TAX</ProductTaxCode>
                        <LaunchDate>#nowUTC_noEncode#</LaunchDate>
                        <ReleaseDate>#nowUTC_noEncode#</ReleaseDate>
                        <Condition>
                            <ConditionType>New</ConditionType>
                            <ConditionNote>Price indicated is for a CASE of 30 each, brand new and factory sealed.</ConditionNote>
                        </Condition>
                        <ItemPackageQuantity>30</ItemPackageQuantity>
                        <NumberOfItems>30</NumberOfItems>

                        <DescriptionData>
                            <Title>30 each - Sigma 1 in.Galvanized Steel Electrical Conduit Coupling (02-55082)</Title>
                            <Brand>Gampak</Brand>
                            <Description>
                                Sigma
                                1 in.
                                Galvanized Steel
                                Electrical Conduit Coupling.
                                IMC.
                                Paintable or Stainable.
                                UL Listed.
                                Application: Joining two lengths of threaded rigid conduit.
                                CSA Listed.
                                Boxed.
                                Gray.
                                ETL Listed.
                            </Description>
                            <BulletPoint>1-inch Electrical Conduit Coupling</BulletPoint>
                            <BulletPoint>Galvanized Steel</BulletPoint>
                            <BulletPoint>Packaged as a case of 30 couplings</BulletPoint>
                            <BulletPoint>Application: Joining two lengths of threaded rigid conduit.</BulletPoint>
                            <BulletPoint>CSA Listed.</BulletPoint>
                            <ItemDimensions>
                                <Length unitOfMeasure="IN">2.0</Length>
                                <Width  unitOfMeasure="IN">1.5</Width>
                                <Height unitOfMeasure="IN">1.5</Height>
                                <Weight unitOfMeasure="LB">0.3</Weight>
                            </ItemDimensions>
                            <PackageDimensions>
                                <Length unitOfMeasure="IN">5.2</Length>
                                <Width  unitOfMeasure="IN">5.2</Width>
                                <Height unitOfMeasure="IN">5.2</Height>
                            </PackageDimensions>
                            <PackageWeight  unitOfMeasure="LB">9.0</PackageWeight>
                            <ShippingWeight unitOfMeasure="LB">9.9</ShippingWeight>
                            <MerchantCatalogNumber>CJCEC-1591</MerchantCatalogNumber>
                            <MSRP currency="USD">4.99</MSRP>
                            <MaxOrderQuantity>1001</MaxOrderQuantity>
                            <Prop65>false</Prop65>

                            <Manufacturer>Sigma Electric Manufacturing Corp.</Manufacturer>
                            <MfrPartNumber>7079095</MfrPartNumber>
                            <SearchTerms>Electrical Supplies</SearchTerms>
                            <SearchTerms>Electrical Fittings</SearchTerms>
                            <SearchTerms>Electrical Metal Conduit</SearchTerms>
                            <Memorabilia>false</Memorabilia>
                            <Autographed>false</Autographed>
                            <ItemType>conduit-fittings</ItemType>
                            <IsGiftWrapAvailable>false</IsGiftWrapAvailable>
                            <IsGiftMessageAvailable>false</IsGiftMessageAvailable>
                            <IsDiscontinuedByManufacturer>false</IsDiscontinuedByManufacturer>
                            <!--- case qty divied by om_amz --->
                            <MaxAggregateShipQuantity>30</MaxAggregateShipQuantity>
                        </DescriptionData>
                        <ProductData>
                            <HomeImprovement>
                                <ProductType>
                                    <Electrical></Electrical>
                                </ProductType>
                            </HomeImprovement>
                        </ProductData>
                    </Product>
                </Message>
            </CFOUTPUT>
</AmazonEnvelope>