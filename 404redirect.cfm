<!--- ==========================================================================

Template:           404redirect.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com 
Date:               5/19/2004

Description:        redirect when user gets a 404 

Notes:              should be universal, should go the the sites home page 
                    because it's only one template in cf admin 
=========================================================================== --->
    
<CFSET this_REFERER         = cgi.HTTP_REFERER>
<!---domain--->
<CFSET this_HTTP_HOST       = cgi.HTTP_HOST>
<!---path,file--->
<CFSET this_PATH_INFO       = cgi.PATH_INFO>
<!---url parameters--->
<CFSET this_QUERY_STRING    = cgi.QUERY_STRING>






<CFIF FindNoCase("networkpackaging", HTTP_HOST)><!--- 
    <CFLOCATION URL="http://www.networkpackaging.com?404n" ADDTOKEN="No"> --->
<CFELSEIF FindNoCase("sepalreproductivedevices", HTTP_HOST)>
    <CFLOCATION URL="http://www.sepalreproductivedevices.com?404" ADDTOKEN="No">
<CFELSEIF FindNoCase("rpcpackaging", HTTP_HOST)>
    <CFLOCATION URL="http://www.rpcpackaging.com?404" ADDTOKEN="No">
<CFELSEIF FindNoCase("buyhardwaresupplies", HTTP_HOST)><!--- 
    <CFMAIL TO="tbilbao@buyhardwaresupplies.com" FROM="tony@rpcpackaging.com" SUBJECT="404" TYPE="HTML">
        this_REFERER         = #cgi.HTTP_REFERER#<BR><BR>
        domain:<BR>
        this_HTTP_HOST       = #cgi.HTTP_HOST#<BR><BR>
        path,file<BR>
        this_PATH_INFO       = #cgi.PATH_INFO#<BR><BR>
        url parameters<BR>
        this_QUERY_STRING    = #cgi.QUERY_STRING#<BR>
    </CFMAIL> --->
    <CFLOCATION URL="http://www.buyhardwaresupplies.com?404nb&#CGI.QUERY_STRING#" ADDTOKEN="No">
<CFELSE>
    <!---use default cf 404--->
</CFIF>
<!---
else, standard 404
<CFIF FindNoCase("sepalreproductivedevices", HTTP_HOST)>
    <CFLOCATION URL="http://www.sepalreproductivedevices.com" ADDTOKEN="No">
</CFIF>--->
