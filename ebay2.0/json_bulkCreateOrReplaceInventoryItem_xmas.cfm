<!--- ==========================================================================

   Template:    json_createOrReplaceInventoryItem.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    7/28/18 5:30A Saturday 

Description:    generate json to be used in api_createOrReplaceInventoryItem.cfm
                
      Notes:    query db, get certain items to build description, then use that
                description, along with the other items from db, to build json
                and write to a file

                this will be an include

                DEPRECATED ************************ see:
                json_bulkCreateOrReplaceInventoryItem.cfm
                api_bulkCreateOrReplaceInventoryItem.cfm
                    
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE> --->
<CFINCLUDE TEMPLATE="/notPublic.inc">



    <CFOUTPUT>
        {
            "sku": "#q_singleDescItems.vc_skuAlias#",

            "locale": "en_US",

            "condition": "NEW",
            
            "packageWeightAndSize": {
                "dimensions": {
                    "length": 12,
                    "width" : 8,
                    "height": 3,
                    "unit": "INCH"
                    },
                "packageType": "MAILING_BOX",
                "weight": {
                    "unit": "POUND",
                    "value": "3"
                }
            },        





            "product": {
                "title": #SerializeJSON(q_singleDescItems.vc_title_fixedUnder80)#,

                "aspects": {
                    "jejCo SKU": [
                        "#q_singleDescItems.vc_skuAlias#" 
                    ],
                    "a.k.a. SKU": [
                        "#vc_mfg#"
                    ],
                    #SerializeJSON("Vendor/Manufacturer")#: [
                        #SerializeJSON(q_singleDescItems.vc_Manufacturer)#
                    ],
                    "GTIN": [
                        "#q_singleDescItems.vc_GTIN14#"
                    ]
                },

                "description": #final_description#,

                "imageUrls": [
                    <CFLOOP QUERY="q_imageListListing">
                        "https://storage.googleapis.com/assets.zuhof.com/#vc_name#"
                        <CFIF CurrentRow NEQ RecordCount>
                            ,
                        </CFIF>    
                    </CFLOOP>
                ],

                "mpn":   #SerializeJSON(q_singleDescItems.vc_mfg)#,

                "brand": #SerializeJSON(q_singleDescItems.vc_Brand)#,

                <!--- for aspects singles------------------------------------------ --->
                <CFIF Len(q_singleDescItems.vc_UPC12) EQ 12>
                    "upc": [
                        "#q_singleDescItems.vc_UPC12#"
                    ],
                </CFIF>   
                "ean": [
                    "#q_singleDescItems.vc_EAN13#"
                ]
            },



            "availability": {
                "shipToLocationAvailability": {
                    "quantity": 12
                }
            }
        }
    </CFOUTPUT>