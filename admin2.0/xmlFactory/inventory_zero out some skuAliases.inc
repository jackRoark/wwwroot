<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header> 
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>Inventory</MessageType>
  <!---   <CFQUERY NAME="q_qty" DATASOURCE="#application.bhs_inventory1#">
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
    </CFQUERY> --->
    <CFQUERY NAME="q_deadOnes" DATASOURCE="#application.bhs_inventory1#">
        SELECT [seller-sku] AS thisSku
FROM tb__GET_MERCHANT_LISTINGS_ALL_DATA_
WHERE [seller-sku] IN (

'GAJJKPGM14',
'B6Q14J6M66',
'B63GWYNB00',
'B6S2PZP128',
'FAD5FWHB45',
'GAHQCZBY07',
'B6CWU5G119',
'HA11RDSP60',
'B6DOFNQ342',
'GAHQAZ4G32',
'GAIMAPVM03',
'HAGOTK4D51',
'HA2E4ZHG36',
'B6S2PZJD29',
'B6X4DNZ130',
'B63MPK4T83',
'B6LML4JA24',
'B6WHBTIF88',
'FCD3WJBJ02',
'HA11RDXP47',
'GAJJJP3B71',
'GAJJKPVB23',
'HAGOTK5D43',
'FAY4GUNG80',
'HAZVXDB624',
'B6S2PZNE45',
'B6RFNACL04',
'FAX3INXD18',
'B63MKKMT02',
'FAOUN3AA45'
)
    </CFQUERY>
    <CFOUTPUT QUERY="q_deadOnes"><!--- 
            <CFSET CurrentRow_secondBatch = q_qty.RecordCount + CurrentRow> --->
        <Message>
            <MessageID>#q_deadOnes.CurrentRow#</MessageID>
            <OperationType>Update</OperationType>
            <Inventory>
                <SKU>#thisSku#</SKU>
                <Quantity>0</Quantity>
                <FulfillmentLatency>1</FulfillmentLatency>
            </Inventory>
        </Message>
    </CFOUTPUT>
</AmazonEnvelope>