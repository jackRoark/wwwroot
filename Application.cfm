<!--- ==========================================================================

Template:           Application.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:               7/6/2004

Description:

Notes:

=========================================================================== --->
<!---if log out--->
<CFIF IsDefined("URL.logout")>
    <CFAPPLICATION NAME="bhs" CLIENTMANAGEMENT="Yes" SESSIONMANAGEMENT="Yes" SETCLIENTCOOKIES="no" SESSIONTIMEOUT="#CreateTimeSpan(0,  0,  0,  0)#">
<CFELSE>
    <CFAPPLICATION NAME="bhs" CLIENTMANAGEMENT="Yes" SESSIONMANAGEMENT="Yes" SETCLIENTCOOKIES="yes" SESSIONTIMEOUT="#CreateTimeSpan(0,  0,  20,  0)#">
</CFIF>

<CFSET application.bhs_inventory1   = "dsn_bhsInventory1">
<CFSET application.bhs_inventory1_AMZ = "bhs_inventory1_AMZ">
<CFSET application.bhs_cart1        = "dsn_bhsCart1">
<CFSET application.np2003cart1      = "bhs_cart1">
<CFSET application.bhsMarketing1    = "bhs_marketing1"><!---  --->
<CFSET application.bhsOrderInfo1    = "dsn_bhsOrderInfo1"><!---
<CFSET application.IP_2528massAve   = "24.128.48.238"> ---><!---
<CFSET application.IP_2528massAve   = "10.1.10.12"> ---><!---
<CFSET application.IP_condo         = "98.203.59.105"> ---><!---
<CFSET application.IP_condo         = "174.48.144.52"> ---><!--- now match this in cfadmin on t06 ---><!---
<CFSET application.mamsIP           = "10.1.10.162"> ---><!--- also server --->
<!--- <CFSET application.mamsIP           = "174.61.55.179">  ---><!---also server --->
<CFSET application.mamsIP           = "76.108.19.186"><!---8/12/21 8:23A Thursday---> 
<CFSET application.opasIPatt        = "104.48.216.232"><!--- att ---><!--- 
<CFSET application.opasIPcomcast    = "71.229.98.140"> ---><!--- comcast --->
<CFSET application.opasIPcomcast    = "70.255.103.193"><!--- comcast ---><!--- 
<CFSET application.myCurrentIP      = "50.140.204.23"> ---><!--- 
<CFSET application.myCurrentIP      = "66.176.96.203">
<CFSET application.myCurrentIP      = "172.11.243.197"> --->

<CFSET application.myCurrentIP_opera   = "107.167.108.185">
<!--- 
on \\HALLOWEEN08 only?
107.167.108.185     8/05/17 3:38P Saturday
107.167.108.172     8/05/17 3:52P Saturday
107.167.108.74      8/05/17 3:53P Saturday
107.167.104.143     8/13/17 2:33P Sunday
107.167.108.182     8/18/17 2:51P Friday
107.167.109.164     8/21/17 2:38P Monday
107.167.109.92      8/29/17 4:33P Tuesday 
107.167.109.166     
107.167.109.93      11/22/17 6:02A Wednesday
107.167.109.165     11/28/17 1:46A Tuesday
107.167.108.185     12/07/17 3:22P Thursday

 ---><!--- 
<CFSET application.myCurrentIP_att     = "172.11.243.197"> --->
<CFSET application.myCurrentIP_att     = "71.150.164.208"><!--- fiber 7/03/20 9:20A Friday --->
<!--- 
172.11.243.197      8/05/17 3:22P Saturday      
 --->
<CFSET application.myCurrentIP_comcast = "65.34.200.251">
<CFSET application.vm                  = "52.226.68.22">
<!--- 
66.176.112.135      8/05/17 3:12P Saturday
65.34.163.186       8/12/17 5:17P Saturday
65.34.200.251       11/18/17 5:42A Saturday
 --->



<!---
<CFSET application.lockUser         = "noOne">
<CFSET application.lockNumber       = "50007432"> --->


<CFPARAM NAME="application.tonysSKU" DEFAULT="1111">
<CFPARAM NAME="application.gloriasSKU" DEFAULT="2222">
<CFPARAM NAME="application.mamsSKU" DEFAULT="2222">
<CFPARAM NAME="application.hopesSKU" DEFAULT="2222">
<CFPARAM NAME="application.lalasSKU" DEFAULT="2222">
<CFPARAM NAME="application.jessikasSKU" DEFAULT="333">
<CFPARAM NAME="application.rosasSKU" DEFAULT="444">

<CFPARAM NAME="application.tonysOrderNumber" DEFAULT="1111">
<CFPARAM NAME="application.laurensOrderNumber" DEFAULT="3333">
<CFPARAM NAME="application.jessikasOrderNumber" DEFAULT="6666">
<CFPARAM NAME="application.rosasOrderNumber" DEFAULT="7777">
<CFPARAM NAME="application.donnasOrderNumber" DEFAULT="888">
<!---
<CFPARAM NAME="application.shippingStandard_flat" DEFAULT="6.95">
<CFPARAM NAME="application.shippingStandard_lb" DEFAULT="0.69">
<CFPARAM NAME="application.shippingExpedited_flat" DEFAULT="16.95">
<CFPARAM NAME="application.shippingExpedited_lb" DEFAULT="1.79">
<CFPARAM NAME="application.shippingAKHI_flat" DEFAULT="79.95">
<CFPARAM NAME="application.shippingAKHI_lb" DEFAULT="9.95"> --->
<CFPARAM NAME="application.shippingStandard_flat" DEFAULT="9.95">
<CFPARAM NAME="application.shippingStandard_lb" DEFAULT="0.89">
<CFPARAM NAME="application.shippingExpedited_flat" DEFAULT="19.95">
<CFPARAM NAME="application.shippingExpedited_lb" DEFAULT="1.99">
<CFPARAM NAME="application.shippingAKHI_flat" DEFAULT="89.95">
<CFPARAM NAME="application.shippingAKHI_lb" DEFAULT="19.95">

<CFPARAM NAME="application.nextWeeksWOFdueDate" DEFAULT="2/24/09">

<CFIF IsDefined("cookie.laurensCookie")>
    <CFSET browserNumber = 2>
<CFELSEIF IsDefined("cookie.donnasCookie")>
    <CFSET browserNumber = "3">
<CFELSEIF IsDefined("cookie.emilysCookie")>
    <CFSET browserNumber = "4">
<CFELSE>
    <CFSET browserNumber = "">
</CFIF>

<CFSWITCH EXPRESSION="#CGI.HTTP_USER_AGENT##browserNumber#">
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 7.0; Windows NT 5.1; .NET CLR 1.0.3705; .NET CLR 1.1.4322; Media Center PC 3.1; .NET CLR 2.0.50727; `.NET CLR 3.0.04506.30)">
        <CFSET thisUser = "Tony">
        <CFSET dontUseSKU1 = application.mamsSKU>
        <CFSET dontUseSKU2 = application.hopesSKU>
    </CFCASE>
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.0; .NET CLR 1.1.4322)">
        <CFSET thisUser = "Gloria">
        <CFSET dontUseSKU1 = application.tonysSKU>
        <CFSET dontUseSKU2 = application.hopesSKU>
    </CFCASE><!---
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 7.0; Windows NT 6.0; SLCC1; .NET CLR 2.0.50727; .NET CLR 3.0.04506)">
        <CFSET thisUser = "Emily">
        <CFSET dontUseSKU1 = application.tonysSKU>
        <CFSET dontUseSKU2 = application.mamsSKU>
    </CFCASE> --->
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 7.0; Windows NT 6.0; SLCC1; .NET CLR 2.0.50727; .NET CLR 3.0.04506)">
        <CFSET thisUser = "Luna">
        <CFSET dontUseSKU1 = application.tonysSKU>
        <CFSET dontUseSKU2 = application.mamsSKU>
    </CFCASE>
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.0)2">
        <CFSET thisUser = "Donna">
        <CFSET dontUseSKU1 = application.tonysSKU>
        <CFSET dontUseSKU2 = application.mamsSKU>
    </CFCASE>
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.0)3">
        <CFSET thisUser = "Lala">
        <CFSET dontUseSKU1 = application.tonysSKU>
        <CFSET dontUseSKU2 = application.mamsSKU>
    </CFCASE>
    <CFCASE VALUE="Mozilla/4.0 (compatible; MSIE 7.0; Windows NT 5.1; iebar)">
        <CFSET thisUser = "Rosa">
        <CFSET dontUseSKU1 = application.tonysSKU>
        <CFSET dontUseSKU2 = application.mamsSKU>
    </CFCASE>
    <CFDEFAULTCASE>
        <CFSET thisUser = "none">
        <CFSET dontUseSKU1 = "11111">
        <CFSET dontUseSKU2 = "22222">
    </CFDEFAULTCASE>
</CFSWITCH>

        <CFSET dontUseSKU1 = "11111">
<!--- lock order number --->


<CFIF CGI.REMOTE_ADDR NEQ application.myCurrentIP_att
  AND CGI.REMOTE_ADDR NEQ application.myCurrentIP_opera
    <!---  AND CGI.REMOTE_ADDR NEQ application.myCurrentIP_comcast AND CGI.REMOTE_ADDR NEQ application.mamsIP --->>
    <CFERROR TYPE="EXCEPTION" TEMPLATE="error.cfm" EXCEPTION="any">
    <CFERROR TYPE="request" TEMPLATE="error_request.cfm" EXCEPTION="any">
    <!---1:<cfdump var="#CGI.REMOTE_ADDR#"> 
    <CFLOCATION URL="http://a.com" ADDTOKEN="No"> --->
<CFELSE>
    <!---2:<cfdump var="#CGI.REMOTE_ADDR#"> ---><!--- 
        <CFLOCATION URL="http://a.com" ADDTOKEN="No"> --->
</CFIF>

<cfset debug = 321 />

<!---used in getImage--->
<CFSET thisPath = GetBaseTemplatePath()>
<CFSET thisPathNoFile = GetDirectoryFromPath(thisPath)>
<CFSET application.webrootPhysicalPath = thisPathNoFile>
<!---to be able to turn of caching all at once--->
<CFSET application.cacheQueries = "#CreateTimeSpan(0, 0, 0, 0)#">

<!---cart.ini here as well for when variables in it are called from templates other than custom tags --->
<CFINCLUDE TEMPLATE = "cartINI.cfm">

<!---for turning on and off debug code throughout--->
<CFSET APPLICATION.debug = false><!---but don't turn off here, turn off below--->

<!---but only turn on when it's me looking at live or test (for 192.168.1.70 or application.IP_2528massAve) --->
<CFIF CGI.REMOTE_ADDR EQ application.myCurrentIP_att OR CGI.REMOTE_ADDR EQ application.myCurrentIP_comcast<!---  OR CGI.REMOTE_ADDR EQ "798.254.229.1" --->>
    <CFSET VARIABLES.debug = false>
    <!---if debugging, automatically go to test mode--->
    <CFIF debug>
        <CFSET VARIABLES.testRequest = "TRUE">
        <DIV ALIGN="center" STYLE="color:red;font-weight:bold"><CFOUTPUT>#VARIABLES.testRequest#</CFOUTPUT></DIV>
    </CFIF>
</CFIF>

<!--- for admin 2.0 login --->
<CFPARAM NAME="APPLICATION.gloria" DEFAULT="1941">
<CFPARAM NAME="APPLICATION.tillie" DEFAULT="1967">
<CFPARAM NAME="APPLICATION.harper" DEFAULT="1988">
<!--- why the fuck is this happening? >>because if nothing is returned in the query, then nothing is assigned (empty string) --->
<CFIF APPLICATION.gloria EQ "">
    <CFSET APPLICATION.gloria = 1942>
</CFIF>
<CFIF APPLICATION.tillie EQ "">
    <CFSET APPLICATION.tillie = 1968>
</CFIF>
<CFIF APPLICATION.harper EQ "">
    <CFSET APPLICATION.harper = 1989>
</CFIF>
<!--- it's ok to do it like this because you add your own query SKU the query returns your SKU (duh) --->
<CFSET APPLICATION.otherPeoplesSKUs = "#APPLICATION.gloria#, #APPLICATION.tillie#, #APPLICATION.harper#">