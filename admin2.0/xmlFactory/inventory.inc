<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header> 
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>Inventory</MessageType>
    <CFQUERY NAME="q_qty" DATASOURCE="#application.bhs_inventory1#">
        SELECT
            ta.vc_skuAlias AS thisSku,
            CASE WHEN SUM(si_RscQty) - si_om * 2 > 0
                 THEN SUM(si_RscQty) - si_om * 2
            ELSE
                0
            END AS thisQty
        FROM tb_forAMZ ta, tb_detail4 t4, tb__GET_MERCHANT_LISTINGS_ALL_DATA_ tg
        WHERE ta.vc_sku      = t4.vc_sku
        AND   ta.vc_skuAlias = tg.[seller-sku]
        GROUP BY  ta.vc_skuAlias, si_om
    </CFQUERY>
    <CFOUTPUT QUERY="q_qty">
        <Message>
            <MessageID>#CurrentRow#</MessageID>
            <OperationType>Update</OperationType>
            <Inventory>
                <SKU>#thisSku#</SKU>
                <Quantity>#thisQty#</Quantity>
                <FulfillmentLatency>1</FulfillmentLatency>
            </Inventory>
        </Message>
    </CFOUTPUT>
    <CFQUERY NAME="q_deadOnes" DATASOURCE="#application.bhs_inventory1#">
        SELECT [seller-sku] AS thisSku
        FROM [tb__GET_MERCHANT_LISTINGS_ALL_DATA_]
        WHERE [seller-sku] NOT IN (
            SELECT ta.vc_skuAlias
            FROM tb_forAMZ ta, tb_detail4 t4, tb__GET_MERCHANT_LISTINGS_ALL_DATA_ tg
            WHERE ta.vc_sku      = t4.vc_sku
            AND   ta.vc_skuAlias = tg.[seller-sku]
        )
        AND quantity > 0
    </CFQUERY>
    <CFOUTPUT QUERY="q_deadOnes">
        <CFSET CurrentRow_secondBatch = q_qty.RecordCount + CurrentRow>
        <Message>
            <MessageID>#CurrentRow_secondBatch#</MessageID>
            <OperationType>Update</OperationType>
            <Inventory>
                <SKU>#thisSku#</SKU>
                <Quantity>0</Quantity>
                <FulfillmentLatency>1</FulfillmentLatency>
            </Inventory>
        </Message>
    </CFOUTPUT>
</AmazonEnvelope>