<!---
ebay_getebayofficialtime.cfm
Example of how to use the eBay webservice to get ebay official time
Developer: John Ceci
Date: 2/13/2013
--->

<cfset endpoint="https://api.ebay.com/ws/api.dll" />
<cfset AppID="jackroar-atmansio-PRD-ddf6191d9-a4b4a585" />
<cfset DevID="b3627997-88dd-4739-a943-c9859343d482" />
<cfset CertID="PRD-df6191d9890b-650e-4de1-b2e6-3dd2" />

<CFSET thisOauthToken = FileRead("C:\Z\ebayTokens\token_auth.txt")>
<cfset eBayAuthToken="#thisOauthToken#" />

<cfset version="967" />
<cfset routing="default" />
<cfset SiteID=0 />
<cfset methodToCall = "geteBayOfficialTime" />

<cfsavecontent variable="ebayBody">
<cfoutput>
<soap:Envelope
xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
xmlns:xsd="http://www.w3.org/2001/XMLSchema"
xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
<soap:Header>
<ebl:RequesterCredentials xmlns:ebl="urn:ebay:apis:eBLBaseComponents">
<ebl:eBayAuthToken>#variables.eBayAuthToken#</ebl:eBayAuthToken>
<ebl:Credentials>
<ebl:DevId>#variables.DevID#</ebl:DevId>
<ebl:AppId>#variables.AppID#</ebl:AppId>
<ebl:AuthCert>#variables.CertID#</ebl:AuthCert>
</ebl:Credentials>
</ebl:RequesterCredentials>
</soap:Header>
<soap:Body>
<GeteBayOfficialTimeRequest xmlns="urn:ebay:apis:eBLBaseComponents">
<Version>#variables.version#</Version>
</GeteBayOfficialTimeRequest>
</soap:Body>
</soap:Envelope>
</cfoutput>
</cfsavecontent>
<CFDUMP VAR="#ebayBody#" EXPAND="yes">
<cfset ebayXMLBody = XMLParse(ebayBody) />

<cfhttp 
    url="#variables.endpoint#?callname=#variables.methodToCall#&siteid=#variables.SiteID#&appid=#variables.AppID#&version=#variables.version#&Routing=#variables.routing#" method="post" result="httpResponse">
<cfhttpparam type="header" name="SOAPAction" value="#variables.methodToCall#" />
<cfhttpparam type="header" name="accept-encoding" value="no-compression" />
<cfhttpparam type="xml" value="#trim(variables.ebayXMLBody)#" />
</cfhttp>

<cfdump var="#httpResponse#" />


<CFSET var_xmlReceived = httpResponse.FileContent>

<!--- for onscreen display only --->
<CFSET xmlParsed = XMLParse(var_xmlReceived)>
<CFDUMP VAR="#xmlParsed#">