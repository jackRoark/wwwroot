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
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 vc_sku
            ,vc_skuAlias
            ,vc_offer_offerID
            ,sm_cqdRetail
            ,sm_minRetail

            FROM tb_forEbay20_xmasLights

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
                            <CFINCLUDE TEMPLATE="json_bulkUpdatePriceQuantity_xmas.cfm">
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

