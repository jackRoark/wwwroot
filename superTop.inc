<!--- ==========================================================================

Template:           superTop.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com 
Date:               9/8/2004 

Description:        include at the very top of every page with CF in it for 
                    cookie, session, ssl, security, etc.

Notes:              
                        
=========================================================================== --->
<CFIF CGI.REMOTE_ADDR NEQ application.myCurrentIP_att<!---  
  AND CGI.REMOTE_ADDR NEQ application.myCurrentIP_comcast ---> 
  AND CGI.REMOTE_ADDR NEQ application.mamsIP>
    temp redirect while site is down
    <CFLOCATION URL="index.htm" ADDTOKEN="No">
</CFIF>






if hacker attack kick out<!--- 
<CFIF CGI.REMOTE_ADDR EQ "50.138.9.64" OR CGI.REMOTE_ADDR EQ "210.15.223.146" OR CGI.REMOTE_ADDR EQ "68.169.80.146" OR CGI.REMOTE_ADDR EQ "68.169.80.147" OR CGI.REMOTE_ADDR EQ "68.169.80.148" OR CGI.REMOTE_ADDR EQ "68.169.80.149" OR CGI.REMOTE_ADDR EQ "68.169.86.218" OR CGI.REMOTE_ADDR EQ "68.169.86.219" OR CGI.REMOTE_ADDR EQ "68.169.86.220" OR CGI.REMOTE_ADDR EQ "68.169.86.222" OR CGI.REMOTE_ADDR EQ "74.5.1.113" OR CGI.REMOTE_ADDR EQ "79.143.179.238" OR CGI.REMOTE_ADDR EQ "91.207.61.66" OR CGI.REMOTE_ADDR EQ "95.211.1.16" OR CGI.REMOTE_ADDR EQ "96.44.143.234" OR CGI.REMOTE_ADDR EQ "96.47.224.42" OR CGI.REMOTE_ADDR EQ "96.47.224.50" OR CGI.REMOTE_ADDR EQ "96.47.224.58" OR OR CGI.REMOTE_ADDR EQ "96.47.225.66" OR CGI.REMOTE_ADDR EQ "96.47.225.74" OR CGI.REMOTE_ADDR EQ "96.47.225.82" OR CGI.REMOTE_ADDR EQ "96.47.225.162" OR CGI.REMOTE_ADDR EQ "96.47.225.170" OR CGI.REMOTE_ADDR EQ "96.47.225.178" OR CGI.REMOTE_ADDR EQ "122.176.53.98" OR CGI.REMOTE_ADDR EQ "146.0.73.231" OR CGI.REMOTE_ADDR EQ "168.62.5.209" OR CGI.REMOTE_ADDR EQ "173.44.37.226" OR CGI.REMOTE_ADDR EQ "173.44.37.234" OR CGI.REMOTE_ADDR EQ "173.44.37.242" OR CGI.REMOTE_ADDR EQ "173.44.37.250" OR CGI.REMOTE_ADDR EQ "188.143.232.84" OR CGI.REMOTE_ADDR EQ "199.115.112.134">
    <CFLOCATION URL="blank.htm" ADDTOKEN="No">
</CFIF> --->

<!---  OR
      Find("-1",CGI.QUERY_STRING) GT 0
      Find("-1",CGI.QUERY_STRING) GT 0
--->

<!--- if Yahoo-MMAudVid, kick out --->
<!--- 
http://contraviruspro.com/land.php?page=5
"this site tries to" spyware
http://uccplay.com/ --->
<CFIF       FindNoCase("Yahoo-MMAudVid",CGI.HTTP_USER_AGENT)
        OR  FindNoCase("http",          CGI.QUERY_STRING)>
    <CFLOCATION URL="http://froogle.com" ADDTOKEN="No">
</CFIF>


<!--- .... --->
<CFIF Find("content_shippingInfo)",CGI.QUERY_STRING)>
    <CFLOCATION URL="http://www.buyhardwaresupplies.com/?t=content_shippingInfo" ADDTOKEN="No">
</CFIF>
<!--- sometimes bots try to access t=3%26merchCls_id=   .... --->
<CFIF Find("%26",CGI.QUERY_STRING)>
    <CFSET redir = 'http://www.buyhardwaresupplies.com' & CGI.PATH_INFO & '?' &  URLDecode(CGI.QUERY_STRING) & "&percent26">
    <CFLOCATION URL="#redir#" ADDTOKEN="No">
</CFIF>
<!--- sometimes bots try to access t=5&amp;m=g1&amp;itemNumber=93252.... --->
<CFIF Find("&amp;",CGI.QUERY_STRING)>
    <CFSET fixedQueryString = Replace(CGI.QUERY_STRING,  "&amp;",  "&" ,  "ALL")>
    <CFSET redir = 'http://www.buyhardwaresupplies.com' & CGI.PATH_INFO & '?' &  fixedQueryString & '&' &  "&ampersandAmpSemicolon">
    <CFLOCATION URL="#redir#" ADDTOKEN="No">
</CFIF>
<CFIF Find("=3D",CGI.QUERY_STRING)>
    <CFSET fixedQueryString = Replace(CGI.QUERY_STRING,  "=3D",  "=" ,  "ALL")>
    <CFSET redir = 'http://www.buyhardwaresupplies.com' & CGI.PATH_INFO & '?' &  fixedQueryString & '&' &  "&equalsThreeD">
    <CFLOCATION URL="#redir#" ADDTOKEN="No">
</CFIF>
<!---search--->
<CFIF IsDefined("FORM.text_searchTerms")><!--- 
    <CFSET urlString = "http://www.google.com/search?num=100&as_sitesearch=buyhardwaresupplies.com&as_q=" & Replace(FORM.text_searchTerms," ","+","ALL")> ---><!--- 
    <CFSET urlString = "http://froogle.google.com/froogle?q=" & Replace(FORM.text_searchTerms," ","+","ALL") & "                                        +                              store%3Abuyhardwaresupplies&btnG=Search+Froogle&s"> ---><!--- 
    <CFSET urlString = "http://froogle.google.com/froogle?q=" & Replace(FORM.text_searchTerms," ","+","ALL") & "                                        +                              &authorid=96027&cdn=BuyHardwareSupplies">
    <CFSET urlString = "http://froogle.google.com/froogle?q=" & Replace(FORM.text_searchTerms," ","+","ALL") & "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++site:buyhardwaresupplies.com"> --->
    <CFSET urlString = "http://www.google.com/search?q="      & Replace(FORM.text_searchTerms," ","+","ALL") & "+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++site%3Abuyhardwaresupplies.com">
    <CFLOCATION URL="#urlString#" ADDTOKEN="No">
</CFIF>
<!---redirect bladesinc, ehardwarestore, etc--->
<CFIF FindNoCase("e:\sites\buyHardwareSupplies",PATH_TRANSLATED) GT 0 AND FindNoCase("buyhardwaresupplies.com", CGI.SERVER_NAME) EQ 0>
    <CFSET redir = 'http://www.buyhardwaresupplies.com' & #CGI.PATH_INFO# & '?' &  CGI.QUERY_STRING>
    <CFLOCATION URL="#redir#" ADDTOKEN="No">
</CFIF>
<!---force the URL to have www (and https when required), but only on live--->
<CFIF Find("buyhardwaresupplies.com", cgi.server_name) GT 0>
    <CFINCLUDE TEMPLATE="SSL.inc">
<CFELSE>
    <!---set here, since this is set in SSL.inc; needed for thankYou_content--->
    <CFSET this_protocol = "http">
</CFIF>
<CFIF debug><!---<CFOUTPUT>cookie.customerID(#cookie.customerID#)<BR></CFOUTPUT>---><!---
<DIV ALIGN="center">
<CFDUMP VAR="#SESSION#" LABEL="session">
<CFDUMP VAR="#COOKIE#" LABEL="cookie">
<CFDUMP VAR="#CLIENT#" LABEL="client"></DIV>--->
</CFIF>
<!--- See if user has identity cookie or create if none--->
<CFIF IsDefined("cookie.CUSTOMERID")><CFIF debug>st-a</CFIF><!---
    <!---check if customerID is in new database, else create new--->
    <CFSET originalCustomerID = Decrypt(cookie.CUSTOMERID, cartKey)>
    <CFQUERY NAME="q_checkForCustomerID" DATASOURCE="#dsnCart#">
        SELECT pk_customer_id
        FROM tb_customers
        WHERE pk_customer_id = #originalCustomerID#    
    </CFQUERY>    
    <CFIF q_checkForCustomerID.RecordCount NEQ 0><CFIF debug>st-b</CFIF>
        <CFSET thisCustomerID = originalCustomerID>
	<CFELSE><CFIF debug>st-c</CFIF>
        <!---overwrite the old one before setting a new one--->
        <CFCOOKIE NAME="CUSTOMERID" VALUE="" EXPIRES="NOW">
        <CF__cartSetCustomerCookie rCustomerID=""><!--- coo5 --->
        <CFSET thisCustomerID = rCustomerID>
    </CFIF>
    
    <!---if cookie does exist but session variables don't, initialize session variables; set custID in session --->
    <CFIF NOT IsDefined("SESSION.email")><CFIF debug>st-d</CFIF>
        <CFINCLUDE TEMPLATE="initializeSessionVariables.inc">
        <CFSET SESSION.custID = thisCustomerID>
    </CFIF> --->

<!---if no cookie/custID, create; initialize session variables; set custID in session --->
<CFELSE><CFIF debug>st-e</CFIF>
    <CF__cartSetCustomerCookie rCustomerID="">
    <CFINCLUDE TEMPLATE="initializeSessionVariables.inc">
    <CFSET SESSION.custID = rCustomerID>    
</CFIF>

<!---now that we have custID, put referer, userAgent in session--->



<!---if we don't have the user's referer yet, try to get it, but only if it's not internal--->
<!--- <CFIF SESSION.referer IS "">
    <CFSET thisReferer      = CGI.HTTP_REFERER>
    <CFSET isTestServer     = FindNoCase("192.168.1.50", thisReferer)>
    <CFSET isLiveServer     = FindNoCase("buyhardwaresupplies.com", thisReferer)>
    <CFSET isLiveServerTEST = FindNoCase("66.236.176.170", thisReferer)>
    <CFSET isLiveTest = isTestServer + isLiveServer + isLiveServerTEST>
    <!---if the referer is not me testing and not coming from another NP page, and not blank, then grab it--->
    <CFIF (isLiveTest EQ 0) AND (thisReferer NEQ "")>
        <CFSET SESSION.referer = thisReferer>
    </CFIF>    
</CFIF> --->


<CFIF IsDefined("URL.m")>
    <CFIF SESSION.marketing IS "">
        <CFSET SESSION.marketing = URL.m>
    </CFIF>
</CFIF>