<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header> 
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>Price</MessageType>
    <CFQUERY NAME="q_prices" DATASOURCE="#application.bhs_inventory1#">
        SELECT vc_skuAlias, sm_standardPrice, sm_minRetail, sm_maxRetail
        FROM tb_price_minMaxStd         
    </CFQUERY>
    <CFOUTPUT QUERY="q_prices">
            <Message>
                <MessageID>#CurrentRow#</MessageID>
                <Price>
                    <SKU>#vc_skuAlias#</SKU>
                    <StandardPrice currency="USD">#sm_standardPrice#</StandardPrice>
                    <MinimumSellerAllowedPrice currency="USD">#sm_minRetail#</MinimumSellerAllowedPrice>
                    <MaximumSellerAllowedPrice currency="USD">#sm_maxRetail#</MaximumSellerAllowedPrice>
                </Price>
            </Message>
    </CFOUTPUT>
</AmazonEnvelope>

