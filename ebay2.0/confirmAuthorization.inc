<!--- ==========================================================================

   Template:    confirmAuthorization.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    3/21/18 6:08A Wednesday

Description:    placed under each CFHTTP tag, this include will refresh the auth 
                token and rewrite the text file IF an error or warning is returned
                in the chttp's file content's json; then it will reload
                
      Notes:    from confirmAuthorization_OLD.inc
                reworked to use CFHTTP.statuscode instead of 
                CFHTTP.ResponseHeader.Status_Code, since the latter doesn't 
                exist when 408 Request Time-out
                
                **********************
                have to update to include the XML version
                **********************
=========================================================================== --->
<CFIF IsDefined("CFHTTP.Statuscode")>
    <CFSET this_statusCode = Left(CFHTTP.Statuscode,3)>
    <CFSET this_statusCode_long = CFHTTP.Statuscode>

    <CFIF this_statusCode EQ "401">
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes" label="[dump of CFHTTP] #CFHTTP.Statuscode# (dump1)">
        <CFSET var_jsonReceived = CFHTTP.FileContent>
        <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>
        <CFSET templateNeedingNewAuthToken = "http://casequantitydiscount.com" & CGI.SCRIPT_NAME & "?engage=engage&" & CGI.QUERY_STRING & "&random=" & CLIENT.hitcount>
        <CFSET refreshURL = "3_refreshAuthToken.cfm?templateNeedingNewAuthToken=" & templateNeedingNewAuthToken & "&errorWas=" & EncodeForURL(var_jsonReceived)>
        <CFLOCATION URL="#refreshURL#" ADDTOKEN="no"> 

    <CFELSEIF this_statusCode EQ "500" OR this_statusCode EQ "400" OR 
              this_statusCode EQ "408" OR this_statusCode EQ "207" OR
              this_statusCode EQ "200" OR this_statusCode EQ "204">


                <CFSWITCH expression="#this_statusCode#">

                    <CFCASE value="500">
                        <CFSET whichUpdate = "none">
                        <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#this_statusCode_long#))) for above CONTINUE (dump2)">
                    </CFCASE>


                    <CFCASE value="400">
                        <CFIF FORM.engage EQ "api_bulkCreateOffer">
                            <CFSET thisResponseBody = CFHTTP.FileContent>
                        </CFIF>
                        <CFIF FORM.engage EQ "api_bulkPublishOffer">
                            <CFSET whichUpdate = "struct">
                        <CFELSE>               
                            <CFSET whichUpdate = "none">
                            <CFSET howDeep     = "">                            
                        </CFIF>
                        <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#this_statusCode_long#))) for above CFEXIT (dump3)"><CFEXIT>
                    </CFCASE>


                    <CFCASE value="408">
                        <CFSET whichUpdate = "none">
                        <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#this_statusCode_long#))) for above CFEXIT (dump4)"><CFEXIT>
                    </CFCASE>


                    <CFCASE value="207">
                        <CFSET whichUpdate = "struct">
                        <CFSET thisResponseBody = CFHTTP.FileContent>
                        <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#this_statusCode_long#))) for above CONTINUE (dump5)">


                    </CFCASE>
                    <CFCASE value="200">
                        <CFSET whichUpdate = "struct">
                        <CFSET thisResponseBody = CFHTTP.FileContent>
                        <CFIF FORM.engage NEQ "api_getInventoryItem" AND FORM.engage NEQ "api_getInventoryItemS"      AND FORM.engage NEQ "api_getOffer" AND 
                              FORM.engage NEQ "api_getOfferS"        AND FORM.engage NEQ "api_GetSuggestedCategories" AND FORM.engage NEQ "api_bulkUpdatePriceQuantity" AND 
                              FORM.engage NEQ "api_withdrawOfferS">
                            <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#this_statusCode_long#))) for above CONTINUE (dump6)">
                        </CFIF> 
                    </CFCASE>


                    <CFCASE value="204">
                        <CFSET whichUpdate = "struct">
                        <CFSET thisResponseBody = CFHTTP.FileContent>
                        <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#this_statusCode_long#))) for above CONTINUE (dump7)">


                    </CFCASE>
                    <CFDEFAULTCASE>
                    </CFDEFAULTCASE>
                </CFSWITCH>

        guhed<BR>


    <CFELSE>
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes" label="[dump of CFHTTP] WTF is the status code?!? (dump8)">
    </CFIF>

<CFELSE>
    <BR><B>CFHTTP.Statuscode UNDEFINED</B><BR>
    <CFSET this_statusCode = "***there was no status code!***">
    <CFDUMP VAR="#CFHTTP#" EXPAND="yes" LABEL="$there was no status code!$ (dump9)">
</CFIF>        



<!--- 
<CFIF this_statusCode EQ "500" OR this_statusCode EQ "400" OR this_statusCode EQ "408" OR this_statusCode EQ "207">
    <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="[dump of CFHTTP] status code was (((#CFHTTP.Statuscode#))) for below (dump10)">
    need this one for offer
    <CFSET thisResponseBody = CFHTTP.FileContent> 
<CFELSE>
    <CFSET thisResponseBody = CFHTTP.FileContent> 
</CFIF> --->