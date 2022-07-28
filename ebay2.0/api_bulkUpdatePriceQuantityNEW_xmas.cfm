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
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        SELECT vc_sku
            ,vc_skuAlias
            ,vc_offer_offerID
            ,sm_cqdRetail
            ,sm_minRetail

            FROM tb_forEbay20_xmasLights

    </CFQUERY>
    it's at 6 !!!!!!!!!!!!!!!!!!!!!!!                                        
    it's at 6 !!!!!!!!!!!!!!!!!!!!!!!                                        
    it's at 6 !!!!!!!!!!!!!!!!!!!!!!!                                        
    it's at 6 !!!!!!!!!!!!!!!!!!!!!!!<HR>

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
                            <CFSET thisAvailableQuantity                   = 6>
                            <CFSET thisShipToLocationAvailability_quantity = 6>
                            <!--- none needed? --->
                            <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json ---><!--- 
                            <CFINCLUDE TEMPLATE="json_bulkUpdatePriceQuantity.cfm"> --->
                            <BR>thisIndexNotNeededQ:<CFOUTPUT>#thisIndexNotNeededQ#</CFOUTPUT>--thisValue = <CFOUTPUT> counter: #counter#.) q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#</CFOUTPUT>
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

