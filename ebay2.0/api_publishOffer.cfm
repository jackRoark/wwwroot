<!--- ==========================================================================

   Template:    api_publishOffer.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/06/18 5:02P Monday

Description:    pass in a offerId to publish the offer
                
      Notes:    from api_getOffer.cfm

                DEPRECATED ************************ see:
                api_bulkPublishOffer.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="offerId" TYPE="string" DEFAULT="22410444018" MAXLENGTH="11">


<FORM method="post">
    <!--- will be polulated by form.offerId if it exists, otherwise, it takes cfparam --->
    <INPUT type="text"   name="offerId"  value="<CFOUTPUT>#offerId#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="describe" value="publishOffer">
</FORM>

<CFIF IsDefined("FORM.offerId")>
    <CFSCRIPT>                   
        thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";
        thisofferId               = "#FORM.offerId#";
        thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId & "/publish/";
        thisMethodVerb            = "POST";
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
    all set! here's a listingID:<BR>
    <CFSET var_jsonReceived = CFHTTP.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>

    offerID: <CFOUTPUT>#thisofferId#</CFOUTPUT><BR>

    CFHTTP.ResponseHeader:<BR>
    <CFDUMP VAR="#CFHTTP.ResponseHeader#" EXPAND="yes"><hr>

    CFHTTP.FileContent:<BR>
    <CFDUMP VAR="#CFHTTP.FileContent#"    EXPAND="yes"><hr>

    jsonDeserialized<BR>
    <CFDUMP VAR="#jsonDeserialized#"      EXPAND="yes"><hr><hr>
<CFELSE>
    nothing submitted yet
</CFIF>


