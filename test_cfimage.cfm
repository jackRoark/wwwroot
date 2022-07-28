
<IMG src="https://images.aceservices.com/12/35/12354_A.eps_High.jpg" height="100" width="100">
<HR>
<HR>
<!---
    Grab the response header for the given URL. This
    will give us the response without taking the time
    to download the file content. Tell the HEAD action
    NOT to follow any redirects. This will allow us
    to see what URL we are being redirected to.
--->
<cfhttp
    method="head"
    url="https://images.aceservices.com/73/05/7305030_A_v2.eps_High.jpg"
    useragent="#CGI.http_user_agent#"
    redirect="false"
    result="objGet"
    />
 <cfdump var="#objGet#">
<!---
    Check to see if the returned value was a redirect.
    We will know this is the case if the Location value
    exists in the response header.
--->
<cfif StructKeyExists( objGet.ResponseHeader, "Location" )>
 
    <!---
        Get the file name from the file to which the new
        location is pointing.
    --->
    <cfset strFileName = ListLast(
        objGet.ResponseHeader.Location,
        "/\"
        ) />
 
    <!--- Clean up the file name. --->
    <cfset strFileName = strFileName.ReplaceAll(
        "[^\w\d\.\-_]+",
        "_"
        ) />
 
 
    <!--- Grab the file at the new location. --->
    <cfhttp
        method="get"
        url="#objGet.ResponseHeader.Location#"
        useragent="#CGI.http_user_agent#"
        getasbinary="yes"
        result="objGet"
        />
 
    <!--- Set the file name based on the Location. --->
    <cfheader
        name="content-disposition"
        value="inline; filename=#strFileName#"
        />
 
    <!---
        Stream the file to the browser. We are setting an
        explicit file type here (because we know the context
        of the demo), but this might not always be possible.
    --->
 <cfdump var="#objGet.FileContent#">
    <cfcontent
        type="image/jpg"
        variable="#objGet.FileContent#"
        />
 <cfdump var="#objGet.FileContent#">
</cfif>

<cfset newImage = imageNew( "https://images.aceservices.com/73/05/7305030_A_v2.eps_High.jpg" )>
<cfset imageWrite(newImage, "c:\test_myImage.jpg")>