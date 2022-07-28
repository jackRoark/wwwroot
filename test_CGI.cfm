<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>



<CFOUTPUT>
CGI.SERVER_NAME ((#CGI.SERVER_NAME#))<BR>


CGI.remote_host ((#CGI.SERVER_NAME#))<BR>
CGI.remote_address ((#CGI.REMOTE_ADDR#))<BR>
CGI.SERVER_NAME ((#CGI.SERVER_NAME#)) <BR>
CGI.HTTP_HOST ((#CGI.HTTP_HOST#)) <BR>
CGI.SCRIPT_NAME ((#CGI.SCRIPT_NAME#)) <BR>







</CFOUTPUT>


<CFDUMP VAR="#GetHttpRequestData()#"><BR>