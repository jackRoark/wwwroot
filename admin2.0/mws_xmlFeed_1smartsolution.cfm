
<cfset signStr2 = "Action=SubmitFeed&FeedType=_POST_PRODUCT_PRICING_DATA_">

<CFSAVECONTENT variable="prodXML"><?xml version="1.0" encoding="iso-8859-1" ?>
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

<cfset var gn = GenerateSignedAmazonURL('POST', 'mws.amazonservices.com', '/', signStr2)>

<cfhttp url="#gn#" method="post" useragent="1SmartSolution MWS Component/1.0 (Language=ColdFusion; Platform=Windows/2003)">

       <cfhttpparam name="Content-Type" type="header" value="text/xml; charset=iso-8859-1">

       <cfhttpparam name="FeedContent" type="body" value="#prodXML#">

       <cfhttpparam type="header" name="Content-MD5" value="#ToBase64(BinaryDecode(Hash(prodXML), 'hex'))#">

</cfhttp>

HTTP POST
POST /?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
  &Action=SubmitFeed
  &Merchant=A25J4B89MDHH0E
  &MWSAuthToken=ATVPDKIKX0DER
  &SignatureVersion=2
  &Timestamp=2017-01-21T20%3A02%3A14Z
  &Version=2009-01-01
  &ContentMD5Value=qW1kahEn6b3MZSEj2zWg4g%3D%3D
  &Signature=JKnhap7z3cZJ%2BhgS%2FoS2tTCcaulkc6%2BxRXsWwmCOxj4%3D
  &SignatureMethod=HmacSHA256
  &FeedType=_POST_ORDER_FULFILLMENT_DATA_
  &MarketplaceIdList.Id.1=ATVPDKIKX0DER
  &PurgeAndReplace=false HTTP/1.1
Host: mws.amazonservices.com
x-amazon-user-agent: AmazonJavascriptScratchpad/1.0 (Language=Javascript)
Content-Type: text/xml
String to sign
POST
mws.amazonservices.com
/
AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ&Action=SubmitFeed&ContentMD5Value=qW1kahEn6b3MZSEj2zWg4g%3D%3D&FeedType=_POST_ORDER_FULFILLMENT_DATA_&MWSAuthToken=ATVPDKIKX0DER&MarketplaceIdList.Id.1=ATVPDKIKX0DER&Merchant=A25J4B89MDHH0E&PurgeAndReplace=false&SignatureMethod=HmacSHA256&SignatureVersion=2&Timestamp=2017-01-21T20%3A02%3A14Z&Version=2009-01-01
SHA 256 HMAC    24a9e16a9ef3ddc649fa1812fe84b6b5309c6ae96473afb1457b16c2608ec63e
Base64 HMAC JKnhap7z3cZJ+hgS/oS2tTCcaulkc6+xRXsWwmCOxj4=
Content-MD5 a96d646a1127e9bdcc652123db35a0e2
Content-MD5 (Base64)    qW1kahEn6b3MZSEj2zWg4g==

 from cfamazon:
 https://mws.amazonservices.com/?AWSAccessKeyId=AKIAIJFMETC37FW2CKIQ
&Action=SubmitFeed
&FeedType=_POST_PRODUCT_PRICING_DATA_
&Marketplace=A25J4B89MDHH0E
&Merchant=A25J4B89MDHH0E
&SignatureMethod=HmacSHA256
&SignatureVersion=2
&Timestamp=2017-01-22T15%3A33%3A03Z
&Version=2009-01-01
&Signature=fUYqy1tQ7yWGU1cSLp7ecsLcy37wE63t6%2FX1iwaotDo%3D