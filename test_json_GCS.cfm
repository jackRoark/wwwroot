<CFINCLUDE TEMPLATE="notPublic.inc">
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
<cfhttp url="https://www.googleapis.com/storage/v1/b?project=phoenix-7432&fields=items%2Fname" 
        method ="GET"><!--- 
    <cfhttpparam type="header" name="Date" value="#GetHttpTimeString(now())#" /> ---> 
    <cfhttpparam type="header" name="Content-length" value="0" />
    <cfhttpparam type="header" name="Authorization" value="Bearer ya29.LAEELBS6lWPI3S1uNTO-tmlmqtATtWupMm-d88L5mkGwkhh7HX3ewbQtb50s-zVs4mmx3n43DQMuyA" />
</cfhttp>                                                  



<cfdump var="#CFHTTP.FileContent#">
<HR>
<cfset jsonData = deserializeJSON(CFHTTP.FileContent) />
<cfdump var="#jsonData#"><!--- 
<cfset parsed = XmlParse(CFHTTP.FileContent)> 
<cfdump var="#parsed#">
<HR>
<cfoutput>
#HTMLEditFormat(CFHTTP.FileContent)#
</cfoutput>
<HR>
<cfoutput>
#HTMLEditFormat(parsed)#
</cfoutput>
<HR> --->
 --->

<!--- 

suppose to return:

200 OK
 
cache-control:  private, max-age=0, must-revalidate, no-transform
content-encoding:  gzip
content-length:  82
content-type:  application/json; charset=UTF-8
date:  Wed, 04 Mar 2015 01:53:02 GMT
expires:  Wed, 04 Mar 2015 01:53:02 GMT
server:  GSE
vary:  Origin, X-Origin
 
{
 "items": [
  {
   "name": "9299033a.jpg"
  },
  {
   "name": "9299033b.jpg"
  },
  {
   "name": "9299033c.jpg"
  },
  {
   "name": "9299033d.jpg"
  }
 ]
} --->