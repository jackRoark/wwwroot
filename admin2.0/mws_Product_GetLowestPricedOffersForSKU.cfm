<!--- ==========================================================================

  Template:     .cfm
    Author:     Tony Bilbao (tony@tonybilbao.com) 
   Project:     amz 2.0
      Date:     8/12/17 5:09P Saturday

Description:    get  , parse, tablefy, biz logic and feed back to mws the new
                prices based on competitors current listings

                
      Notes:    

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "5400">
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="SESSION.quota_counterListOrders"     TYPE="string" DEFAULT=0>
<CFPARAM NAME="SESSION.quota_counterListOrderItems" TYPE="string" DEFAULT=0>
<CFPARAM NAME="SESSION.quota_lastTimeUsed"          TYPE="string" DEFAULT="#DateAdd("d",-1,now())#">
before anything is called:<BR>
<!--- reset counters if it's been over 12 min since last used. see "bhs 2.0 column headers tb_detail3 - throttling" --->
<CFIF DateDiff("n", SESSION.quota_lastTimeUsed, Now()) GT 12>
    <CFSET SESSION.quota_counterListOrders     = 0>
    <CFSET SESSION.quota_counterListOrderItems = 0> 
    counters reset: <CFOUTPUT>#DateDiff("n", SESSION.quota_lastTimeUsed, Now())#</CFOUTPUT> is greater than 12 (more than 12 minutes have passed<BR>
<CFELSE>
    counters NOT reset: only <CFOUTPUT>#DateDiff("n", SESSION.quota_lastTimeUsed, Now())#</CFOUTPUT> minutes have passed<BR>
</CFIF>




<CFQUERY NAME="q_10atATime" DATASOURCE="#application.bhs_inventory1#">
    SELECT TOP 500 [seller-sku] AS thisSKUalias
    FROM tb__GET_MERCHANT_LISTINGS_ALL_DATA_ 
    --WHERE [seller-sku] = 'B6RCILQN79'
    WHERE [SELLER-SKU] NOT IN(
        SELECT VC_SKUALIAS
        FROM TB_PRICESAMZ
    )
    --ORDER BY asin1
</CFQUERY>

<CFSET thisStartRow = 1>
<CFOUTPUT QUERY="q_10atATime">
    <CFSET thisEndRow = thisStartRow + 9>
    <PRE>now doing #thisStartRow# - #thisEndRow# of the query
    <CFLOOP QUERY="q_10atATime" STARTROW="#thisStartRow#" ENDROW="#thisEndRow#">
        #thisSKUalias# #CurrentRow#th of the query results
        <CFSCRIPT>
            apiType = "Products"  ;
            apiDate = "2011-10-01";
            its5or4 = GetTimeZoneInfo().utcHourOffset;
            qs00 = "AWSAccessKeyId="   & "AKIAIJFMETC37FW2CKIQ"                                                                                                   & "&";
            qs01 = "Action="           & "GetLowestPricedOffersForSKU"                                                                                            & "&";
            qs02 = "SellerId="         & "A25J4B89MDHH0E"                                                                                                         & "&";
            qs03 = "MWSAuthToken="     & "ATVPDKIKX0DER"                                                                                                          & "&";
            qs04 = "SignatureVersion=" & "2"                                                                                                                      & "&";
            qs05 = "SignatureMethod="  & "HmacSHA256"                                                                                                             & "&";
            qs06 = "Timestamp="        & dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z" & "&";
            qs07 = "Version="          & "2011-10-01"                                                                                                             & "&"; 
            qs08 = "MarketplaceId="    & "ATVPDKIKX0DER"                                                                                                          & "&";    
            qs09 = "SellerSKU="        & thisSKUalias                                                                                                             & "&";
            qs10 = "ItemCondition="    & "New"                                                                                                                         ;

            queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07 & qs08 & qs09 & qs10;
            signature0 = "GET" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & apiType & "/" & apiDate & chr(10) & listSort(queryString, "text", "asc", "&");
            secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
            signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
        </CFSCRIPT>
        <CFSET url_http = "https://mws.amazonservices.com/" & apiType & "/" & apiDate>
        <CFHTTP URL="#url_http#?#queryString#&Signature=#signature#" result="CFHTTP_results">
        <CFSET SESSION.quota_lastTimeUsed = Now()>    
        <CFSET SESSION.quota_counterListOrders ++>    
        <CFSET var_xmlReceived_raw = CFHTTP_results.FileContent>
                <!--- for writing only: ---><!--- 
                <CFSET nowDate_items  = DateFormat(Now(),"yymmdd")>
                <CFSET nowTime_items  = TimeFormat(Now(),"HHMMSS")>
                <CFSET nowMilli_items = NumberFormat(TimeFormat(Now(), "l"),"000")>
                <CFSET fileName_prefixedMitPath_items = "Z:\xmlReceived\" & nowDate_items & "_"  & nowTime_items & "_"  & nowMilli_items & "_" & "GetLowestPricedOffersForSKU_" & thisSKUalias & ".xml">
                <CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath_items#" OUTPUT="#var_xmlReceived_raw#" ADDNEWLINE="yes"> --->
        <CFSET thisXMLreceived_parsed = XmlParse(var_xmlReceived_raw)><!--- 
        <CFDUMP VAR="#thisXMLreceived_parsed#" EXPAND="false" label="thisLabel"></CFDUMP>
        <button onclick="$('td').show();">show all the fucking TDs</button> --->
        <CFINCLUDE TEMPLATE="mws_Product_GetLowestPricedOffersForSKU_offers.inc">
    </CFLOOP>

    <!--- this should be in the loop above, more precisely, but fuckit --->
    <CFIF CurrentRow * 10 GTE RecordCount>
        CurrentRow (#CurrentRow#) * 10 GTE RecordCount (#RecordCount#) thisEndRow (#thisEndRow#) so exiting<CFEXIT>
    </CFIF>    
    wait 2 seconds, then do 10 more. (instead of 5 every second)
    this row was CurrentRow ##:#CurrentRow# (now is #Now()#)
    <CFFLUSH>                  
    <CFSCRIPT>sleep(2001);</CFSCRIPT>
    <CFSET thisStartRow = thisStartRow + 10>
    now (after sleeping 2001 miliseconds) is #Now()#
    <HR>
</CFOUTPUT>

            