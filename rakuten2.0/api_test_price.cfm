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
            thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/products/";
            thisBaseSKU               = "HASNTFYH04";
            thisPrice                 = 98.44;
          //thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisBaseSKU;
          //                          = /{baseSku}/productlistedshops/{marketplaceIdentifier}/{shopUrl}/variantsinfos/{sku}/pricing/price
            thisMethodVerb            = "PATCH";
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails
            
            var_thisJSON = '
            [
                {
                    "op": "replace",
                    "path": "/#thisBaseSKU#/productlistedshops/us/jejco/variantsinfos/#thisBaseSKU#/pricing/price",
                    "value": #thisPrice#
                }
            ]';
        </CFSCRIPT>
        <CFDUMP VAR="#var_thisJSON#" EXPAND="yes"><!--- 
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
    nothing submited yet, api_test_price
</CFIF>