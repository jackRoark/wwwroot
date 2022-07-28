<!--- ==========================================================================

   Template:    json_productAddUpdate.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    5/25/19 5:27A Saturday

Description:    generate json to be used in api_productUpdate.cfm (soon to be
                api_productAddUpdate.cfm)
                
      Notes:    from json_bulkCreateOrReplaceInventoryItem.cfm

                DON'T WRAP #SerializeJSON(brand)# IN QUOTES
                    
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


**************************************************** --->
<CFOUTPUT>
   {
      "baseSku":"#base_SKU#",
      "variants":[
         {
            "sku":"#base_SKU#",
            "manufacturerPartNumber":"#manufacturer_part_number#",
            "globalTradeItems":{
               "EAN":"#gtin_value#"
            },
            "shippingPackage":{
               "weight":{
                  "unit":"lb",
                  "value":#weight#
               }
            },
            "inventory":{
               "quantity":#quantity#,
               "returnQuantityOnCancel":false
            }
         }
      ],
      "productListedShops":[
         {
            "shopKey":{
               "marketplaceIdentifier":"us",
               "shopUrl":"jejco"
            },
            "title":{
               "en_US":#SerializeJSON(name)#
               <!--- "en_US":"DYN put" --->
            },
            "description":{
               "en_US":#SerializeJSON(description_1)#
            },
            "brand":#SerializeJSON(brand)#,
            "manufacturer":#SerializeJSON(manufacturer)#,
            "marketplaceRakutenCategoryId":#rakuten_product_category_id#,
            "tagline":{
                <!--- ignored by rak?--->
               "en_US":"Free shipping on this item for a limited time!"
            },
        "images": [
            <CFLOOP QUERY="q_imageList">
               {
                  "url":"https://storage.googleapis.com/assets.zuhof.com/#vc_name#",
                  <!--- ignored --->
                  "alt":"Free Shipping!"
               }                
                <CFIF CurrentRow NEQ RecordCount>
                    ,
                </CFIF>    
            </CFLOOP>
        ],
            "variantInfos":{
               "#base_SKU#":{
                  "pricing":{
                     <!--- "price":#price#, --->
                     "price":#NumberFormat(price,".99")#,
                     "currencyCode":"USD"
                  },
                  "shippingPreparationTime":"8d"    
               }
            },
      "shippingMethods": [
        "Expedited",
        "Standard"
      ]

            ,
            "displayPeriod":{
               "startTime":"1970-01-01T00:00:00.000Z",
               "endTime":"9999-12-31T23:59:59.000Z"
            },
            "availablePeriod":{
               "startTime":"1970-01-01T00:00:00.000Z",
               "endTime":"9999-12-31T23:59:59.000Z"
            },
            "conditionType":"cond_1",
                          "shopShippingFees": [
                            {
                              "shippingMethod": "Standard",
                              "fixedShippingFee": "0.00"
                            }<!--- ,
                            pulling from console for now
                            {
                              "shippingMethod": "Expedited",
                              "fixedShippingFee": "28.22"
                            } --->
                          ]
         }
      ]
   }
</CFOUTPUT>