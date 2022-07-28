<!--- ==========================================================================

   Template:    3_refreshAuthToken.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    3/21/18 3:35P Wednesday

Description:    
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>











got here from <CFOUTPUT>#URL.templateNeedingNewAuthToken#</CFOUTPUT>


<CFSET thisGrantType         = "grant_type=refresh_token&">
<CFSET thisRefreshTokenValue = FileRead("C:\Z\ebayTokens\token_refresh.txt");>
<CFSET thisRefreshToken      = "refresh_token=" & thisRefreshTokenValue &  "&"> 
<CFSET thisScopes            = "scope=https://api.ebay.com/oauth/api_scope/sell.account%20https://api.ebay.com/oauth/api_scope/sell.inventory">        
<CFSET thisPayload           = "#thisGrantType##thisRefreshToken#">     
   
<CFHTTP URL="https://api.ebay.com/identity/v1/oauth2/token" METHOD ="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type"  VALUE="application/x-www-form-urlencoded">
    <CFHTTPPARAM TYPE="header" NAME="Authorization" VALUE="#thisAuthorization#">
    <CFHTTPPARAM TYPE="Body"                        VALUE="#encodeForURL(thisPayload)#">
</CFHTTP>                                                  



<cfdump var="#CFHTTP.responseHeader#" label="response Header">
<cfdump var="#CFHTTP.filecontent#" label="file Content">
<HR><!--- 
<cfset jsonData = deserializeJSON(CFHTTP.FileContent) />
<CFDUMP VAR="#jsonData#" EXPAND="yes"> --->


<!--- 
<cfdump var="#jsonData.findItemsByKeywordsResponse#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">
<!--- 
<CFOUTPUT>#jsonData.findItemsByKeywordsResponse.ack#</CFOUTPUT> --->


<cfdump var="#jsonData.findItemsByKeywordsResponse[1].ack#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">
<cfdump var="#jsonData.findItemsByKeywordsResponse[1].ack[1]#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes"> --->
