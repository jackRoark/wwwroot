<!--- ==========================================================================

   Template:    api_getOfferS.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    7/29/18 11:07A Sunday

Description:    pass in limit and offset to get list of inventory items
                
      Notes:    see also api_getOffer.cfm (single offerID)
                
                this is NOT like api_getInventoryItemS.cfm where it's the plural
                of api_getInventoryItem.cfm
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="limit"  TYPE="string" DEFAULT="100"        MAXLENGTH="3">
<CFPARAM NAME="offset" TYPE="string" DEFAULT="0"          MAXLENGTH="3">
<CFPARAM NAME="sku"    TYPE="string" DEFAULT="B6AIAACZ57" MAXLENGTH="13">


<FORM method="post">
    <!--- will be polulated by form.* if it exists, otherwise, it takes cfparam --->
    <INPUT type="text"   name="limit"  value="<CFOUTPUT>#limit#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="text"   name="offset" value="<CFOUTPUT>#offset#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="text"   name="sku" value="<CFOUTPUT>#sku#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="engage" value="api_getOfferS">
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFSCRIPT>
        thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";//slash don't do no harm
        thisLimit                 = "#FORM.limit#";
        thisOffset                = "#FORM.offset#";
        thissku                   = "#FORM.sku#";
        thismarketplace_id        = "EBAY_US";
        thisformat                = "FIXED_PRICE";
        thisURI_mitURLparameters  = thisURI_ohneURLparameters & "?limit=" & thisLimit & "&offset=" & thisOffset & "&sku=" & thissku & "&marketplace_id=" & thismarketplace_id & "&format=" & thisformat;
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
    all set! here's some offers for the one sku:<BR>
    <CFSET var_jsonReceived = CFHTTP.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>
    <CFDUMP VAR="#jsonDeserialized#" EXPAND="yes">
<CFELSE>
    nothing submitted yet
</CFIF>


