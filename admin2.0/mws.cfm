
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath = "Z:\xmlReceived\" & now_date & "_"  & now_time & "_" & "ListOrders.xml">


<cfscript>
  queryString = "AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ&Action=ListOrders&SellerId=A25J4B89MDHH0E&SignatureMethod=HmacSHA256&SignatureVersion=2&Timestamp=#dateFormat(DateAdd("h",5,now()), 'yyyy-mm-dd')#T#encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss'))#Z&Version=2013-09-01&MarketplaceId.Id.1=ATVPDKIKX0DER&CreatedAfter=2016-11-01T04%3A00%3A00Z&CreatedBefore=2017-01-01T05%3A00%3A00Z";
 
  signature0 = "GET" & chr(10) & "mws.amazonservices.com" & chr(10) & "/Orders/2013-09-01" & chr(10) & listSort(queryString, "text", "asc", "&");
 
  signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N", "HmacSHA256", "UTF-8"), "hex")));
</cfscript>
<cfhttp url="https://mws.amazonservices.com/Orders/2013-09-01?#queryString#&Signature=#signature#" />
<!--- <cfdump var="#CFHTTP.FileContent#" />    --->
<CFSET var_xmlReceived = CFHTTP.FileContent><!--- 
<CFSET fileReceived = XMLParse(FORM.XML)> --->
<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath#" OUTPUT="#var_xmlReceived#" ADDNEWLINE="yes">
<!--- 
POST /Orders/2013-09-01
?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=ListOrders
  &SellerId=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=2017-01-05T08%3A55%3A01Z
  &Version=2013-09-01
  &Signature=ZVkDRKHU76AnPM2SEcze8QUp9qldOATk9W4bEkDb0BE%3D
  &SignatureMethod=HmacSHA256
  &CreatedAfter=2016-08-01T04%3A00%3A00Z
  &CreatedBefore=2017-01-01T05%3A00%3A00Z
  &MarketplaceId.Id.1=ATVPDKIKX0DER HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml

 --->

<!--- 
<cfscript>
  queryString = "AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=ListOrders
  &SellerId=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=#dateFormat(now(),'yyyy-mm-dd')#T#encodeForURL(timeFormat(now(),'HH:mm:ss'))#Z
  &Version=2013-09-01
  &Signature=ZVkDRKHU76AnPM2SEcze8QUp9qldOATk9W4bEkDb0BE%3D
  &SignatureMethod=HmacSHA256
  &CreatedAfter=2016-08-01T04%3A00%3A00Z
  &CreatedBefore=2017-01-01T05%3A00%3A00Z
  &MarketplaceId.Id.1=ATVPDKIKX0DER HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml
</cfscript> --->