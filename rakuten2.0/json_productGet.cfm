<!--- ==========================================================================

   Template:    
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    4/21/19 12:17P Sunday

Description:    
                
                
                
                
      Notes:    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">


<FORM method="post">
    <INPUT type="submit" <CFOUTPUT>name="#thisTemplate#" value="#thisTemplate#"</CFOUTPUT>>
</FORM>



<CFIF IsDefined("FORM.api_test_price")>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "http://openapi-rms.global.rakuten.com/2.0/products/";
            thisBaseSKU               = "HAQPP2FA79";
            thisMethodVerb            = "GET";
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails

        </CFSCRIPT>
        <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
        </CFHTTP>
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes">

<CFELSE>
    nothing submited yet, api_test_price
</CFIF>