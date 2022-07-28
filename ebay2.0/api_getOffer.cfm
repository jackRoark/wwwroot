<!--- ==========================================================================

   Template:    api_getOffer.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/06/18 9:38A Monday

Description:    pass in a offerId to get its offer data
                
      Notes:    from api_getInventoryItem.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="offerId" TYPE="string" DEFAULT="22410444018" MAXLENGTH="11">


<FORM method="post">
    <!--- will be polulated by form.offerId if it exists, otherwise, it takes cfparam --->
    <INPUT type="text"   name="offerId"  value="<CFOUTPUT>#offerId#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="engage" value="api_getOffer">
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFSCRIPT>
        thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";
        thisofferId               = "#FORM.offerId#";
        thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId;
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
    all set! here's some offer:<BR>
    <CFSET var_jsonReceived = CFHTTP.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>
    <CFDUMP VAR="#jsonDeserialized#" EXPAND="yes">
<CFELSE>
    nothing submitted yet
</CFIF>
