<!--- ==========================================================================

   Template:    api_bulkUpdatePriceQuantity.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/20/18 5:15A Monday

Description:    api that updates quantity for offer, qty for inventory, price for offer
                
      Notes:    createOrReplaceInventoryItemS (to be replaced with bulkCreateOrReplaceInventoryItem)                                                                                                                 
                    send skus                                                                                                 
                bulkCreateOffer                                                                       
                    send skus                                                
                    offerIds are returned                                                                                         
                bulkPublishOffer                                                 
                    send offerIds                                                                                                                
                listingIds are returned        

                see onenote:coding>ebay2.0.>json%20generation/upload

                from api_bulkCreateOffer.cfm
                and "how to fucking do n at a time query results.cfm"

                11/14/18 2:39P Wednesday
                today I find this to be a looping masterpiece

                *******************
                FOR DEBUGGING
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<STYLE>BODY{font-family:verdana;}</STYLE>
<FORM method="post">
    <INPUT type="submit" name="engage" value="api_bulkUpdatePriceQuantity">
</FORM>

<CFIF IsDefined("FORM.engage") OR IsDefined("URL.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">/*
        SELECT vc_sku
            ,vc_skuAlias
            ,vc_offer_offerID
            ,sm_cqdRetail

            FROM tb_forEbay20
            WHERE 1=1
  AND si_omsPerTHIScase >= 4
  --AND sm_cqdRetail > 115 AND sm_cqdRetail < 285
  AND sm_cqdRetail >= 217.97 AND sm_cqdRetail <= 220.71

AND vc_sku IN (
    SELECT tbe.vc_sku 
    FROM tb_forEbay20 tbe
    INNER JOIN
        (
        SELECT vc_sku, MAX (si_maxrscQty) AS maxRSCqty, si_om
        FROM tb_detail5 
        GROUP BY vc_sku, si_om
    )tb5
    ON  tbe.vc_sku = tb5.vc_sku
    AND tb5.maxRSCqty >  tbe.si_omsPerTHIScase * tb5.si_om  
)

AND PATINDEX ( '%[0-9]%' , vc_publish_listingID ) > 0

AND vc_skuAlias NOT IN (
'B62ZDIKA02',
'B61HKBOD04',
'B63ZOAZD02',
'B63ZOAWD84',
'B6BY42ND96',
'B61HJBM304',
'B6LWBNQA45'
)
--AND sm_cqdRetail <= 139.41
ORDER BY sm_cqdRetail*/



--all active that are currently qty=0 but should be live 
--because vc_categoryIDviaUPC =  'countIs0'
/*SELECT vc_sku
    ,vc_skuAlias
    ,vc_offer_offerID
    --these 3 are just for research
    ,vc_publish_listingID
    ,vc_bulkPQ_statusCode
    ,dt_bulkPQ_spaceTime
    ,sm_cqdRetail
    --SUM(sm_cqdRetail)
    FROM tb_forEbay20 WHERE vc_sku = '41750'
    -- --these are NOT "not-found"
    -- WHERE vc_categoryIDviaUPC =  'countIs0'
    -- --qty=0 in active listings
    -- AND vc_skuAlias  IN (
    --     SELECT [Custom Label] FROM[dbo].[3columns]
    --     WHERE [Quantity Available]  = 0
    -- )
--and only do ones you didn't just do or have never been done
-- AND (dt_bulkPQ_spaceTime < '2018-08-29 05:41:00.000' OR dt_bulkPQ_spaceTime IS NULL)
-- --lowest priced first
-- ORDER BY sm_cqdRetail
*/
--just 4 that are currently qty=1
/*SELECT TOP 10
    vc_sku
    ,vc_skuAlias
    ,vc_offer_offerID

    --these 3 are just for research
    ,vc_publish_listingID
    ,vc_bulkPQ_statusCode
    ,dt_bulkPQ_spaceTime

    ,sm_cqdRetail
FROM 
    tb_forEbay20

WHERE 
    vc_bulkPQ_statusCode = '200_1'
AND vc_skuAlias NOT IN (
'B62ZDIKA02',
'B63ZOAZD02',
'B63ZLAHA33',
'B63ZLAHA33C',
'B6BOJZ4A07',
'B63ZJABV05',
'B63ZLAZW73',
'B63ZJA6E38',
'B63ZJAKD53',
'B62ZDIKA02',
'B61HKBOD04',
'B63ZOAZD02',
'B63ZOAWD84',
'B6BY42ND96',
'B61HJBM304',
'B6LWBNQA45',
                            'B62ZDIKA02',
                            'B63ZOAZD02',
                            'B63ZLAHA33',
                            'B63ZLAHA33C',
                            'B6BOJZ4A07',
                            'B63ZJABV05',
                            'B63ZLAZW73',
                            'B63ZJA6E38',
                            'B63ZJAKD53',
                            'B62ZDIKA02',
                            'B61HKBOD04',
                            'B63ZOAZD02',
                            'B63ZOAWD84',
                            'B6BY42ND96',
                            'B61HJBM304',
                            'B6LWBNQA45',
                            'B6AMGTSG77',
                            'B63ZKAP538',
                            'B6DQNN6S21',
                            'B6DQNN6S07',
                            'B6ONQVLT70',
                            'B63ZJATV56',
'B6DQNN6S21'
)  AND vc_offer_offerID NOT IN(
                            '23389122018',
                            '23389159018',
                            '23389185018',
                            '23389189018'
                        )

ORDER BY sm_cqdRetail DESC*/

SELECT  [vc_GTIN]
  FROM [dbo].[tempDistinctGTIN]
  WHERE LEN(vc_GTIN) = 3
  ORDER BY vc_GTIN

    </CFQUERY>
    it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                                        
    it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                                        
    it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                                        
    it's at 0 !!!!!!!!!!!!!!!!!!!!!!!<HR>

    <CFSET iteratorStart = 1>
    <CFSET iteratorEnd   = 25>
    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ"> <!--- index should be used in place of iteratorStart --->
        <CFIF q_iterator.RecordCount LT iteratorEnd>                                                 <!--- and STEP isn't needed --->
            <CFSET iteratorEnd = q_iterator.RecordCount>
        </CFIF>    
        <CFSET  newCounterForUpdateLoop = 1>   <!--- 
        <CFSAVECONTENT VARIABLE="var_thisJSON"> --->
<blockquote style=font-size:9px>  thisIndexNotNeededQ:<CFOUTPUT>#thisIndexNotNeededQ#<BR></CFOUTPUT>          {
                "requests": [<BR>
                        <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                            <cfset startTime = getTickCount()>
                            <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv queries --->
                            <!--- for price/qty:---------------------------------------------  ---> <!--- 
                            <CFSET thisPrice = 1.23> price is now in tb_forEbay20 --->
                            <CFSET thisAvailableQuantity                   = 0>
                            <CFSET thisShipToLocationAvailability_quantity = 0>
                            <!--- none needed? --->
                            <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json ---><!--- 
                            <CFINCLUDE TEMPLATE="json_bulkUpdatePriceQuantity.cfm"> --->
                            <BR>thisIndexNotNeededQ:<CFOUTPUT>#thisIndexNotNeededQ#</CFOUTPUT>--thisValue = <CFOUTPUT>#vc_GTIN# counter: #counter#.) q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#</CFOUTPUT>
                            <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json --->
                            <!--- no comma after last one --->
                            <CFIF counter NEQ iteratorEnd AND counter NEQ q_iterator.RecordCount>
                                ,
                            </CFIF>
                            <BR>
                            <CFSET counter ++>
                            <CFSET newCounterForUpdateLoop ++>
                        </CFLOOP> 
                ]
            }</blockquote><!--- 
        </CFSAVECONTENT> --->
        <CFOUTPUT>
            <SPAN style="font-size:smaller;font-family:'Trebuchet'">
                counter: #counter#.) q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#
            </SPAN><BR>
        </CFOUTPUT>
            
        <CFSET iteratorStart = iteratorStart + 25><!--- this is what STEP is for, isn't it? --->
        <CFSET iteratorEnd   = iteratorEnd   + 25><!--- 
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/bulk_update_price_quantity";
            thisofferId               = "";
            thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId;
            thisMethodVerb            = "POST";
            thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
            thisAuthorization         = "Bearer " & thisOauthToken;
        </CFSCRIPT>
        <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="15">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <CFINCLUDE TEMPLATE="confirmAuthorization.inc">
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->
        <BR>coming back from cfhttp



                    <CFIF whichUpdate IS "none">
                        <B>_no update_</B>
                    <CFELSEIF whichUpdate IS "struct">


                        <CFSCRIPT>
                            theseResponses = DeserializeJSON(thisResponseBody);
                            howMany = newCounterForUpdateLoop - 1;
                        </CFSCRIPT>
                        <CFLOOP FROM="1" TO="#howMany#" INDEX="i">             
                            <CFQUERY NAME="u_bulkPQ" DATASOURCE="#application.bhs_inventory1#">
                                UPDATE tb_forEbay20
                                SET vc_bulkPQ_statusCode = '#theseResponses.responses[i].statusCode#' + '_' + '#thisAvailableQuantity#', --just so I know if it's at 1 or 0
                                    dt_bulkPQ_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                                WHERE vc_skuAlias = '#theseResponses.responses[i].sku#'
                            </CFQUERY>
                            <CFOUTPUT>
                                UPDATE: #theseResponses.responses[i].statusCode#--#theseResponses.responses[i].sku#<BR>
                            </CFOUTPUT>            
                        </CFLOOP>


                    <CFELSEIF whichUpdate IS "statusCodeOnly"><!--- 
                        n/a because request is a 25-sku JSON and so is the response, so you don't have a 
                        single sku to update the status code on --->
                    <CFELSE>
                        
                    </CFIF>

--->

        <CFOUTPUT>
            q_iterator recordCount: #q_iterator.RecordCount# #(getTickCount()-startTime)#ms!<BR>
        </CFOUTPUT>
        <CFFLUSH> 
        <HR style="background-color: purple; height: 5px;">
            
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

