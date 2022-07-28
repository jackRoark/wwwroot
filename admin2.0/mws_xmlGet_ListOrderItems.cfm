<!--- ==========================================================================

  Template:     mws_xmlGet_ListOrderItems.cfm 
    Author:     Tony Bilbao (tony@tonybilbao.com) 
   Project:     amz 2.0
      Date:     1/17/17 3:35P Tuesday 

Description:    the ITEMs of the orders gotten with ListOrders (mws_xmlGet_ListOrders.cfm)
                
      Notes:    ACTUALLY, this's gotta be inside the orders loop, because
                it's not possible to get all items of all orders, instead, 
                just by each order using the order id (right?)
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath = "Z:\xmlReceived\" & now_date & "_"  & now_time & "_" & "ListOrderItems.xml">

<CFSCRIPT>
    qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"                                                                                                    & "&";
    qs01 = "Action="             & "ListOrderItems"                                                                                                          & "&";
    qs02 = "SellerId="           & "A25J4B89MDHH0E"                                                                                                          & "&";
    qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"                                                                                                           & "&";
    qs04 = "SignatureVersion="   & "2"                                                                                                                       & "&";
    qs05 = "SignatureMethod="    & "HmacSHA256"                                                                                                              & "&";
    qs06 = "Timestamp="          & dateFormat(DateAdd("h",  5,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z" & "&";
    qs07 = "Version="            & "2013-09-01"                                                                                                              & "&";
    qs08 = "MarketplaceId.Id.1=" & "ATVPDKIKX0DER"                                                                                                           & "&";
    qs09 = "CreatedAfter="       & dateFormat(DateAdd("d",-90,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z" & "&";
    qs10 = "AmazonOrderId="      & "102-3552664-0836249"                                                                                                    & "&";

    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07 & qs10;// & qs08 & qs09;

    signature0 = "GET" & chr(10) & "mws.amazonservices.com" & chr(10) & "/Orders/2013-09-01" & chr(10) & listSort(queryString, "text", "asc", "&");

    secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";

    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));

</CFSCRIPT>             

<CFHTTP URL="https://mws.amazonservices.com/Orders/2013-09-01?#queryString#&Signature=#signature#" /><!--- 
<cfdump var="#CFHTTP.FileContent#" /><CFEXIT />    --->
<CFSET var_xmlReceived = CFHTTP.FileContent><!--- 
<CFSET fileReceived = XMLParse(FORM.XML)> --->
<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath#" OUTPUT="#var_xmlReceived#" ADDNEWLINE="yes">
<CFOUTPUT>#fileName_prefixedMitPath#</CFOUTPUT> was written!
<!--- 
from Amazon MWS Scratchpad:


HTTP POST:

POST /Orders/2013-09-01?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=ListOrderItems
  &SellerId=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=2017-01-17T20%3A39%3A50Z
  &Version=2013-09-01
  &Signature=MSPbIqZnCMhCAAn5H4RjMzNE1FO3%2BXx9FugI3dXpKrQ%3D
  &SignatureMethod=HmacSHA256
  &AmazonOrderId=115-5070924-4177000 HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml


String to sign

POST
mws.amazonservices.com
/Orders/2013-09-01
AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ&Action=ListOrderItems&AmazonOrderId=115-5070924-4177000&MWSAuthToken=ATVPDKIKX0DER&SellerId=A25J4B89MDHH0E&SignatureMethod=HmacSHA256&SignatureVersion=2&Timestamp=2017-01-17T20%3A39%3A50Z&Version=2013-09-01


SHA 256 HMAC    3123db22a66708c8420009f91f8463333344d453b7f97c7d16e808ddd5e92ab4
Base64 HMAC MSPbIqZnCMhCAAn5H4RjMzNE1FO3+Xx9FugI3dXpKrQ=

--->