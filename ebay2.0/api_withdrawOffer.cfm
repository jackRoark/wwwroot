<!--- ==========================================================================

   Template:    api_withdrawOffer.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.1
       Date:    11/11/18 8:11P

Description:    pass in a offerId to withdraw the offer
                
      Notes:    from api_publishOffer.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="offerId" TYPE="string" DEFAULT="22410444018" MAXLENGTH="11">


<FORM method="post">
    <!--- will be populated by form.offerId if it exists, otherwise, it takes cfparam --->
    <SPAN style="font-size:9px">11-digit offerID</SPAN><BR>
    <INPUT type="text"   name="offerId"  value="<CFOUTPUT>#offerId#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="engage"   value="withdrawOffer">
</FORM>

<CFIF IsDefined("FORM.offerId")>
    <CFSCRIPT>                   
        thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";
        thisofferId               = "#FORM.offerId#";
        thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId & "/withdraw";//doesn't include trailing slash like publishOffer
        thisMethodVerb            = "POST";
        thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
        thisAuthorization         = "Bearer " & thisOauthToken;
    </CFSCRIPT>

    <CFHTTP URL    ="#thisURI_mitURLparameters#" 
            METHOD ="#thisMethodVerb#" timeout="3">
        <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
        <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
        <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
    </CFHTTP>
    <CFINCLUDE TEMPLATE="confirmAuthorization.inc">
    <CFSET var_jsonReceived = CFHTTP.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>

    offerID that form submitted: <CFOUTPUT>#thisofferId#</CFOUTPUT><BR>

    <!--- redundant--see CFHTTP dump above in confirmAuthorization.inc  ---><!--- 
    CFHTTP.ResponseHeader:<BR>
    <CFDUMP VAR="#CFHTTP.ResponseHeader#" EXPAND="no" label="[dump of CFHTTP.ResponseHeader]"><hr>
    CFHTTP.FileContent:<BR>
    <CFDUMP VAR="#CFHTTP.FileContent#"    EXPAND="no" label="[dump of CFHTTP.FileContent]"><hr>
    jsonDeserialized<BR>
    <CFDUMP VAR="#jsonDeserialized#"      EXPAND="no" label="[dump of CFHTTP.FileContent-->deserialed]"><hr> --->

    <CFIF StructKeyExists(jsonDeserialized,"warnings")>
        <B>warnings</B> found! CFEXIT-ed<CFEXIT>
    </CFIF>
    <CFIF StructKeyExists(jsonDeserialized,"errors")>
        <B>errors</B> found! CFEXIT-ed<CFEXIT>
    </CFIF>

    listingID returned: <CFOUTPUT>#jsonDeserialized.listingId#</CFOUTPUT>

    <hr>
<CFELSE>
    nothing submitted yet
</CFIF>


