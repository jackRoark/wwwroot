<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<!--- 
<cfhttp url="https://www.googleapis.com/storage/v1/b/images7432?fields=timeCreated&key=a229aec07f3025c6b13aa3e930902a7a56511301"
    method="get"
    result="jsonTweets" />
<!--- 
<cfdump var="#jsonTweets#"> --->
<!--- Convert JSON to array of structs --->
<cfset jsonData = deserializeJSON(jsonTweets.fileContent) />
<cfdump var="#jsonData#"> --->

<!--- 
<cfhttp url="https://www.googleapis.com/storage/v1/b/images7432/o?fields=items%2Fname&prefix=9299033&key={YOUR_API_KEY}"  --->
<CFHTTP URL="https://svcs.ebay.com/services/search/FindingService/v1" 
        METHOD ="GET">
    <CFHTTPPARAM TYPE="formField" NAME="SECURITY-APPNAME"                VALUE="jackroar-atmansio-PRD-ddf6191d9-a4b4a585">
    <CFHTTPPARAM TYPE="formField" NAME="OPERATION-NAME"                  VALUE="findItemsByKeywords">
    <CFHTTPPARAM TYPE="formField" NAME="SERVICE-VERSION"                 VALUE="1.0.0">
          
    <CFHTTPPARAM TYPE="formField" NAME="RESPONSE-DATA-FORMAT"            VALUE="JSON"><!--- 
    <CFHTTPPARAM TYPE="formField" NAME="callback"                        VALUE="">
    <CFHTTPPARAM TYPE="formField" NAME="REST-PAYLOAD"                    VALUE=""> --->
          
    <CFHTTPPARAM TYPE="formField" NAME="keywords"                        VALUE="sauce pot">
    <CFHTTPPARAM TYPE="formField" NAME="paginationInput.entriesPerPage"  VALUE="2">
    <CFHTTPPARAM TYPE="formField" NAME="GLOBAL-ID"                       VALUE="EBAY-US">
    <CFHTTPPARAM TYPE="formField" NAME="siteid"                          VALUE="0">
</CFHTTP>                                                  



<HR>FileContent:<BR>
<cfdump var="#CFHTTP.FileContent#" label="file Content">
<HR>deserializeJSON:<BR>
<cfset jsonData = deserializeJSON(CFHTTP.FileContent) />
<HR>deserializeJSON.findItemsByKeywordsResponse:<BR>
<cfdump var="#jsonData.findItemsByKeywordsResponse#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">
<!--- 
<CFOUTPUT>#jsonData.findItemsByKeywordsResponse.ack#</CFOUTPUT> --->

<HR>deserializeJSON.findItemsByKeywordsResponse[].:<BR>
<cfdump var="#jsonData.findItemsByKeywordsResponse[1].ack#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">
<cfdump var="#jsonData.findItemsByKeywordsResponse[1].ack[1]#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">

searchResult