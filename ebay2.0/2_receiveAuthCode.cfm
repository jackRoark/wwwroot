<!--- ==========================================================================

   Template:    2_receiveAuthCode.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    3/19/18 2:24P Monday   

Description:    for https redirect uri coming from ebay's signin page
                
      Notes:    from the masterpiece, mws_xmlFeed_SubmitFeed_TEMPLATE.cfm
                1_signin.cfm
                (1.5 ebay's signin page)
                2_receiveAuthCode.cfm
                    receive auth code, 
                    exchange auth code for auth token
                    write to file for further use
                3_refreshAuthToken

=========================================================================== --->
dump:
<CFDUMP VAR="#URL#" EXPAND="yes"><HR>



<CFSCRIPT>
    if(IsDefined("URL.code")){
        thisAuthorizationCode = URL.code;
    }else{
        writeOutput('no code received!');
        exit;
    }
</CFSCRIPT>

<CFIF IsDefined("URL.code")>
    <CFINCLUDE TEMPLATE="authorization_basic.inc">
    <CFSET bodyPart_grantType   = "grant_type=authorization_code&">
    <CFSET bodyPart_redirectURI = "redirect_uri=jack_roark-jackroar-atmans-esbjzh&">
    <CFSET bodyPart_code        = "code=" & thisAuthorizationCode>
    <CFSET thisBody             = bodyPart_grantType & bodyPart_redirectURI & bodyPart_code>

    <CFHTTP URL="https://api.ebay.com/identity/v1/oauth2/token" METHOD="POST" RESULT="CFHTTP_authTokenRequest">
        <CFHTTPPARAM TYPE="header" NAME="Content-Type"  VALUE="application/x-www-form-urlencoded">
        <CFHTTPPARAM TYPE="header" NAME="Authorization" VALUE="#thisAuthorization#">
        <CFHTTPPARAM TYPE="body"                        VALUE="#thisBody#">
    </CFHTTP>

    <CFSET var_jsonReceived = CFHTTP_authTokenRequest.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>


    <CFDUMP VAR="#var_jsonReceived#" expand = "yes">
    <CFDUMP VAR="#CFHTTP_authTokenRequest.filecontent#" expand = "yes"><!--- 
    <CFEXIT> --->
    <HR style="background-color:green">
    <CFDUMP VAR="#jsonDeserialized#" expand = "yes">

   <!---  errors yes: --------------------------------------------- --->
    <CFIF     IsDefined("jsonDeserialized.errors")>
        <B>"errors"</B> found:<CFOUTPUT>#jsonDeserialized.errors#</CFOUTPUT>
    <CFELSEIF IsDefined("jsonDeserialized.warnings")>
        <B>"warnings"</B> found:<CFOUTPUT>#jsonDeserialized.warnings#</CFOUTPUT>
    <CFELSEIF IsDefined("jsonDeserialized.error")>
        <B>"error"</B> found:<CFOUTPUT>#jsonDeserialized.error#</CFOUTPUT>
    <CFELSEIF IsDefined("jsonDeserialized.warning")>
        <B>"warning"</B> found:<CFOUTPUT>#jsonDeserialized.warning#</CFOUTPUT>
    <!--- errors no: --------------------------------------------- --->
    <CFELSE>
        <B>no</B> errors/warnings found<BR>
        <CFSET thisauthToken    = jsonDeserialized.access_token>
        <CFSET thisrefreshToken = jsonDeserialized.refresh_token>

            <CFDUMP VAR="#thisauthToken#"    expand = "yes">
            <CFDUMP VAR="#thisrefreshToken#" expand = "yes">

        <CFSET path_ebayTokens = "C:\Z\ebayTokens\">
        <CFSET fileName_authToken           = "token_auth.txt">
        <CFSET fileName_refreshToken        = "token_refresh.txt">
        <CFSET fileNameMitPath_authToken    = path_ebayTokens & fileName_authToken>
        <CFSET fileNameMitPath_refreshToken = path_ebayTokens & fileName_refreshToken>

        <!--- skip this? ---><!--- 
            <CFSAVECONTENT VARIABLE="var_savedAuthToken"></CFSAVECONTENT> 
            yes--->

        <CFFILE ACTION="WRITE" FILE="#fileNameMitPath_authToken#"    OUTPUT="#thisauthToken#"    ADDNEWLINE="no">
        <CFFILE ACTION="WRITE" FILE="#fileNameMitPath_refreshToken#" OUTPUT="#thisrefreshToken#" ADDNEWLINE="no">
        both files were writen here: \\vm-win10pro\Z\ebayTokens
    </CFIF>    
</CFIF>    
