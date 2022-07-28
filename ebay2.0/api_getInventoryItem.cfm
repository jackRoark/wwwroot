<!--- ==========================================================================

   Template:    api_getInventoryItem.cfm (formerly getInventoryItem.cfm) 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    7/29/18 9:21A Sunday 

Description:    pass in a sku to get its inventory data
                
      Notes:    see also api_getInventoryItemS.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="sku" TYPE="string" DEFAULT="B6XWIV3J45" MAXLENGTH="13">


<FORM method="post">
    <!--- will be polulated by form.sku if it exists, otherwise, it takes cfparam --->
    <INPUT type="text"   name="sku"      value="<CFOUTPUT>#sku#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="engage" value="getInventoryItem">
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFSCRIPT>
        thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/inventory_item/";
        thisSKU                   = "#FORM.sku#";
        thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisSKU;
        thisMethodVerb            = "GET";
        thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
        thisAuthorization         = "Bearer " & thisOauthToken;
    </CFSCRIPT>

    <CFHTTP URL    ="#thisURI_mitURLparameters#" 
            METHOD ="#thisMethodVerb#">
        <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
        <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
        <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
    </CFHTTP>
    <CFINCLUDE TEMPLATE="confirmAuthorization.inc">
    all set! here's some item:<BR>
    <CFSET var_jsonReceived = CFHTTP.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>
    <CFDUMP VAR="#jsonDeserialized#" EXPAND="yes">
<CFELSE>
    nothing submitted yet
</CFIF>


