
            <CFQUERY NAME="u_statusCode" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_forEbay20
                SET vc_publish_statusCode = NULL, 
                    dt_publish_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                    vc_publish_listingID    = 'ended'
                WHERE vc_skuAlias IN (
'B6RCHLXR60',
'B6EQYDPY57',
'B6DQNN6S21',
'B6EQYDOX66',
'B6LWBNQA45',
'B6QXSQMA84',
'B6QXSQ1G00',
'B6BJVVAC23',
'B6RCILQK38',
'B6RCHLJY03',
'B6RCHLW170',
'B6RCHLK365',
'B6EQYD6X28',
'B6EQYD1W24',
'B6ONOVQS35',
'B6ONQVMT55',
'B6ONQVMT48',
'B6DQNN6S14',
'B6EQYDUX60',
'B6EQYDPY02',
'B6DQNNXT73',
'B6EQYD1W31',
'B6LWBN1U44',
'B6TGEAF369',
'B6TGIAH120',
'B6TGEAE384',
'GAHMJLIQ42',
'GARCZ2OA02',
'B6RCHLBK08',
'B6RCHLH215',
'B6EQYD1W62',
'B6ONIVUR78',
'B6ONJVJK64',
'B6DQNN3S48',
'B6RCILVN12',
'B6ONQVLT70',
'B6ONQVLT56',
'B6DQNN6S07',
'B6MWJAJR15',
'B6VWJ5JQ04',
'GA5J6FEM00',
'B6RCHLER10',
'B63FK5VC09',
'B6RCHL2O84',
'B6ONIVVN82',
'B6DQNNVT37',
'B6EQZDDN80',
'B6DQNNVT68',
'B6EQYD2X39',
'B63ZLAJG68',
'B6XWIV3J45',
'B6XWIV3J45'
                  )

            </CFQUERY>






<CFEXIT>




















<CFSET thisResponseBody = '{
  "responses": [
    {
      "statusCode": 200,
      "offerId": "23388756018",
      "listingId": "132750635917",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23388756018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23388757018",
      "listingId": "132750638665",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23388757018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23388785018",
      "listingId": "202408794271",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23388785018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389039018",
      "listingId": "132750635924",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389039018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389040018",
      "listingId": "202408794270",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389040018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389043018",
      "listingId": "202408794265",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389043018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389044018",
      "listingId": "202408794268",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389044018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389045018",
      "listingId": "202408794266",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389045018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389046018",
      "listingId": "132750635914",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389046018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389047018",
      "listingId": "202408794263",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389047018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389048018",
      "listingId": "202408794269",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389048018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389051018",
      "listingId": "132750635918",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389051018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389052018",
      "listingId": "202408794262",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389052018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389053018",
      "listingId": "202408794264",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389053018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389054018",
      "listingId": "132750635926",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389054018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389055018",
      "listingId": "202408796740",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389055018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389056018",
      "listingId": "202408794261",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389056018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389057018",
      "listingId": "132750635913",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389057018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389058018",
      "listingId": "132750635927",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389058018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389059018",
      "listingId": "202408794272",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389059018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389060018",
      "listingId": "132750635915",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389060018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389061018",
      "listingId": "132750635919",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389061018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389062018",
      "listingId": "132750635923",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389062018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389063018",
      "listingId": "202408794267",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389063018"
            }
          ]
        }
      ],
      "errors": []
    },
    {
      "statusCode": 200,
      "offerId": "23389064018",
      "listingId": "132750635925",
      "warnings": [
        {
          "errorId": 25402,
          "domain": "API_INVENTORY",
          "subdomain": "Selling",
          "category": "REQUEST",
          "message": "System warning. Offer(s) are already published, please enter a new unpublished offer.",
          "parameters": [
            {
              "name": "offerId",
              "value": "23389064018"
            }
          ]
        }
      ],
      "errors": []
    }
  ]
}'>

<CFSET  status400 = '{"responses":[{"statusCode":400,"sku":"B6GHRVJA22","marketplaceId":"EBAY_US","format":"FIXED_PRICE","warnings":[],"errors":[{"errorId":25002,"domain":"API_INVENTORY","subdomain":"Selling","category":"REQUEST","message":"A user error has occurred. Offer entity already exists.","parameters":[{"name":"offerId","value":"23388756018"}]}]},{"statusCode":400,"sku":"B6OFDAJA53","marketplaceId":"EBAY_US","format":"FIXED_PRICE","warnings":[],"errors":[{"errorId":25002,"domain":"API_INVENTORY","subdomain":"Selling","category":"REQUEST","message":"A user error has occurred. Offer entity already exists.","parameters":[{"name":"offerId","value":"23388757018"}]}]},{"statusCode":400,"sku":"B6LO2KDZ23","marketplaceId":"EBAY_US","format":"FIXED_PRICE","warnings":[],"errors":[{"errorId":25002,"domain":"API_INVENTORY","subdomain":"Selling","category":"REQUEST","message":"A user error has occurred. Offer entity already exists.","parameters":[{"name":"offerId","value":"23388785018"}]}]}]}
'>   

<CFSET  status207 =   ' {"responses":[{"statusCode":200,"sku":"B6DZR5WM30","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389929018","warnings":[],"errors":[]},{"statusCode":400,"sku":"B6DZR5VM48","marketplaceId":"EBAY_US","format":"FIXED_PRICE","warnings":[],"errors":[{"errorId":25002,"domain":"API_INVENTORY","subdomain":"Selling","category":"REQUEST","message":"A user error has occurred. Offer entity already exists.","parameters":[{"name":"offerId","value":"23389819018"}]}]},{"statusCode":400,"sku":"B6DZR5VM55","marketplaceId":"EBAY_US","format":"FIXED_PRICE","warnings":[],"errors":[{"errorId":25002,"domain":"API_INVENTORY","subdomain":"Selling","category":"REQUEST","message":"A user error has occurred. Offer entity already exists.","parameters":[{"name":"offerId","value":"23389820018"}]}]},{"statusCode":200,"sku":"B6DZR5VM62","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389928018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6XZRW1B85","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389933018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6XZRW1B78","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389916018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6XZRW1B23","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389930018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6XZRWYB63","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389931018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK4V13","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389922018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK4V20","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389921018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK4V37","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389914018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK4V44","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389936018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK4V06","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389920018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B66IDXTG59","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389924018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B66IDXHG16","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389932018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B66IDXHG23","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389926018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B66IDXSG50","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389925018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK2V22","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389935018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK2V08","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389934018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6RZUK2V15","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389919018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6CANOPW62","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389918018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6WZ2Q6S86","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389915018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6WZ2Q6S79","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389927018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6WZ2Q6S62","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389917018","warnings":[],"errors":[]},{"statusCode":200,"sku":"B6WZ2QAT30","marketplaceId":"EBAY_US","format":"FIXED_PRICE","offerId":"23389923018","warnings":[],"errors":[]}]}'>


<CFSET  status400d = DeserializeJSON(status400)>
<CFSET  status207d = DeserializeJSON(status207)>
<CFSET  status200d = DeserializeJSON(thisResponseBody)>

<CFDUMP VAR="#status400d#" EXPAND="no">
<CFDUMP VAR="#status207d#" EXPAND="no">

<CFDUMP VAR="#status400d.responses[1].errors[1].parameters[1].value#" EXPAND="yes">$
<CFDUMP VAR="#status400d.responses[2].errors[1].parameters[1].value#" EXPAND="yes">$
<CFDUMP VAR="#status400d.responses[3].errors[1].parameters[1].value#" EXPAND="yes">$




<CFIF StructKeyExists(status400d.responses[1].errors[1],"parameters")>
  yes parameter
  <CFELSE>
      no parameter
  </cfif>
<CFIF StructKeyExists(status200d.responses[1].errors[1].parameters[1],"value")>
  yes parameter value
  <CFELSE>
      no parameter value
  </cfif>

<CFIF StructKeyExists(status200d.responses[1],"statusCode")>
  yes statusCode
  <CFELSE>
      no statusCode
  </cfif>


<CFEXIT>













<CFSET thisResponseBody = '{
  "responses": [
    {
      "statusCode": 200,
      "sku": "B6GHRVJA22",
      "marketplaceId": "EBAY_US",
      "format": "FIXED_PRICE",
      "offerId": "23388756018",
      "warnings": [],
      "errors": []
    },
    {
      "statusCode": 200,
      "sku": "B6OFDAJA53",
      "marketplaceId": "EBAY_US",
      "format": "FIXED_PRICE",
      "offerId": "23388757018",
      "warnings": [],
      "errors": []
    }
  ]
}'>

  
<CFSET  counter =   3>
        <CFSCRIPT>
            theseResponses = DeserializeJSON(thisResponseBody);
            howMany = counter - 1;
        </CFSCRIPT>
        <CFLOOP FROM="1" TO="#howMany#" INDEX="i">             
            <CFQUERY NAME="u_statusCode" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_forEbay20
                SET vc_offer_statusCode = '#theseResponses.responses[i].statusCode#', 
                    dt_offer_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                    <CFIF theseResponses.responses[i].statusCode EQ "200">   
                        , 
                        vc_offer_offerID    = '#theseResponses.responses[i].offerId#'                
                    </CFIF>    
                WHERE vc_skuAlias = '#theseResponses.responses[i].sku#'
            </CFQUERY>
        </CFLOOP>

<CFEXIT>



        <CFSCRIPT>
            theseResponses = DeserializeJSON(thisResponseBody);
            writeDump(theseResponses);
            writeDump(theseResponses.responses[1].sku);
            writeDump(theseResponses.responses[2].sku);
            writeDump(StructCount(theseResponses));
            writeDump(isArray(theseResponses));
            writeDump(isStruct(theseResponses));
            
        </CFSCRIPT>

<CFLOOP FROM="1" TO="#counter#" INDEX="i"><CFSCRIPT>
            writeDump(theseResponses.responses[i].statusCode);
            writeDump(theseResponses.responses[i].sku);
            writeDump(theseResponses.responses[i].offerId);
  </CFSCRIPT>
</CFLOOP>


<cfloop collection="#theseResponses#" item="key" >
        <cfoutput>#Key.sku#</cfoutput>
         
</cfloop>

<cfset ArrayOfStructs = deserializeJson(thisResponseBody)><!--- 
<cfloop array="#ArrayOfStructs#" index="i"> ---><!--- 
<cfquery name="doodoodoo" datasource="CRM"> --->
 <!---    INSERT INTO TimeAppTest
     (
         EmployeeID,
         lat,
         long,
         TimoStampo
         )
     VALUES
     ( --->
   <CFOUTPUT>     '#i.statusCode#',
           '#i.B6GHRVJA22#',
           '#i.23388756018#',
           '#i.time#</CFOUTPUT>'

        )<BR>

        <!--- 
</cfquery> ---><!--- 
</cfloop> --->
  <CFDUMP VAR="#ArrayOfStructs#" EXPAND="yes"><CFEXIT>    