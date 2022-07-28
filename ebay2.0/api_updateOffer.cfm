<!--- ==========================================================================

   Template:    api_updateOffer.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    12/15/18 6:13P Saturday

Description:    api that creates offers from an inventory items that were previosly
                created
                
      Notes:    createOrReplaceInventoryItemS (to be replaced with bulkCreateOrReplaceInventoryItem)                                                                                                                 
                    send skus                                                                                                 
                bulkCreateOffer                                                                       
                    send skus                                                
                    offerIds are returned                                                                                         
                bulkPublishOffer                                                 
                    send offerIds                                                                                                                
                listingIds are returned        

                see onenote:coding>ebay2.0.>json%20generation/upload

                from api_createOffer.cfm
                and "how to fucking do n at a time query results.cfm"

                12/15/18 6:14P Saturday
                from, api_bulkCreateOffer_xmas.cfm
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_bulkCreateOffer">
</FORM>

<CFIF IsDefined("FORM.engage") OR IsDefined("URL.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        -- all ebay items with status code 204 and offerID null
        SELECT vc_skuAlias, vc_mfg
        FROM tb_forEbay20_xmasLights tbe
        WHERE 1=1
            -- --is in inventory (create/Update was successful):
            -- AND vc_statusCode LIKE '20%'
            -- --hasn't been done yet
            -- AND (vc_offer_statusCode IS NULL OR vc_offer_offerID IS NULL <!--- OR vc_offer_offerID = 'parameters' --->)
            -- --testing
            -- AND vc_skuAlias = 'B61GY4FX73'    
        ORDER BY vc_skuAlias
    </CFQUERY><!--- 
    <CFDUMP VAR="#q_iterator#" EXPAND="yes"><CFEXIT> --->
    <CFSET iteratorStart = 1>
    <CFSET iteratorEnd   = 48>
<!--- 
    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ"> --->
    <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
        <CFSET  newCounterForUpdateLoop = 1>  
        <CFSAVECONTENT VARIABLE="var_thisJSON">  <!---
            {
                "requests": [
                <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#"> --->
                    <cfset startTime = getTickCount()>
                    <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv queries --->
                    <!--- for price/qty:---------------------------------------------  ---> <!--- 
                    <CFSET thisPrice = 1.23> price is now in tb_forEbay20_xmasLights ---><!--- 
it's at 10 !!!!!!!!!!!!!!!!!!!!!!!                               
it's at 10 !!!!!!!!!!!!!!!!!!!!!!!                               
it's at 10 !!!!!!!!!!!!!!!!!!!!!!!                               
it's at 10 !!!!!!!!!!!!!!!!!!!!!!!                               
--->                                   
                    <CFSET thisAvailableQuantity = 10>
                    <!--- for desc include:-------------------------------------------  ---> 
                    <CFQUERY NAME="q_singleDescItems" DATASOURCE="#application.bhs_inventory1#">
                        SELECT vc_skuAlias, vc_title_fixedOver80, vc_categoryID, sm_cqdRetail, 
                               vc_GTIN14,   vc_title_fixedUnder80, vc_mfg, vc_Brand, vc_UPC12,
                               vc_EAN13, vc_Manufacturer, vc_offer_offerID, sm_minRetail
                        FROM tb_forEbay20_xmasLights
                        WHERE vc_skuAlias = '#vc_skuAlias#'
                    </CFQUERY>
                        <!--- for description.inc, main --->
                        <CFQUERY NAME="q_imageFirst" DATASOURCE="#application.bhs_inventory1#">
                            SELECT TOP 1 vc_name 
                            FROM tb_liveImages 
                            WHERE vc_sku = '#vc_mfg#' 
                            ORDER BY vc_name
                        </CFQUERY>
                        <!--- for description.inc, remain --->
                        <CFQUERY NAME="q_imageList" DATASOURCE="#application.bhs_inventory1#">
                            SELECT vc_name 
                            FROM tb_liveImages 
                            WHERE vc_sku = '#vc_mfg#' 
                            ORDER BY vc_name DESC
                        </CFQUERY>
                        <!--- for listing itself --->
                        <CFQUERY NAME="q_imageListListing" DATASOURCE="#application.bhs_inventory1#">
                            SELECT vc_name 
                            FROM tb_liveImages 
                            WHERE vc_sku = '#vc_mfg#' 
                            ORDER BY vc_name ASC
                        </CFQUERY>
                    <CFQUERY NAME="q_longDesc" DATASOURCE="#application.bhs_inventory1#">
                        SELECT *
                        FROM tb_longDesc_jejco
                        INNER JOIN tb_xmasLights
                        ON tb_longDesc_jejco.ti_descNumber = tb_xmasLights.[desc]
                        WHERE tb_xmasLights.base_SKU = '#vc_skuAlias#'
                        ORDER BY ti_sequenceNumber
                    </CFQUERY>
                    <CFQUERY NAME="q_tb_xmasLights_features" DATASOURCE="#application.bhs_inventory1#">
                        SELECT *
                        FROM tb_xmasLights
                        WHERE base_SKU = '#vc_skuAlias#'
                    </CFQUERY><!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ queries --->
                    <!--- work the description vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv desc --->
                    <CFSAVECONTENT VARIABLE="var_thisDescription">
                        <CFINCLUDE TEMPLATE="description.inc">
                    </CFSAVECONTENT>
                    <CFSCRIPT>
                        //minify description -----------------------------
                        //first remove comments
                        var_thisDescription = REReplace(var_thisDescription, "/\*([^*]|[\r\n]|(\*+([^*/]|[\r\n])))*\*+/", "","all");
                        //then remove 2 or more spaces mit/ohne line breaks
                        var_thisDescription = REReplace(var_thisDescription, "\s{2,}", "","all");
                        //then remove remaining line breaks
                        var_thisDescription = REReplace(var_thisDescription, "\n", "","all");
                        final_description = SerializeJSON(var_thisDescription   );
                    </CFSCRIPT><!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ desc --->
                    <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                    <CFINCLUDE TEMPLATE="json_bulkCreateOffer_xmas.cfm">
                    <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json ---><!--- 
                    <!--- no comma after last one --->
                    <CFIF counter NEQ iteratorEnd AND counter NEQ q_iterator.RecordCount>
                        ,
                    </CFIF>
                    <CFSET counter ++>
                    <CFSET newCounterForUpdateLoop ++>
                </CFLOOP> 
                ]
            } --->
        </CFSAVECONTENT><!--- 
        <CFOUTPUT>#var_thisDescription#</CFOUTPUT>
        <CFDUMP VAR="#var_thisDescription#" EXPAND="yes"><CFEXIT> --->
        <CFOUTPUT>
            #counter#.) q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#<BR>
        </CFOUTPUT>
            
        <CFSET iteratorStart = iteratorStart + 25>
        <CFSET iteratorEnd   = iteratorEnd   + 25>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";
            thisofferId               = "#q_singleDescItems.vc_offer_offerID#";
            thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId;
            thisMethodVerb            = "PUT";
            thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
            thisAuthorization         = "Bearer " & thisOauthToken;
        </CFSCRIPT>
        <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="10">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <CFINCLUDE TEMPLATE="confirmAuthorization.inc">
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->

        have to<BR>
<!---         <CFSCRIPT>
            theseResponses = DeserializeJSON(thisResponseBody);
            howMany = newCounterForUpdateLoop - 1;
        </CFSCRIPT>
        <CFLOOP FROM="1" TO="#howMany#" INDEX="i">   
            <!--- see scratch3ebay.cfm           --->
            <CFQUERY NAME="u_statusCode" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_forEbay20_xmasLights
                SET vc_offer_statusCode = '#theseResponses.responses[i].statusCode#', 
                    dt_offer_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                    
                
                            <CFIF StructKeyExists(theseResponses.responses[i],"offerId")>
                                vc_offer_offerID = '#theseResponses.responses[i].offerId#'
                            <CFELSEIF StructKeyExists(theseResponses.responses[i],"errors")>
                                            <CFIF StructKeyExists(theseResponses.responses[i].errors[1], "parameters")>
                                                <CFIF StructKeyExists(theseResponses.responses[i].errors[1].parameters[1],"value")>
                                                    vc_offer_offerID = '#theseResponses.responses[i].errors[1].parameters[1].value#'
                                                <CFELSE>
                                                    vc_offer_offerID = 'NOT "value"'
                                                </CFIF>    
                                            <CFELSE>
                                                vc_offer_offerID = 'NOT "parameters"'
                                            </CFIF>                         
                            <CFELSE>
                                vc_offer_offerID = 'WTF?'
                            </CFIF>


                WHERE vc_skuAlias = '#theseResponses.responses[i].sku#'
            </CFQUERY>
            <CFOUTPUT>
                updated this: q_iterator recordCount: #q_iterator.RecordCount#.) #theseResponses.responses[i].statusCode#--#theseResponses.responses[i].sku#<BR>
            </CFOUTPUT>
        </CFLOOP> --->
        getTickCount()-startTime:::
        <CFOUTPUT>
            #(getTickCount()-startTime)#ms!<BR>
        </CFOUTPUT>
        <CFFLUSH>
            
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>