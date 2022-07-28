<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<cfsavecontent variable="XMLPacket"><!--- <cfoutput> --->
<?xml version="1.0"?>
    <AccessRequest xml:lang="en-US">
    <AccessLicenseNumber>4C6D056375A10438</AccessLicenseNumber>
    <UserId>profit11</UserId>
    <Password>uAction7</Password><!---
    why is it still working with the old password above? the new password is:
    <Password>u7432ttU</Password> --->
</AccessRequest><!--- 
<?xml version="1.0"?> ---><!--- why is this here again? --->
    <RatingServiceSelectionRequest xml:lang="en-US">
        <Request>
            <TransactionReference>
                <CustomerContext>Bare Bones Rate Request</CustomerContext>
                <XpciVersion>1.0001</XpciVersion>
            </TransactionReference>
            <RequestAction>Rate</RequestAction>
            <RequestOption>Shop</RequestOption>
        </Request>
        <PickupType>
            <Code>01</Code>
        </PickupType>
        <Shipment>
            <Shipper>
                <Address>
                    <PostalCode>61356</PostalCode>
                    <CountryCode>US</CountryCode>
                </Address>
            </Shipper>
            <ShipTo>
                <Address>
                    <PostalCode>90210</PostalCode>
                    <CountryCode>US</CountryCode>
                </Address>
            </ShipTo>
            <ShipFrom>
                <Address>
                    <PostalCode>61356</PostalCode>
                    <CountryCode>US</CountryCode>
                </Address>
            </ShipFrom>
            <Service>
                <Code>01</Code>
            </Service>
            <Package>
                <PackagingType>
                    <Code>02</Code>
                </PackagingType>
                <Dimensions>
                    <UnitOfMeasurement>
                        <Code>IN</Code>
                    </UnitOfMeasurement>
                    <Length>13</Length>
                    <Width>27</Width>
                    <Height>10</Height>
                </Dimensions>
                <PackageWeight>
                    <UnitOfMeasurement>
                        <Code>LBS</Code>
                    </UnitOfMeasurement>
                    <Weight>7.9</Weight>
                </PackageWeight>
            </Package>
        </Shipment>
    </RatingServiceSelectionRequest><!--- </cfoutput> ---></cfsavecontent>



<cfhttp url="https://www.ups.com/ups.app/xml/Rate" port="443" method ="POST" throwonerror="yes">

    <cfhttpparam name="name" type="XML" value="#XMLPacket#">

</cfhttp><!--- 
<cfdump var="#CFHTTP.FileContent#"> --->
<cfset xmlfile = XmlParse(CFHTTP.FileContent)>
<cfdump var="#xmlfile#">
<cfif xmlfile.RatingServiceSelectionResponse.Response.ResponseStatusCode.xmlText eq 1>

    <!--- the code below you may think familiar, yes. I grab it from tutorial195.easycfm.com --->
    <!--- If you don't understand the code below, i suggest you go to original author's tutorial --->
    <cfscript>

        xmlsize = arrayLen(xmlfile.RatingServiceSelectionResponse.xmlchildren) - 1;
        xmlqry = QueryNew("code,money");
        QueryAddRow(xmlqry,xmlsize);

        for(a=1;a lte xmlsize; a=a+1){
            QuerySetCell(xmlqry,"code",xmlfile.RatingServiceSelectionResponse.RatedShipment[a].Service.Code.xmlText,a);
        QuerySetCell(xmlqry,"money",xmlfile.RatingServiceSelectionResponse.RatedShipment[a].TotalCharges.MonetaryValue.xmlText,a);
        }
    </cfscript>

    <cfquery name="ups" dbtype="query">
        select *
        from xmlqry
    </cfquery>

    <!--- the code below show the method of shipping and the price --->
    <cfoutput query="ups">
        UPS(<cfswitch expression="#code#">

        <cfcase value="01">Next Day Air</cfcase>
        <cfcase value="02">2nd Day Air</cfcase>
        <cfcase value="03">Ground</cfcase>
        <cfcase value="07">Worldwide Express</cfcase>
        <cfcase value="08">Worldwide Expedited</cfcase>
        <cfcase value="11">Standard</cfcase>
        <cfcase value="12">3 Day Select</cfcase>
        <cfcase value="13">Next Day Air Saver</cfcase>
        <cfcase value="14">Next Day Air Early A.M.</cfcase>
        <cfcase value="54">Worldwide Express Plus</cfcase>
        <cfcase value="59">UPS 2nd Day Air A.M.</cfcase>
        <cfcase value="64">n/a</cfcase>
        <cfcase value="65">UPS Express Saver</cfcase>

        </cfswitch>) #money#<br />
    </cfoutput>
<CFELSE>
    xmlfile.RatingServiceSelectionResponse.Response.ResponseStatusCode.xmlText:
    <cfdump var="#xmlfile.RatingServiceSelectionResponse.Response.ResponseStatusCode.xmlText#">
</cfif>

<!---

Read more: http://tutorial205.easycfm.com/#ixzz13znwfIN8 --->