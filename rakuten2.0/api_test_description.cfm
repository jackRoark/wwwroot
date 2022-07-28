<!--- ==========================================================================

   Template:    
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    4/21/19 12:17P Sunday

Description:    
                
                
                
                
      Notes:    "path": "/n45q4dczl/productlistedshops/us/idp-us-eupdm-only/description",

                idp-us-eupdm-only = jejco
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">


<FORM method="post">
    <INPUT type="submit" <CFOUTPUT>name="#thisTemplate#" value="#thisTemplate#"</CFOUTPUT>>
</FORM>



<CFIF IsDefined("FORM.#thisTemplate#")>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/products/";
            thisBaseSKU               = "B66IXXJ311";

            thisDescription           = "POST";
            thisMethodVerb            = "POST";
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails
            
            var_thisJSON = '
            [
                {
                    "op": "replace",
                    "path": "/#thisBaseSKU#/productlistedshops/us/jejco/description",
                    "value": {
                        "en_US": "#thisDescription#"
                    }
                }
            ]';
        </CFSCRIPT>
        <CFOUTPUT>
            thisMethodVerb: #thisMethodVerb#<BR>
        </CFOUTPUT>
        <B>JSON:</B><CFDUMP VAR="#var_thisJSON#" EXPAND="yes"><!--- 
        <CFDUMP VAR="#thisAuthorization#" EXPAND="yes"> --->
        <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json"><!--- 
            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US"> --->
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes">

<CFELSE>
    nothing submited yet, <CFOUTPUT>#thisTemplate#</CFOUTPUT>
</CFIF>

