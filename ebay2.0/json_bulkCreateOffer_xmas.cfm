<!--- ==========================================================================

   Template:    json_bulkCreateOffer_xmas.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    12/15/18 10:20A Saturday

Description:    generate json to be used in 
                api_createOffer.cfm 
                api_bulkCreateOffer.cfm
                
      Notes:    from json_createOrReplaceInventoryItem.cfm
                from json_createOffer.cfm 
                from json_bulkCreateOffer.cfm

                12/15/18 10:28A Saturday
                saving as:
                json_bulkCreateOffer.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">

<CFOUTPUT>
{ 
    "sku"                   : "#q_singleDescItems.vc_skuAlias#",
    "marketplaceId"         : "EBAY_US",
    "format"                : "FIXED_PRICE",
    "availableQuantity"     : "#thisAvailableQuantity#",<!--- constant --->
    "categoryId"            : "#q_singleDescItems.vc_categoryID#",
    "listingDescription"    : #final_description#,
    "listingPolicies":
        { 
        "fulfillmentPolicyId": "133791364011",
        "paymentPolicyId"    : "125639729011",
        "returnPolicyId"     : "125639133011"
        },

    "merchantLocationKey" : "Default-US",

    "pricingSummary":
        { 
        "price":
            { 
            "currency": "USD",
            "value"   : "#q_singleDescItems.sm_cqdRetail#"
            }
        }
}
</CFOUTPUT>