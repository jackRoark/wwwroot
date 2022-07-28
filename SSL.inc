<!--- ==========================================================================

Template:           SSL.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com 
Date:               5/19/2004 

Description:        force the URL to have https and www 

Notes:              
                        
=========================================================================== --->
<CFPARAM NAME="redir" DEFAULT="">

<CFSET this_SERVER_PORT =  CGI.SERVER_PORT>
<CFSET this_HTTP_HOST   = HTTP_HOST>
<CFSET this_prefix      = Left(HTTP_HOST,4)>
<CFSET correct_prefix   = "www.">            
<CFSET this_PATH_INFO   = PATH_INFO>
<CFSET this_QUERY_STRING = QUERY_STRING>
<CFSET this_template     = CGI.SCRIPT_NAME>

<CFSET indexOfSSLpages1 = FindNoCase("checkout", this_QUERY_STRING)>
<CFSET indexOfSSLpages4 = FindNoCase("thankYou", this_QUERY_STRING)>
<CFSET indexOfSSLpages2 = FindNoCase("template_yourAccount.cfm", this_template)>
<CFSET indexOfSSLpages3 = FindNoCase("thankYou_printThisInvoice.cfm", this_template)>


<CFSET indexOfSSLpages_total = indexOfSSLpages1 + indexOfSSLpages2 + indexOfSSLpages3 + indexOfSSLpages4>

<CFSET special = FindNoCase("search", this_QUERY_STRING)>

<!---if checkout page, force ssl if not already--->
<CFIF indexOfSSLpages_total GT 0>
            
    <CFIF ((this_SERVER_PORT NEQ "443") OR (this_prefix NEQ correct_prefix)) AND special EQ 0>
        <CFSET redir = 'https://www.' & #Replace(HTTP_HOST,"www.",  "" ,  "one" )# & #PATH_INFO# & '?' &  cgi.query_string>
        <CFLOCATION URL="#redir#" ADDTOKEN="No">
    </CFIF>
    <!---for search form and thankYou_printThisInvoice.cfm --->
    <CFSET this_protocol = "https">
    
<CFELSE>

<!---if not checkout page release ssl if not already--->
    <CFIF ((this_SERVER_PORT NEQ "80") OR (this_prefix NEQ correct_prefix)) AND special EQ 0> 
        <CFSET redir = 'http://www.' & #Replace(HTTP_HOST,"www.",  "" ,  "one" )# & #PATH_INFO# & '?' &  cgi.query_string>
        <CFLOCATION URL="#redir#" ADDTOKEN="No">
    </CFIF>
    <!---for search form--->
    <CFSET this_protocol = "http">
</CFIF>

<CFIF debug><!---
    <DIV STYLE="position:absolute;left:300;top:3;font-size:11px;font-family:tahoma">
    <CFOUTPUT>
        SERVER_PORT =  #CGI.SERVER_PORT#<BR>
        HTTP_HOST = #HTTP_HOST#<BR>
        this_prefix = #this_prefix#<BR>
        correct_prefix   = #correct_prefix#<BR>
        
        this_PATH_INFO = #this_PATH_INFO#<BR>
        this_QUERY_STRING = #this_QUERY_STRING#<BR>
        this_template = #this_template#<BR>
        redir = #redir#<BR>
        indexOfSSLpages_total = <CFOUTPUT>#indexOfSSLpages_total#</CFOUTPUT>
    </CFOUTPUT>
    </DIV>--->
</CFIF>

