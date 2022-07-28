<!--- ==========================================================================

   Template:    api_bulkCreateOffer.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/19/18 11:38A Sunday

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
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_bulkCreateOffer">
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        -- all ebay items with status code 204 and offerID null
        SELECT vc_sku ----------------------------------------------, vc_skuAlias 
        FROM tb_forEbay20 tbe
        --only if not done yet
        WHERE (vc_offer_statusCode IS NULL OR vc_offer_offerID IS NULL OR vc_offer_offerID = 'parameters')
        --only if create/Update was successful
        AND Left(vc_statusCode,3) = '204'
        ORDER BY vc_sku
    </CFQUERY>
    <CFSET iteratorStart = 1>
    <CFSET iteratorEnd   = 25>

    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">
        <CFSET  newCounterForUpdateLoop = 1>   
        <CFSAVECONTENT VARIABLE="var_thisJSON">
            {
                "requests": [
                                    <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                                        <cfset startTime = getTickCount()>
                                        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv queries --->
                                        <!--- for price/qty:---------------------------------------------  ---> <!--- 
                                        <CFSET thisPrice = 1.23> price is now in tb_forEbay20 --->
it's at 0 !!!!!!!!!!!!!!!!!!!!!!!                               
it's at 0 !!!!!!!!!!!!!!!!!!!!!!!       
                                        <CFSET thisAvailableQuantity = 0>
                                        <!--- for desc include:-------------------------------------------  ---> 
                                        <CFQUERY NAME="q_singleDescItems" DATASOURCE="#application.bhs_inventory1#">
                                            SELECT vc_sku, vc_skuAlias, vc_title_fixedOver80, omtext1, omtext2, 
                                                    vc_categoryID, sm_cqdRetail
                                            FROM tb_forEbay20
                                            WHERE vc_sku = '#vc_sku#'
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
                                        <CFQUERY NAME="q_bullets" DATASOURCE="#application.bhs_inventory1#">
                                            SELECT vc_bulletText
                                            FROM tb_longDesc2_amz
                                            WHERE vc_sku = '#vc_sku#'
                                            ORDER BY ti_sequenceNumber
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
                                            final_description = SerializeJSON(var_thisDescription);
                                        </CFSCRIPT><!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ desc --->
                                        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                                        <CFINCLUDE TEMPLATE="json_bulkCreateOffer.cfm">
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
                           <!---          
                                   after 3 loops:<BR> --->
        <CFOUTPUT>
            #counter#.) q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#<BR>
        </CFOUTPUT>
            
        <CFSET iteratorStart = iteratorStart + 25>
        <CFSET iteratorEnd   = iteratorEnd   + 25>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/bulk_create_offer";
            thisofferId               = "";
            thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId;
            thisMethodVerb            = "POST";
            thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
            thisAuthorization         = "Bearer " & thisOauthToken;
        </CFSCRIPT>
        <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <CFINCLUDE TEMPLATE="confirmAuthorization.inc">
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->

        have to
        <CFSCRIPT>
            theseResponses = DeserializeJSON(thisResponseBody);
            howMany = newCounterForUpdateLoop - 1;
        </CFSCRIPT>
        <CFLOOP FROM="1" TO="#howMany#" INDEX="i">             
            <CFQUERY NAME="u_statusCode" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_forEbay20
                SET vc_offer_statusCode = '#theseResponses.responses[i].statusCode#', 
                    dt_offer_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                    <CFIF StructKeyExists(theseResponses.responses[i],"offerId")>
                        vc_offer_offerID = '#theseResponses.responses[i].offerId#'
                    <CFELSEIF StructKeyExists(theseResponses.responses[i],"errors")>
                        <CFIF StructKeyExists(theseResponses.responses[i].errors[1], "parameters")>
                            <CFIF StructKeyExists(theseResponses.responses[i].errors[1].parameters[1],"value")>
                                vc_offer_offerID = '#theseResponses.responses[i].errors[1].parameters[1].value#'
                            <CFELSE>
                                vc_offer_offerID = 'value'
                            </CFIF>    
                        <CFELSE>
                            vc_offer_offerID = 'parameters'
                        </CFIF>                         
                    <CFELSE>
                        vc_offer_offerID = 'WTF?'
                    </CFIF>    
                WHERE vc_skuAlias = '#theseResponses.responses[i].sku#'
            </CFQUERY>
            <CFOUTPUT>
                #theseResponses.responses[i].statusCode#--#theseResponses.responses[i].sku#
            </CFOUTPUT>
        </CFLOOP>
        <CFOUTPUT>
            q_iterator recordCount: #q_iterator.RecordCount# #(getTickCount()-startTime)#ms!<BR>
        </CFOUTPUT>
        <CFFLUSH>
            
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

