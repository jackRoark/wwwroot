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

                DEPRECATED **********333******222******** see:
                json_bulkCreateOrReplaceInventoryItem.cfm
                api_bulkCreateOrReplaceInventoryItem.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


<CFSAVECONTENT VARIABLE="var_thisJSON">
    <CFOUTPUT query="q_allEbayItems">
        {
            "condition": "NEW",
            "packageWeightAndSize": {
                "dimensions": {
                    "length": #NumberFormat(struct_dims_sorted[1], "__.0")#,
                    "width" : #NumberFormat(struct_dims_sorted[2], "__.0")#,
                    "height": #NumberFormat(struct_dims_sorted[3], "__.0")#,
                    "unit": "INCH"
                },
                "packageType": "MAILING_BOX",
                "weight": {
                    "unit": "POUND",
                    "value": "#NumberFormat(thisWeight, "__.0")#"
                }
            },


            "product": {
                "aspects": {
                    <CFLOOP QUERY="q_aspects">
                        #SerializeJSON(q_aspects.thisAspectName)#:[
                            #SerializeJSON(q_aspects.thisAspectValue)#
                        ],
                    </CFLOOP>
                    "case-quantity-discount SKU": [
                        "#q_singleDescItems.vc_skuAlias#"
                    ],
                    "a.k.a. SKU": [
                        "#q_singleDescItems.vc_sku#"
                    ],
                    "a.k.a. description": [
                        #SerializeJSON(q_singleDescItems.vc_shortDesc)#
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
                    <CFLOOP QUERY="q_imageList">
                        "https://storage.googleapis.com/assets.zuhof.com/#vc_name#"
                        <CFIF CurrentRow NEQ RecordCount>
                            ,
                        </CFIF>
                    </CFLOOP>
                ],
                "title": #SerializeJSON(q_singleDescItems.vc_title_fixedUnder80)#,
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
                    "quantity": 1
                }
            }
        }
    </CFOUTPUT>
</CFSAVECONTENT><!---
<CFDUMP VAR="#var_thisJSON#" EXPAND="yes"><CFEXIT> --->