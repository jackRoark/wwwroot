<!--- ==========================================================================

   Template:    3_refreshAuthToken.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    3/21/18 3:35P Wednesday

Description:    get new authToken with existing refreshToken when current 
                authToken fails because it's expired
                
      Notes:    coming from confirmAuthorization.inc
                still need: action to take when REFRESHtoken fails
                7/27/18 3:35A Friday
                but first added the if on line 31


                "...the scope value in this request match the scope value you 
                used for the user grant request..." (from: 
                https://developer.ebay.com/api-docs/static/oauth-refresh-token-request.html)
                see 1_signin.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFOUTPUT>
<B>got here from    </B><A HREF="#URL.templateNeedingNewAuthToken#">#URL.templateNeedingNewAuthToken#</A><BR>
<B>because the errorWas:</B> #URL.errorWas#<BR>
<CFSET theMessage = deSerializeJSON(URL.errorWas)>
</CFOUTPUT>
<B>dump url</B><BR>
<CFDUMP VAR="#URL#" EXPAND="yes">

<CFIF Find("Invalid access token", URL.errorWas, 1) GT 0>
    proceed to refresh token<BR>
<CFELSE>
    <B>an error other than "need to refresh token"</B>
    <CFDUMP VAR="#theMessage#" EXPAND="yes"><!--- 
        <CFEXIT> --->
</CFIF>    
    


<CFINCLUDE TEMPLATE="authorization_basic.inc">
<CFSET thisGrantType         = "grant_type=refresh_token&">
<CFSET thisRefreshTokenValue = FileRead("C:\Z\ebayTokens\token_refresh.txt")>
<CFSET thisRefreshToken      = "refresh_token=" & thisRefreshTokenValue &  "&">       
<CFSET thisScopes            = "scope=https://api.ebay.com/oauth/api_scope https://api.ebay.com/oauth/api_scope/sell.marketing.readonly https://api.ebay.com/oauth/api_scope/sell.marketing https://api.ebay.com/oauth/api_scope/sell.inventory.readonly https://api.ebay.com/oauth/api_scope/sell.inventory https://api.ebay.com/oauth/api_scope/sell.account.readonly https://api.ebay.com/oauth/api_scope/sell.account https://api.ebay.com/oauth/api_scope/sell.fulfillment.readonly https://api.ebay.com/oauth/api_scope/sell.fulfillment https://api.ebay.com/oauth/api_scope/sell.analytics.readonly"><!--- actual space inbetween instead of %20 --->
<CFSET thisPayload           = "#thisGrantType##thisRefreshToken##thisScopes#">//do NOT encodeForURL!   


<CFHTTP URL="https://api.ebay.com/identity/v1/oauth2/token" METHOD ="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type"  VALUE="application/x-www-form-urlencoded">
    <CFHTTPPARAM TYPE="header" NAME="Authorization" VALUE="#thisAuthorization#">
    <CFHTTPPARAM TYPE="Body"                        VALUE="#thisPayload#">
</CFHTTP>                                                  

<BR>
<B>responseHeader</B><BR>
<cfdump var="#CFHTTP.responseHeader#" label="response Header">
<B>filecontent</B><BR>
<cfdump var="#CFHTTP.filecontent#" label="file Content"><BR>



<CFSET var_jsonReceived = CFHTTP.FileContent>
<CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>

var_jsonReceived<BR>
<CFDUMP VAR="#var_jsonReceived#" expand = "yes"><HR>
var_jsonReceived<BR>
<CFDUMP VAR="#jsonDeserialized#" expand = "yes">

<!---  errors yes: --------------------------------------------- --->
<CFIF     IsDefined("jsonDeserialized.errors")>
    <B>"errors"</B> found:<CFOUTPUT>#jsonDeserialized.errors#</CFOUTPUT>
<CFELSEIF IsDefined("jsonDeserialized.warnings")>
    <B>"warnings"</B> found:<CFOUTPUT>#jsonDeserialized.warnings#</CFOUTPUT>
<CFELSEIF IsDefined("jsonDeserialized.error")>
    <B>"error"</B> found:<CFOUTPUT>#jsonDeserialized.error#</CFOUTPUT>
    <!--- assuming  "error_description" exists just because "error" exists :/  --->
    <CFIF Find("refresh token is invalid", jsonDeserialized.error_description, 1) GT 0>
        <BR><B>refresh token is invalid</B>, redirecting to 1_singin.cfm in 5 seconds
        <CFFLUSH>
        <CFOUTPUT>
            <script type="text/javascript">
                setTimeout('redirectClient()', 5000);
                function redirectClient() {
                    window.location="https://casequantitydiscount.com/ebay2.0/1_signin.cfm";
                }
            </script>
        </CFOUTPUT>
    <CFELSE>
        <BR>didn't find "refresh token is invalid" in the error message so wtf was it?
    </CFIF>    
<CFELSEIF IsDefined("jsonDeserialized.warning")>
    <B>"warning"</B> found:<CFOUTPUT>#jsonDeserialized.warning#</CFOUTPUT>
<!--- errors no: --------------------------------------------- --->
<CFELSE>
    <B>no</B> errors/warnings found<BR>
    <CFSET thisauthToken    = jsonDeserialized.access_token>

        <CFDUMP VAR="#thisauthToken#"    expand = "yes">

    <CFSET path_ebayTokens              = "C:\Z\ebayTokens\">
    <CFSET fileName_authToken           = "token_auth.txt">
    <CFSET fileNameMitPath_authToken    = path_ebayTokens & fileName_authToken>

    <CFFILE ACTION="WRITE" FILE="#fileNameMitPath_authToken#" OUTPUT="#thisauthToken#" ADDNEWLINE="no" NAMECONFLICT="overwrite">
        files was writen here: \\vm-win10pro\Z\ebayTokens<HR>
        then should go back to
        <CFOUTPUT><A HREF="#URL.templateNeedingNewAuthToken#">#URL.templateNeedingNewAuthToken#</A></CFOUTPUT>
        redirectly now!...(2 sec)<!--- 
        <CFFLUSH> ---> was the flush fucking up the cflocation?-->YES
        <CFSCRIPT>
            sleep(2000);
        </CFSCRIPT>
        <BR>why isn't this moving?:
        <CFLOCATION URL="#URL.templateNeedingNewAuthToken#" ADDTOKEN="no">
</CFIF>    


