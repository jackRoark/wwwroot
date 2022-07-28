<!--- ==========================================================================

   Template:    confirmAuthorizationSwitches.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/20/18 5:34A Monday

Description:    placed under each CFHTTP tag, this include will refresh the auth 
                token and rewrite the text and handle cfhttp errors
                
      Notes:    from confirmAuthorization.inc
                reworked to use CFSWITCH to handle all status codes and handle
                each as per each template

                    
=========================================================================== --->
<CFIF IsDefined("CFHTTP.Statuscode")>
    <CFSET this_statusCode = Left(CFHTTP.Statuscode,3)>
    <CFSET this_statusCode_long = CFHTTP.Statuscode>

    <CFIF this_statusCode EQ "500" OR this_statusCode EQ "400" OR this_statusCode EQ "408" OR this_statusCode EQ "207" OR
          this_statusCode EQ "200" OR this_statusCode EQ "204">
        <CFIF this_statusCode EQ "500" OR this_statusCode EQ "400" OR this_statusCode EQ "408" OR this_statusCode EQ "207">
            <CFDUMP VAR="#CFHTTP#" EXPAND="no" label="status code was (((#CFHTTP.Statuscode#))) for below"><!--- 
                        need this one for offer
                        <CFSET thisResponseBody = CFHTTP.FileContent>  --->
        <CFELSE>
            <CFSET thisResponseBody = CFHTTP.FileContent> 
        </CFIF>
        guhed

    <CFELSEIF this_statusCode EQ "401">
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes" label="#CFHTTP.Statuscode#">
        <CFSET var_jsonReceived = CFHTTP.FileContent>
        <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>
        <CFSET templateNeedingNewAuthToken = "http://casequantitydiscount.com" & CGI.SCRIPT_NAME & "?engage=engage&" & CGI.QUERY_STRING & "&random=" & CLIENT.hitcount>
        <CFSET refreshURL = "3_refreshAuthToken.cfm?templateNeedingNewAuthToken=" & templateNeedingNewAuthToken & "&errorWas=" & EncodeForURL(var_jsonReceived)>
        <CFLOCATION URL="#refreshURL#" ADDTOKEN="no"> 

    <CFELSE>
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes" label="WTF is the status code?!?">

    </CFIF>

<CFELSE>
    <BR><B>CFHTTP.Statuscode UNDEFINED</B><BR>
    <CFSET this_statusCode = "***there was no status code!***">
    <CFDUMP VAR="#CFHTTP#" EXPAND="yes" LABEL="$there was no status code!$">
</CFIF>        

