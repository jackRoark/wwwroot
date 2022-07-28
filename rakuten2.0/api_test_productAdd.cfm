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



<CFIF IsDefined("FORM.#thisTemplate#")>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/products/";
            thisMethodVerb            = "POST";
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails
        </CFSCRIPT>
        <CFSAVECONTENT VARIABLE="var_thisJSON">
            <CFINCLUDE TEMPLATE="productAdd_optAll_noVar_tony.json">
        </CFSAVECONTENT><!--- 
        <CFDUMP VAR="#var_thisJSON#" EXPAND="yes"> --->
        <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes">

<CFELSE>
    nothing submited yet, <CFOUTPUT>#thisTemplate#</CFOUTPUT>
</CFIF>