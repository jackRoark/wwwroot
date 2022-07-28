<!--- ==========================================================================

   Template:    json_bulkUpdatePriceQuantity.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/20/18 5:02A Monday

Description:    generate json to be used in api_bulkUpdatePriceQuantity.cfm
                
      Notes:    from json_createOffer.cfm
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">

<CFOUTPUT>
{
    "offers": [
        {
            "availableQuantity": #thisAvailableQuantity#,
            "offerId": "#q_iterator.vc_offer_offerID#",
            "price": {
                "currency": "USD",
                "value": "#q_iterator.sm_minRetail#"
            }
        }
    ],
    "shipToLocationAvailability": {
        "quantity": #thisShipToLocationAvailability_quantity#
    },
    "sku": "#q_iterator.vc_skuAlias#"
}
</CFOUTPUT>



    "pricingSummary": {
        "originalRetailPrice": {
            "value": "#q_singleDescItems.sm_cqdRetail#",
            "currency": "USD"
        },
        "price": {
            "value": "#q_singleDescItems.sm_minRetail#",
            "currency": "USD"
        }
    }