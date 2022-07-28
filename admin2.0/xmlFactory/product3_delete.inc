<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header>  
    <MessageType>Product</MessageType><!--- 
    <PurgeAndReplace>false</PurgeAndReplace> --->
    <CFQUERY NAME="q_skusToDelete" DATASOURCE="#application.bhs_inventory1#">
        SELECT [seller-sku] AS thisSKU
        FROM tb_GET_MERCHANT_LISTINGS_ALL_DATA_
        WHERE [seller-sku] <> '54F503'        
    </CFQUERY>
    <CFOUTPUT QUERY="q_skusToDelete">
        <Message>
            <MessageID>#CurrentRow#</MessageID>
            <OperationType>Delete</OperationType>
            <Product>
                <SKU>#thisSKU#</SKU>
            </Product>
        </Message>
    </CFOUTPUT>
</AmazonEnvelope>