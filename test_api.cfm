<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<cfhttp url="http://webservices.amazon.com/onca/xml
                 ?Service=AWSECommerceService
                 &SubscriptionId=AKIAJMDRNT2KEZCCFKFA
                 &Operation=ItemSearch
                 &SearchIndex=Books
                 &;Keywords=coldfusion
                 &ResponseGroup=Medium,Images"
                 result="xmlObj">
</cfhttp>

<cfset tmp = XMLParse(CFHTTP.XMLObj)>




<cfdump var="#tmp#">

