<!--- ==========================================================================

   Template:    api_createOrReplaceInventoryItem.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:     

Description:    api that inserts/updates inventory item
                
      Notes:    this is static, was just used for building and testing
                now we use the masterpiece which it:
                api_createOrReplaceInventoryItemS.cfm

                but will probably use for updating single items? probably not
                if I put a conditional in the query of 
                api_createOrReplaceInventoryItemS.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFINCLUDE TEMPLATE="json_createOrReplaceInventoryItem.cfm">

<CFSCRIPT>
    thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/inventory_item/";
    thisSKU                   = "74327432";
    thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisSKU;
    thisMethodVerb            = "PUT";
                                //replace # with ##
    thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
    thisAuthorization         = "Bearer " & thisOauthToken;

 // fileName_prefixedMitPath = "C:\Z\jsonSent\"     & now_date & "_"  & now_time & "_SubmitFeed_" & feedName & "_(" & howManyThisTime & ")_" & ".xml"
    fileName_prefixedMitPath  = "C:\ColdFusion\cfusion\wwwroot\ebay2.0\json\createOrReplaceInventoryItem.json";
    theReadFile               = FileRead(fileName_prefixedMitPath);//instead we'll be getting this from query results
                                                                   //we're not gonna write a file for each fucking sku
</CFSCRIPT>

<CFHTTP URL    ="#thisURI_mitURLparameters#" 
        METHOD ="#thisMethodVerb#">
    <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
    <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
    <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US"><!--- 
        <CFHTTPPARAM TYPE="Body"                            VALUE="#theReadFile#"> --->
    <CFHTTPPARAM TYPE="Body"                            VALUE="#final_description#">
</CFHTTP>
<CFINCLUDE TEMPLATE="confirmAuthorization.inc">

all set! here's some items:<BR>
<CFHTTP URL    ="https://api.ebay.com/sell/inventory/v1/inventory_item?limit=100&offset=0" 
        METHOD ="GET">
    <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
    <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
</CFHTTP>
<CFSET var_jsonReceived = CFHTTP.FileContent>
<CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>
<CFDUMP VAR="#jsonDeserialized#" EXPAND="yes">