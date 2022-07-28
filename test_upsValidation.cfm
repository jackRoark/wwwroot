<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
UPS XML address verification with Coldfusion
By: Ayhan
<HR>
<!-- Provide city,state and zip code. --> 
<cfset form.city="Broadview Height">
<cfset form.state="OH">
<cfset form.zip="44147">
<cfset form.city="boston">
<cfset form.state="ma">
<cfset form.zip="02116">
You entered:<br />
<cfoutput>
    #form.city#, #form.state# #form.zip#
</cfoutput><br /><br />

<!-- Save xml file for parsing. Make sure to put your AccessLicenseNumber, USerID and Password-->
<cfsavecontent variable="AV">
    <cfoutput ><?xml version="1.0"?>

        <AccessRequest xml:lang="en-US">
            <AccessLicenseNumber>4C6D056375A10438</AccessLicenseNumber>
            <UserId>profit11</UserId>
            <Password>uAction7</Password>
        </AccessRequest>
        <?xml version="1.0"?>
            <AddressValidationRequest xml:lang="en-US">
                <Request>
                    <TransactionReference>
                        <XpciVersion>1.0001</XpciVersion>
                    </TransactionReference>
                    <RequestAction>AV</RequestAction>
                </Request>
                <Address>
                    <City>#form.city#</City>
                    <StateProvinceCode>#form.state#</StateProvinceCode>
                    <PostalCode>#form.zip#</PostalCode>
                </Address>
        </AddressValidationRequest></cfoutput>
</cfsavecontent>

<!-- Parsing -->
<cfhttp url="https://www.ups.com/ups.app/xml/AV" port="443" method="POST" throwonerror="yes">
    <cfhttpparam name="requestAV" type="XML" value="#AV#">
</cfhttp>
<cfset VerifyAddress = XmlParse(CFHTTP.FileContent)>
<!--First find out if the address is okay. -->
<cfif VerifyAddress.AddressValidationResponse.AddressValidationResult.Quality.xmlText is not 1>

    <!--If the address info was bad this part will run. Use below part if you like you will use it to give customer some option to help them find right information. -->

    bad address!, select a correct one from below:<br />
    <select name="SCZ">
        <cfoutput>
            <cfloop from="1" to="#ArrayLen(VerifyAddress.AddressValidationResponse.AddressValidationResult)#" index="i">
                <cfset makeit[i]=structnew()>
                <cfset makeit[i].city=VerifyAddress.AddressValidationResponse.AddressValidationResult[i].Address.City.xmlText>
                <cfset makeit[i].state=VerifyAddress.AddressValidationResponse.AddressValidationResult[i].Address.StateProvinceCode.xmlText>
                <cfset makeit[i].zip=VerifyAddress.AddressValidationResponse.AddressValidationResult[i].PostalCodeHighEnd.xmlText>
                <option value="#i#">#makeit[i].city#, #makeit[i].state# #makeit[i].zip#</option>
            </cfloop>
        </cfoutput>
    </select>
<cfelse>
    no problem with address
</cfif>
<HR>
Read more: http://tutorial377.easycfm.com/#ixzz1Y7uAyWLM
