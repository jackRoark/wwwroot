<CFSCRIPT>
    //see C:\_\currentProjects2017\aws\Signing AWS Requests with Signature Version 2
    qs00 = "Action="             & "ReceiveMessage"                                                                                                         & "&";
    //authentication parameters                                                                                                                                                      
    qs01 = "AWSAccessKeyId="     & "AKIAJJQX6KFTJ4NP4OEA"                                                                                                   & "&";
    qs02 = "SignatureMethod="    & "HmacSHA256"                                                                                                             & "&";
    qs03 = "SignatureVersion="   & "2"                                                                                                                      & "&";
    qs04 = "Timestamp="          & dateFormat(DateAdd("h", 5,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z" & "&";
    
    qs05 = "Version="            & "2012-11-05"                                                                                                             & "&";
    //specific to this action
    qs06 = "MaxNumberOfMessages=" & "10"                                                                                                                         ; 


    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06;
    signature0 = "GET" & chr(10) & "sqs.us-east-1.amazonaws.com" & chr(10) & "/910127546586/qn_priceChanges/" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "vsXS1fM1ccFv6ubbKmxPdx1YNqb4E2ZyNjqz4Gxv";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>
<CFHTTP URL="https://sqs.us-east-1.amazonaws.com/910127546586/qn_priceChanges/?#queryString#&Signature=#signature#" result="CFHTTP_SQSmessages">
<CFSET thisXMLmessagesReceived = CFHTTP_SQSmessages.FileContent>
<CFSET thisXMLmessagesReceived_parsed = decodeFromURL(XmlParse(thisXMLmessagesReceived))>
<CFDUMP VAR="#thisXMLmessagesReceived_parsed#"></CFDUMP>

<CFIF StructKeyExists(thisXMLmessagesReceived_parsed,"MessageId")><!--- 
    <CFSET thisRoot       = thisXMLOrders_parsed.ListOrdersByNextTokenResponse.ListOrdersByNextTokenResult.Orders>  
    <CFSET thisRootResult = thisXMLOrders_parsed.ListOrdersByNextTokenResponse.ListOrdersByNextTokenResult> --->
    watchTV <CFOUTPUT>#MessageId#</CFOUTPUT>
<CFELSE><!--- 
    <CFSET thisRoot       = thisXMLOrders_parsed.ListOrdersResponse.ListOrdersResult.Orders>
    <CFSET thisRootResult = thisXMLOrders_parsed.ListOrdersResponse.ListOrdersResult>    --->
    nope
</CFIF>

<!--- for writing only: --->
<CFSET nowDate_fileReceived = DateFormat(Now(),"yymmdd")>
<CFSET nowTime_fileReceived = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath_messages = "Z:\xmlReceived\" & nowDate_fileReceived & "_"  & nowTime_fileReceived & "_" & "SQSmessages.xml">
<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath_messages#" OUTPUT="#thisXMLmessagesReceived#" ADDNEWLINE="yes">





<CFFILE ACTION = "read" file = "z:\xmlReceived\171105_105247_SQSmessages_notParsed.xml" VARIABLE="thisDownloadFile"> 

<CFSET thisXMLreceived_parsed = xmlParse(thisDownloadFile)>

<CFIF StructKeyExists(thisXMLreceived_parsed.ReceiveMessageResponse.ReceiveMessageResult.Message, "MessageID")>
    watchTV <CFOUTPUT>#thisXMLreceived_parsed.ReceiveMessageResponse.ReceiveMessageResult.Message.MessageID.xmlText#</CFOUTPUT>
<CFELSE>
    nope
</CFIF>    
