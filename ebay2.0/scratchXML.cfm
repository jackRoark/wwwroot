
<CFSCRIPT>
thisxml = '<GetSuggestedCategoriesResponse
    xmlns="urn:ebay:apis:eBLBaseComponents">
    <Timestamp>2019-01-15T02:31:07.496Z</Timestamp>
    <Ack>Failure</Ack>
    <Errors>
        <ShortMessage>An error occurred.</ShortMessage>
        <LongMessage>An error number &quot;SYI.FSC.5&quot; occurred while processing your request.</LongMessage>
        <ErrorCode>36</ErrorCode>
        <SeverityCode>Error</SeverityCode>
        <ErrorParameters ParamID="0">
            <Value>SYI.FSC.5</Value>
        </ErrorParameters>
        <ErrorClassification>RequestError</ErrorClassification>
    </Errors>
    <Version>1089</Version>
    <Build>E1089_UNI_API5_18878320_R1</Build>
</GetSuggestedCategoriesResponse>';

</CFSCRIPT>



<CFSET xmlParsed = XMLParse(thisxml)>  
  




<CFIF StructKeyExists(xmlParsed.GetSuggestedCategoriesResponse,"Errors")>

    <CFOUTPUT>#xmlParsed.GetSuggestedCategoriesResponse.Errors.LongMessage.XmlText#</CFOUTPUT>

</CFIF>
<!--- 
<CFIF StructKeyExists(xmlParsed.responses[i],"offerId")> --->










