<CFSCRIPT>
    qs01 = "Action="             & "ListQueues"                                                                                                            & "&";
                                               
    qs00 = "AWSAccessKeyId="     & "AKIAJJQX6KFTJ4NP4OEA"                                                                                                  & "&";
    qs05 = "SignatureMethod="    & "HmacSHA256"                                                                                                            & "&";
    qs04 = "SignatureVersion="   & "2"                                                                                                                     & "&";
    qs06 = "Timestamp="          & dateFormat(DateAdd("h",5,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z" & "&";
   
    qs07 = "Version="            & "2012-11-05"                                                                                                                 ; 


    queryString = qs00 & qs01 & qs04 & qs05 & qs06 & qs07;
    signature0 = "GET" & chr(10) & "sqs.us-east-1.amazonaws.com" & chr(10) & "/" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "vsXS1fM1ccFv6ubbKmxPdx1YNqb4E2ZyNjqz4Gxv";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>
<CFHTTP URL="https://sqs.us-east-1.amazonaws.com?#queryString#&Signature=#signature#" result="CFHTTP_orders">
<CFSET var_xmlOrdersReceived = CFHTTP_orders.FileContent>
<CFDUMP VAR="#var_xmlOrdersReceived#"></CFDUMP>
<CFSET thisXMLOrders_parsed = XmlParse(var_xmlOrdersReceived)>
<CFDUMP VAR="#thisXMLOrders_parsed#"></CFDUMP><CFEXIT>





<!--- for writing only: ---><!--- 
<CFSET nowDate_orders = DateFormat(Now(),"yymmdd")>
<CFSET nowTime_orders = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath_orders = "Z:\xmlReceived\" & nowDate_orders & "_"  & nowTime_orders & "_" & "ListOrders.xml">
<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath_orders#" OUTPUT="#var_xmlOrdersReceived#" ADDNEWLINE="yes"> --->

<!--- 
<CFSET thisXMLOrders_parsed = XmlParse(var_xmlOrdersReceived)>
<CFIF IsDefined("URL.thisNextToken")>
    <CFSET thisRoot       = thisXMLOrders_parsed.ListOrdersByNextTokenResponse.ListOrdersByNextTokenResult.Orders>
    <CFSET thisRootResult = thisXMLOrders_parsed.ListOrdersByNextTokenResponse.ListOrdersByNextTokenResult>
<CFELSE>
    <CFSET thisRoot       = thisXMLOrders_parsed.ListOrdersResponse.ListOrdersResult.Orders>
    <CFSET thisRootResult = thisXMLOrders_parsed.ListOrdersResponse.ListOrdersResult>   
</CFIF>     --->