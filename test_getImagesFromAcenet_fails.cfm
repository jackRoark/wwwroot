<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<!--- 
<cfimage
    name = "img_thisItem"
    source = "http://www.bennadel.com/images/header/ed_bartram_vaughn_bartram.jpg"
    action = "read">
    
<cfdump var="#img_thisItem#">
<cfoutput>
    width: #img_thisItem.width#<br />
    height: #img_thisItem.height#<br />

</cfoutput>
 --->
<!--- 
<cfscript>
 myImage=ImageRead("https://images.aceservices.com/12/35/12354_A.eps_High.jpg");
 ImageWrite(myImage,"e:\temp\google-logo.gif");
</cfscript>
<p>This image has been downloaded by ColdFusion:</p>
<img src="e:\temp\google-logo.gif">
<p>This is the original image:</p> --->

<IMG src="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" height=100 width=100><!--- 
<cfhttp 
    url="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" 
    method="head" 
    useragent="#CGI.HTTP_USER_AGENT#" 
    getasbinary="no"
    redirect="true"
    result="local.objHttp">
    
    <!--- Set referrer params. In this case, we want to override the referrer. ---><!--- 
    <cfhttpparam 
        type="CGI" 
        name="http_referer" 
        value="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" 
        encoded="false" 
        /> --->
</cfhttp>
<cfdump var="#local.objHttp#">
<cfoutput>
<b>objHttp.Responseheader.location:</b>#local.objHttp.Responseheader.location#
<b>CGI.HTTP_USER_AGENT:</b>#CGI.HTTP_USER_AGENT#
</cfoutput><br />
 --->
<cfhttp 
    url="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" 
    method="get" 
    useragent="#CGI.HTTP_USER_AGENT#" 
    getasbinary="yes"
    redirect="false"
    result="resultVar">
</cfhttp>
<cfdump var="#resultVar#">
    <CFSET thisURL = "https://images.aceservices.com" & #resultVar.ResponseHeader.Location#>
<cfoutput>
    <b>resultVar.Responseheader.location:</b>#resultVar.Responseheader.location#    <br />
    <b>thisURL:</b>#thisURL#
</cfoutput><br />
  
    <!--- Grab the file at the new location. --->
    <cfhttp
        method="get"
        url="#thisURL#"
        useragent="#CGI.http_user_agent#"
        getasbinary="no"
        result="objGet"
    redirect="false"
        />
 
        <cfdump var="#objGet#"> 
        <cfdump var="#objGet.FileContent#">  
                          <!---      
<cfset asdf = ImageNew(objGet.FileContent)>
<cfdump var="#asdf#">    --->
                                
                                 --->
<!--- 
<!--- Convert a JPG image to a binary object. --->
<cffile action = "readBinary" file = "E:\temp\binary" variable = "aBinaryObj">
<!--- Output binary object to JPEG format for viewing. --->
<cffile action="write" file = "E:\temp\12354a.jpg" 
    output = "#toBinary(aBinaryObj)#"> --->

<!--- HTML to view image. ---><!--- 
<img src="E:\temp\updates\12354b.jpg"> --->
 ---><!--- 
<cfimage
    
    action = "write"
    source = "http://www.bennadel.com/images/header/ed_bartram_vaughn_bartram.jpg"
    destination = "E:\temp\1.jpg">

 ---><!--- 
 <cfhttp method="Get" url="https://images.aceservices.com/12/35/12354_A.eps_High.jpg/uniquesig47e5c3ff54f3f63dec72c4b7d11740df/uniquesig0/InternalSite/Login.asp?resource_id=753517AD0AFE43F0861A2ED07BEC5B35&login_type=2&site_name=portal&secure=1&URLHASH=97f02e43-9b72-478d-b288-6fe8a29e8cea&orig_url=https%3a%2f%2fimages.aceservices.com%2f12%2f35%2f12354_A.eps_High.jpg%2fInternalSite%2fLogin.asp%3fresource_id%3d753517AD0AFE43F0861A2ED07BEC5B35%26login_type%3d2%26site_name%3dportal%26secure%3d1%26URLHASH%3d9cd74881-d416-458c-ba7e-204b4368b179%26orig_url%3dhttps%253a%252f%252fimages.aceservices.com%252f12%252f35%252f12354_A.eps_High.jpg
" path="E:\temp" file="My_SavedBinary5.jpg"> ---> --->
<!---  ---><!--- 
<cfset imageData = ImageRead("http://www.buyhardwaresupplies.com/images/products/newJPGs/10/1069707.jpg") />
<cfimage source="#imageData#" overwrite="yes" action="write" destination="E:\temp\test.jpg">
 ---><!--- 
<IMG src="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" height="25" width="25">

<cfhttp
    timeout="10"
    throwonerror="false"
    url="http://www.buyhardwaresupplies.com/images/products/newJPGs/10/1069707.jpg"
    method="get"
    useragent="Mozilla/5.0 (Windows; U; Windows NT 6.0; en-US; rv:1.8.1.12) Gecko/20080201 Firefox/2.0.0.12"
    getasbinary="yes"
    result="local.objGet"
>

<cfset local.objImage = ImageNew(local.objGet.FileContent)>
<cfdump var="#local.objImage#"> --->

<!--- 
<cfhttp url="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" method="get" timeout="5">
<cfoutput>#cfhttp.FileContent#</cfoutput><HR>
<cfoutput>#cfhttp.Responseheader.Location#</cfoutput><HR>

<cfset locationTemp = "https://images.aceservices.com" & cfhttp.Responseheader.Location>
<cfdump var="#locationTemp#">

<cfset imageData = #ImageRead(locationTemp)#>
<cfimage source="#imageData#" overwrite="yes" action="write" destination="E:\temp\test.jpg"> --->


