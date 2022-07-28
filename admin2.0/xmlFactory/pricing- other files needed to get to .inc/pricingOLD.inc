<AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header> 
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>Price</MessageType>
    <CFINCLUDE TEMPLATE="/udf_fixPrice.inc">
    <CFQUERY NAME="q_prices" DATASOURCE="#application.bhs_inventory1#">
        SELECT
            ta.vc_skuAlias AS thisSkuAlias,
            t5.sm_eachCost AS thisCost,
            t5.sm_level2   AS thisRetail, 
            t5.si_om       AS thisOM
            
        FROM tb_forAMZ ta, tb_detail5 t5, tb_GET_MERCHANT_LISTINGS_ALL_DATA_ tg
        WHERE ta.vc_sku      = t5.vc_sku
        AND   ta.vc_skuAlias = tg.[seller-sku]
        AND ta.vc_skuAlias='GAFU3UG593'
        -- !!!!!!   repeats
    </CFQUERY>

<TABLE border=1>
            <TR>
                <TD>
                    CurrentRow</TD>
                <TD>
                    thisSkuAlias</TD>
                <TD>
                    thisCost</TD>
                <TD>
                    thisRetail</TD>
                <TD>
                    thisOM</TD>
                <TD>
                    struct_priceMin.price</TD>
                <TD>
                    struct_priceMin.price</TD>
            </TR>




        <CFOUTPUT QUERY="q_prices">
            <CFSCRIPT>
                struct_priceMin = fixPrice(thisOM, thisCost, thisRetail, "dontFormat", "amz");
            </CFSCRIPT>
            <Message>
                <MessageID>#CurrentRow#</MessageID>
                <Price>
                    <SKU>#thisSkuAlias#</SKU>
                    <StandardPrice currency="USD">#struct_priceMin.price#</StandardPrice>
                </Price>
            </Message>

            <TR>
                <TD>
                    #CurrentRow#</TD>
                <TD>
                    #thisSkuAlias#</TD>
                <TD>
                    #thisCost#</TD>
                <TD>
                    #thisRetail#</TD>
                <TD>
                    #thisOM#</TD>
                <TD>
                    #struct_priceMin.price#</TD>
                <TD>                   
                    <CFIF struct_priceMin.minUnits EQ 1>
                        all set, see?:
                    <CFELSE>
                        THERE"S A MIN!:
                    </CFIF>
                    #struct_priceMin.minUnits#</TD>
            </TR>
        </CFOUTPUT> 


</TABLE>
















    <!--- 
        <CFOUTPUT QUERY="q_prices">
            <Message>
                <MessageID>#CurrentRow#</MessageID>
                <Price>
                    <SKU>#thisSku#</SKU>
                    <StandardPrice currency="USD">#thisPrice#</StandardPrice>
                </Price>
            </Message>
        </CFOUTPUT> --->
</AmazonEnvelope>