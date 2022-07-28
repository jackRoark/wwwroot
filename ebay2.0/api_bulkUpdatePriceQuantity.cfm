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
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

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
SELECT TOP 10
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
    vc_skuAlias IN (
        'B6RCHLJY03',
        'B6RCHLOY98',
        'B6RCHLIY97',
        'B6RCHLNY37',
        'B6RCHL5X76',
        'B6RCHLPY73',
        'B6RCHLHY98'
    )
ORDER BY vc_skuAlias 

    </CFQUERY>
    <CFSET iteratorStart = 1>
    <CFSET iteratorEnd   = 25>

it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                                        
it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                                        
it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                                        
it's at 0 !!!!!!!!!!!!!!!!!!!!!!!
    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">
        <CFIF q_iterator.RecordCount LT iteratorEnd>
            <CFSET iteratorEnd = q_iterator.RecordCount>
        </CFIF>    
        <CFSET  newCounterForUpdateLoop = 1>   
        <CFSAVECONTENT VARIABLE="var_thisJSON">
            {
                "requests": [
                        <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                            <cfset startTime = getTickCount()>
                            <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv queries --->
                            <!--- for price/qty:---------------------------------------------  ---> <!--- 
                            <CFSET thisPrice = 1.23> price is now in tb_forEbay20 --->
                            <CFSET thisAvailableQuantity                   = 0>
                            <CFSET thisShipToLocationAvailability_quantity = 0>
                            <!--- none needed? --->
                            <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                            <CFINCLUDE TEMPLATE="json_bulkUpdatePriceQuantity.cfm">
                            <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json --->
                            <!--- no comma after last one --->
                            <CFIF counter NEQ iteratorEnd AND counter NEQ q_iterator.RecordCount>
                                ,
                            </CFIF>
                            <CFSET counter ++>
                            <CFSET newCounterForUpdateLoop ++>
                        </CFLOOP> 
                ]
            }
        </CFSAVECONTENT>
        <HR style="background-color: blue; height: 10px;">
        <CFOUTPUT>#var_thisJSON#</CFOUTPUT>
        <HR style="background-color: blue; height: 10px;">
        <CFOUTPUT>
            <SPAN style="font-size:smaller;font-family:'Trebuchet'">
                subtract 1 from: #counter#.) q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#
            </SPAN><BR>
        </CFOUTPUT>
            
        <CFSET iteratorStart = iteratorStart + 25>
        <CFSET iteratorEnd   = iteratorEnd   + 25>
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
                        // cgotta double it because it's different than documentation--see dump of theseResponses
                        // it's returning a SECOND struct without the offerID
                        howMany = (newCounterForUpdateLoop - 1) * 2;
                        // gotta learn how to properly loop through ANY json
                        // see https://stackoverflow.com/questions/15840003/using-json-data-with-coldfusion
                    </CFSCRIPT>
                    <HR><CFDUMP VAR="#thisResponseBody#" EXPAND="yes"><HR>
                    <CFDUMP VAR="#theseResponses#" EXPAND="yes">
                    <CFLOOP FROM="1" TO="#howMany#" INDEX="i">             
                        <CFQUERY NAME="u_bulkPQ" DATASOURCE="#application.bhs_inventory1#">
                            UPDATE tb_forEbay20
                            SET vc_bulkPQ_statusCode = '#theseResponses.responses[i].statusCode#' + '_' + '#thisAvailableQuantity#', --just so I know if it's at 1 or 0
                                dt_bulkPQ_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                            WHERE vc_skuAlias = '#theseResponses.responses[i].sku#'
                        </CFQUERY>
                        <CFOUTPUT>
                            UPDATE: "theseResponses.responses[i].statusCode": #theseResponses.responses[i].statusCode#; "theseResponses.responses[i].sku": #theseResponses.responses[i].sku#<BR>
                        </CFOUTPUT>            
                    </CFLOOP>


                <CFELSEIF whichUpdate IS "statusCodeOnly"><!--- 
                    n/a because request is a 25-sku JSON and so is the response, so you don't have a 
                    single sku to update the status code on --->
                <CFELSE>
                    
                </CFIF>



        <CFOUTPUT>
            q_iterator recordCount: #q_iterator.RecordCount# #(getTickCount()-startTime)#ms!<BR>
        </CFOUTPUT>
        <CFFLUSH>
        <HR style="background-color: purple; height: 10px;">
            
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

