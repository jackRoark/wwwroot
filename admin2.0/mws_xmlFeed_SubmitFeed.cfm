<!--- ==========================================================================

   Template:    mws_xmlFeed_SubmitFeed.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    1/22/17 10:39A Sunday

Description:    1/22/17 4:34P Sunday is the time I finally got it to work
                 
      Notes:      now imma customize it for fulfillment feed


=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath = "Z:\xmlSent\" & <!--- now_date & "_"  & now_time & "_" & ---> "SubmitFeed.xml">

<CFSAVECONTENT VARIABLE="xml_onePriceUpdate"><?xml version="1.0" encoding="iso-8859-1" ?>
    <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
        <Header>
            <DocumentVersion>1.01</DocumentVersion>
            <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
        </Header>
        <MessageType>Price</MessageType>
        <Message>
            <MessageID>1</MessageID>
            <Price>
                <SKU>4296240</SKU>
                <StandardPrice currency="USD">29.99</StandardPrice>
            </Price>
        </Message>
    </AmazonEnvelope></CFSAVECONTENT>

<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath#" OUTPUT="#xml_onePriceUpdate#" ADDNEWLINE="yes"> 

<CFSCRIPT>
    theReadFile = FileRead(fileName_prefixedMitPath);
    ContentMD5Value_hashOnly         =                                    Hash(theReadFile       )  ;
    ContentMD5Value_NOTencodedForURL =              ToBase64(BinaryDecode(Hash(theReadFile),'hex')) ;
    ContentMD5Value_encodedForURL    = encodeForURL(ToBase64(BinaryDecode(Hash(theReadFile),'hex')));
    qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"                                                                                                    & "&";
    qs01 = "Action="             & "SubmitFeed"                                                                                                              & "&";
    qs02 = "Merchant="           & "A25J4B89MDHH0E"                                                                                                          & "&";
    qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"                                                                                                           & "&";
    qs04 = "SignatureVersion="   & "2"                                                                                                                       & "&";
    qs05 = "Timestamp="          & dateFormat(DateAdd("h",  5,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z" & "&";
    qs06 = "Version="            & "2009-01-01"                                                                                                              & "&";
    qs07 = "ContentMD5Value="    & ContentMD5Value_encodedForURL & "&";
    qs08 = "SignatureMethod="    & "HmacSHA256"                                                                                                              & "&";
    qs09 = "FeedType="           & "_POST_PRODUCT_PRICING_DATA_"                                                                                             & "&";
    qs10 = "PurgeAndReplace="    & "false"                                                                                                                        ;
    //last qsxx above should not contain a trailing "&"--or should it?
    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07 & qs08 & qs09 & qs10;//<-------------------!~!~!~!~!~!~!~!~!~!~!~!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!!~!~!~!
    signature0 = "POST" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>    <!--- 
<CFDUMP VAR="#theReadFile#"></CFDUMP><CFEXIT /> --->
<CFOUTPUT>
<PRE>
  ContentMD5Value_hashOnly         =                                    #Hash(FileRead(fileName_prefixedMitPath)       )#  ;
  ContentMD5Value_NOTencodedForURL =              #ToBase64(BinaryDecode(Hash(FileRead(fileName_prefixedMitPath)),'hex'))# ;
  ContentMD5Value_encodedForURL    = #encodeForURL(ToBase64(BinaryDecode(Hash(FileRead(fileName_prefixedMitPath)),'hex')))#;
<TEXTAREA>
<PRE>
    queryString:
    #queryString#
    signature0:
    #signature0#
</PRE>
https://mws.amazonservices.com/?#queryString#&Signature=#signature#
</TEXTAREA>  
</CFOUTPUT><HR>

<CFHTTP URL="https://mws.amazonservices.com/?#queryString#&Signature=#signature#" METHOD="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">
    <CFHTTPPARAM TYPE="body"   NAME="FeedContent"  VALUE="#theReadFile#">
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

INSERT:

FeedSubmissionId    XmlText 92166017188
FeedType            XmlText _POST_PRODUCT_PRICING_DATA_
SubmittedDate       XmlText 2017-01-22T21:21:03+00:00
