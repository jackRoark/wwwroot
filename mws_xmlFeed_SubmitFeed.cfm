<!--- ==========================================================================

   Template:     mws_xmlFeed_SubmitFeed.cfm
     Author:     Tony Bilbao (tony@tonybilbao.com) 
    Project:     amz 2.0
       Date:     1/22/17 10:39A Sunday

Description:    
                 
      Notes:      


=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath = "Z:\xmlReceived\" & now_date & "_"  & now_time & "_" & "GetFeedSubmissionList.xml">

<CFSCRIPT>
    qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"                                                                                                      & "&";
    qs01 = "Action="             & "GetFeedSubmissionList"                                                                                                     & "&";
    qs02 = "Merchant="           & "A25J4B89MDHH0E"                                                                                                            & "&";
    qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"                                                                                                             & "&";
    qs04 = "SignatureVersion="   & "2"                                                                                                                         & "&";
    qs06 = "Timestamp="          & dateFormat(DateAdd("h",  5,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z"   & "&";
    qs07 = "Version="            & "2009-01-01"                                                                                                                & "&";
    qs05 = "SignatureMethod="    & "HmacSHA256"                                                                                                                & "&";
    //last qsxx above should not contain a trailing "&"--or should it?
    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07;
    signature0 = "GET" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>             

<CFSAVECONTENT VARIABLE="thisXML"><?xml version="1.0" encoding="iso-8859-1" ?>
    <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
        <Header>
            <DocumentVersion>1.01</DocumentVersion>
            <MerchantIdentifier>#this.merchantID#</MerchantIdentifier>
        </Header>
        <MessageType>Price</MessageType>
        <Message>
            <MessageID>1</MessageID>
            <Price>
                <SKU>#arguments.sku#</SKU>
                <StandardPrice currency="USD">#NumberFormat(arguments.price, "_.__")#</StandardPrice>
            </Price>
        </Message>
    </AmazonEnvelope>
</CFSAVECONTENT>

<CFHTTP URL="https://mws.amazonservices.com/?#queryString#&Signature=#signature#" METHOD="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">
    <CFHTTPPARAM TYPE="body"   NAME="FeedContent"  VALUE="body">
    <CFHTTPPARAM TYPE="header" NAME="Content-MD5"  VALUE="#ToBase64(BinaryDecode(Hash(prodXML),'hex'))#">
</CFHTTP>
<TABLE border=1>
    <TR>
        <TD>        
            <PRE>
                <CFOUTPUT>#CFHTTP.FileContent#</CFOUTPUT>
            </PRE></TD>
        <TD>        
            <PRE>   
                <CFDUMP VAR="#CFHTTP.FileContent#"></CFDUMP>
            </PRE></TD>
    </TR>
</TABLE>
<CFSET xmlParsed = XMLParse(CFHTTP.FileContent)>
<CFDUMP VAR="#xmlParsed#"></CFDUMP>

<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath#" OUTPUT="#var_xmlReceived#" ADDNEWLINE="yes">

<!--- (4) GetFeedSubmissionResult
HTTP POST
POST /?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=GetFeedSubmissionList
  &Merchant=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=2017-01-21T22%3A06%3A25Z
  &Version=2009-01-01
  &Signature=z0Y4hQ5x6JtqVHWzI56s5e3hZ%2BbwiFPYUGNU2%2BUzvmA%3D
  &SignatureMethod=HmacSHA256 HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml


String to sign
POST
mws.amazonservices.com
/
AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ&Action=GetFeedSubmissionList&MWSAuthToken=ATVPDKIKX0DER&Merchant=A25J4B89MDHH0E&SignatureMethod=HmacSHA256&SignatureVersion=2&Timestamp=2017-01-21T22%3A06%3A25Z&Version=2009-01-01
SHA 256 HMAC  cf4638850e71e89b6a5475b3239eace5ede167e6f08853d8506354dbe533be60
Base64 HMAC z0Y4hQ5x6JtqVHWzI56s5e3hZ+bwiFPYUGNU2+UzvmA=
 --->


<!--- (3) NextToken
HTTP POST

POST /Orders/2013-09-01?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=ListOrdersByNextToken
  &SellerId=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=2017-01-20T09%3A28%3A27Z
  &Version=2013-09-01
  &Signature=%2BXxaLUl%2FHfPsnax%2BIkwN7AgKGT%2BuQZ5Zfp%2Bh6%2Febqnk%3D
  &SignatureMethod=HmacSHA256
  &NextToken=0nrBFp6VH0WaJqJYLDm0ZIfVkJJPpovR3S%2FveWJ2n9EpAbnWxR0JU5BLmEhpbZErqBXdLk4iogwM3B3rhUPcuTz%2BptdMizsATkchAQV11CTxGuHV9xc%2FFiJ0wMvlylZkWQWPqGlbsnPFsZtrK%2FGz4LNd6vSJt80YiIOqdZIfk341ZUssXEbCmLuZIF9n45mtnrZ4AbBdBTeicp5jJPQPcgCy5%2FGuGI4OLzyB960RsbIZEWUDFvtT5zCB7h%2BtTslzloFKpnslzMa7pXqlMBHstrCXSaG7w7Y22ZC4fGUFmXZk2azcFx%2BlU0cPwmPe3XRJAYi8wcR8BAN5w3xUdzz3BgPazVAPprUVmcoi1HxBtXhm%2BzLRbZiM4i4UewxEpDNUpQXTOMnNiMkHSkHGPujbyVb7OJSfTez96v1KmGfj8oKz8rLPPODPLayKPUWM6vqZxhlcDuLt9h1%2Bjen8O6prihefuLmd0xmg%2BJ1TUmu1A6g%3D HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)


String to sign

POST
mws.amazonservices.com
/Orders/2013-09-01
AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ&Action=ListOrdersByNextToken&MWSAuthToken=ATVPDKIKX0DER&NextToken=0nrBFp6VH0WaJqJYLDm0ZIfVkJJPpovR3S%2FveWJ2n9EpAbnWxR0JU5BLmEhpbZErqBXdLk4iogwM3B3rhUPcuTz%2BptdMizsATkchAQV11CTxGuHV9xc%2FFiJ0wMvlylZkWQWPqGlbsnPFsZtrK%2FGz4LNd6vSJt80YiIOqdZIfk341ZUssXEbCmLuZIF9n45mtnrZ4AbBdBTeicp5jJPQPcgCy5%2FGuGI4OLzyB960RsbIZEWUDFvtT5zCB7h%2BtTslzloFKpnslzMa7pXqlMBHstrCXSaG7w7Y22ZC4fGUFmXZk2azcFx%2BlU0cPwmPe3XRJAYi8wcR8BAN5w3xUdzz3BgPazVAPprUVmcoi1HxBtXhm%2BzLRbZiM4i4UewxEpDNUpQXTOMnNiMkHSkHGPujbyVb7OJSfTez96v1KmGfj8oKz8rLPPODPLayKPUWM6vqZxhlcDuLt9h1%2Bjen8O6prihefuLmd0xmg%2BJ1TUmu1A6g%3D&SellerId=A25J4B89MDHH0E&SignatureMethod=HmacSHA256&SignatureVersion=2&Timestamp=2017-01-20T09%3A28%3A27Z&Version=2013-09-01
 --->


<!--- (1) with just CreatedAfter
from Amazon MWS Scratchpad:


HTTP POST:

POST /Orders/2013-09-01?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
            &Action=ListOrders
            &SellerId=A25J4B89MDHH0E
            &MWSAuthToken=ATVPDKIKX0DER
            &SignatureVersion=2
            &Timestamp=2017-01-05T21%3A04%3A18Z
            &Version=2013-09-01
  &Signature=PD00%2BuR4rSxBE5E1w09o%2FANyyLLqIPd%2FlE4874UxQmQ%3D
            &SignatureMethod=HmacSHA256
            &CreatedAfter=2016-11-01T04%3A00%3A00Z
            &MarketplaceId.Id.1=ATVPDKIKX0DER HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml


String to sign

POST
mws.amazonservices.com
/Orders/2013-09-01
AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ&Action=ListOrders&CreatedAfter=2016-11-01T04%3A00%3A00Z&MWSAuthToken=ATVPDKIKX0DER&MarketplaceId.Id.1=ATVPDKIKX0DER&SellerId=A25J4B89MDHH0E&SignatureMethod=HmacSHA256&SignatureVersion=2&Timestamp=2017-01-05T21%3A04%3A18Z&Version=2013-09-01

SHA 256 HMAC 3c3d34fae478ad2c41139135c34f68fc0372c8b2ea20f77f944e3cef85314264
 Base64 HMAC PD00+uR4rSxBE5E1w09o/ANyyLLqIPd/lE4874UxQmQ=
--->

<!--- (2) with MaxResultsPerPage added:

POST /Orders/2013-09-01?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=ListOrders
  &SellerId=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=2017-01-19T17%3A13%3A52Z
  &Version=2013-09-01
  &Signature=nXQrVD6T5kRTsUMoROKrBePW%2Bzk5j8jQB%2B66WQx0ayw%3D
  &SignatureMethod=HmacSHA256
  &CreatedAfter=1999-01-11T05%3A00%3A00Z
  &MarketplaceId.Id.1=ATVPDKIKX0DER
  &MaxResultsPerPage=30 HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml
 --->