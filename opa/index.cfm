Who is John Galt?

<CFIF     CGI.HTTP_HOST EQ "wof.aceopa.com">
    <CFLOCATION URL="admin_item_wof_frameset.cfm" ADDTOKEN="no">
<CFELSEIF CGI.HTTP_HOST EQ "scan.aceopa.com">
    <CFLOCATION URL="admin_replenish.cfm" ADDTOKEN="no">
<CFELSEIF CGI.HTTP_HOST EQ "www.aceopa.com" OR CGI.HTTP_HOST EQ "aceopa.com">
    <CFLOCATION URL="http://acehardwareofopalocka.com" ADDTOKEN="no">
<CFELSE><!---
    the default document or block others? --->
</CFIF>

<BR>
<SPAN STYLE='color:white'>
azure<BR>
<CFOUTPUT>#GetCurrentTemplatePath()#--#GetFileFromPath(GetCurrentTemplatePath())#---#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></SPAN><BR>