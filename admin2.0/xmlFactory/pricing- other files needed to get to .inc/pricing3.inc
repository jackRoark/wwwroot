<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header> 
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>Price</MessageType>
    <CFINCLUDE TEMPLATE="/udf_fixPrice.inc">
    <CFQUERY NAME="q_prices" DATASOURCE="#application.bhs_inventory1#"><!--- *!@!@!@!!@#$!@3$!@#$!@#$!@#$!@#   #@ --->
        SELECT
            ta.vc_skuAlias AS thisSkuAlias,
            Min(t5.sm_eachCost) AS thisCost,
            t5.sm_level2   AS thisRetail, 
            t5.si_om       AS thisOM
            
        FROM tb_forAMZ ta, tb_detail5 t5, tb_GET_MERCHANT_LISTINGS_ALL_DATA_ tg
        WHERE ta.vc_sku      = t5.vc_sku
        AND   ta.vc_skuAlias = tg.[seller-sku]
        GROUP BY  ta.vc_skuAlias,
                  --t5.sm_eachCost,
                  t5.sm_level2  ,
                  t5.si_om     
         
    </CFQUERY>
    <CFOUTPUT QUERY="q_prices">
        <CFSCRIPT>
            struct_priceMin = fixPrice(thisOM, thisCost, thisRetail, "dontFormat", "amz");
        </CFSCRIPT><!--- 
                <CFIF struct_priceMin.price EQ true>
                    watchTV
                </CFIF>     --->
            <Message>
                <MessageID>#CurrentRow#</MessageID>
                <Price>
                    <SKU>#thisSkuAlias#</SKU>
                    <StandardPrice currency="USD">#struct_priceMin.price#</StandardPrice>
                </Price>
            </Message>
    </CFOUTPUT>
</AmazonEnvelope>


                <xsd:element name="StandardPrice"             type="OverrideCurrencyAmount"       minOccurs="0"/>
                <xsd:element name="MinimumSellerAllowedPrice" type="StringOverrideCurrencyAmount" minOccurs="0"/>
                <xsd:element name="MaximumSellerAllowedPrice" type="StringOverrideCurrencyAmount" minOccurs="0"/>