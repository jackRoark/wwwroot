<!--- ==========================================================================

   Template:    api_bulkPublishOffer.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/19/18 8:58P Sunday

Description:    api that 
                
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

                12/15/18 11:55A Saturday
                from api_bulkPublishOffer.cfm 
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_bulkPublishOffer">
</FORM>

<CFIF IsDefined("FORM.engage") OR IsDefined("URL.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        -- all ebay items with status code 204 and offerID null
        SELECT vc_offer_offerID
        FROM tb_forEbay20_xmasLights
        WHERE 1=1
        --only if offer was successful
        -- --AND PATINDEX ( '%[0-9]%' , vc_offer_offerID ) = 0
        -- --not published yet
        -- AND (vc_publish_statusCode IS NULL OR vc_publish_listingID IS NULL OR vc_publish_listingID = 'parameters' OR vc_publish_listingID = 'WTF?')
        -- --forgot what this was
        -- -- vc_publish_listingID = 'ended'
        -- --testing
        AND vc_offer_offerID = '27942489018'
        ORDER BY vc_offer_offerID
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
                                    <!--- none needed? --->

                                    <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                                    <CFINCLUDE TEMPLATE="json_publishOffer.cfm">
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
        <CFOUTPUT>
            #counter#.)<B>#q_iterator.vc_offer_offerID#</B> q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#<BR>
        </CFOUTPUT>
            
        <CFSET iteratorStart = iteratorStart + 25>
        <CFSET iteratorEnd   = iteratorEnd   + 25>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/bulk_publish_offer";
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


        I wanna deprecarte "whichUpdate"


        <CFIF whichUpdate IS "none">
            <B>_no update_</B>
        <CFELSEIF whichUpdate IS "struct">


            <CFSCRIPT>
                theseResponses = DeserializeJSON(thisResponseBody);
                howMany = newCounterForUpdateLoop - 1;
            </CFSCRIPT>            
            <CFLOOP FROM="1" TO="#howMany#" INDEX="i">             
                <CFQUERY NAME="u_statusCode" DATASOURCE="#application.bhs_inventory1#">
                    UPDATE tb_forEbay20_xmasLights
                    SET vc_publish_statusCode = '#theseResponses.responses[i].statusCode#', 
                        dt_publish_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                        <CFIF StructKeyExists(theseResponses.responses[i],"listingID")>
                            vc_publish_listingID = '#theseResponses.responses[i].listingID#'
                        <CFELSE>
                            vc_publish_listingID = 'WTF?'
                        </CFIF>    
                    WHERE vc_offer_offerID = '#theseResponses.responses[i].offerId#'
                </CFQUERY>
                <CFOUTPUT>
                    #theseResponses.responses[i].statusCode#--#theseResponses.responses[i].offerId#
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

