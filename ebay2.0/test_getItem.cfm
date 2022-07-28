<!---
© 2013 eBay Inc., All Rights Reserved
Licensed under CDDL 1.0 -  http://opensource.org/licenses/cddl1.php
getItem.cfm
--->

<cfset endpoint="https://api.ebay.com/ws/api.dll">
<cfset AppID="jackroar-atmansio-PRD-ddf6191d9-a4b4a585">
<cfset DevID="b3627997-88dd-4739-a943-c9859343d482">
<cfset CertID="PRD-df6191d9890b-650e-4de1-b2e6-3dd2">
<CFSET thisOauthToken = FileRead("C:\Z\ebayTokens\token_auth.txt")>
<cfset eBayAuthToken="#thisOauthToken#" />
<cfset version="805">
<cfset routing="default">
<cfset SiteID=0>
<cfset methodToCall = "getItem">

<cfsavecontent variable="ebayBody">
    <soap:Envelope
        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
        xmlns:xsd="http://www.w3.org/2001/XMLSchema"
        xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">

        <cfoutput>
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
                <GetItemRequest xmlns="urn:ebay:apis:eBLBaseComponents">
                    <DetailLevel>ReturnAll</DetailLevel>
                    <Version>#variables.version#</Version>
                    <WarningLevel>High</WarningLevel>
                    <ItemID>140538989310</ItemID>
                </GetItemRequest>
            </soap:Body>
        </cfoutput>

    </soap:Envelope>
</cfsavecontent>

<cfset ebayXMLBody = xmlparse(ebayBody)>

<cfhttp url="#variables.endpoint#?callname=#variables.methodToCall#&siteid=#variables.SiteID#&appid=#variables.AppID#&version=#variables.version#&Routing=#variables.routing#" 
	method="post" result="httpResponse">
	<cfhttpparam type="header" name="SOAPAction" value="#variables.methodToCall#"/>
	<cfhttpparam type="header" name="accept-encoding" value="no-compression" />
	<cfhttpparam type="xml" value="#trim(variables.ebayXMLBody)#" />
</cfhttp>

<cfset soapResponse = xmlParse(httpResponse.fileContent) />
<cfdump var="#soapResponse#">