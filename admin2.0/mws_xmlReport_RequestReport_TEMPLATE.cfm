***************************



looks like I only just began this and need to take out a lot of shit


<!--- ==========================================================================

   Template:    mws_xmlFeed_RequestReport_TEMPLATE.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    2/04/17 5:56A Saturday

Description:    for getting reports of listings, orders, feedback etc:

                _GET_FLAT_FILE_OPEN_LISTINGS_DATA_             _GET_ORDERS_DATA_                   
                _GET_MERCHANT_LISTINGS_INACTIVE_DATA_          _GET_PENDING_ORDERS_DATA_                                  
                _GET_MERCHANT_LISTINGS_DATA_LITE_                                      
                _GET_MERCHANT_LISTINGS_DATA_LITER_             _GET_SELLER_FEEDBACK_DATA_ 
                _GET_CONVERGED_FLAT_FILE_SOLD_LISTINGS_DATA_   _GET_XML_BROWSE_TREE_DATA_ 

                pass in report name (line 34), feedType (line 58)
                ******************here's where i stopped editing!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

      Notes:    using fulfillment as an example: 
                sql built here: \SQLcode\admin2.0\feeds\fulfillment.sql
                xml built here: /xmlFactory/fulfillment.inc (use includeHolder.cfm 
                to view on its own)

                generate xml to send (\admin2.0\xmlFactory\fulfillment.inc)
                write it to a file (K:\xmlSent\170125_075128_SubmitFeed_fulfillment.xml)
                generate post data/signature
                cfhttp the file and the post data/signature to mws
                receive xml processing report (K:\xmlReceived\170125_074645_SubmitFeed_fulfillment.xml_FeedSubmissionId_WILL_GO_HERE.xml)
                review/correct errors/process (tba)

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET feedName = "fulfillment">
<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath = "Z:\xmlSent\"     & now_date & "_"  & now_time & "_SubmitFeed_" & feedName & ".xml">
<CFSET fileName_xmlReceived     = "Z:\xmlReceived\" & now_date & "_"  & now_time & "_SubmitFeed_" & feedName & ".xml">
<CFSET its5or4 = GetTimeZoneInfo().utcHourOffset>
<CFSET nowUTC  = dateFormat(DateAdd("h",,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z">
<CFSET includeNamePath = "./xmlFactory/" & feedName & ".inc">

<CFSAVECONTENT VARIABLE="xml_onePriceUpdate"><?xml version="1.0" encoding="UTF-8"?><CFINCLUDE TEMPLATE="#includeNamePath#"></CFSAVECONTENT>

<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath#" OUTPUT="#xml_onePriceUpdate#" ADDNEWLINE="yes"><CFEXIT />

<CFSCRIPT>
    theReadFile                   = FileRead(fileName_prefixedMitPath);
    ContentMD5Value_encodedForURL = encodeForURL(ToBase64(BinaryDecode(Hash(theReadFile),'hex')));
    qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"               & "&";
    qs01 = "Action="             & "SubmitFeed"                         & "&";
    qs02 = "Merchant="           & "A25J4B89MDHH0E"                     & "&";
    qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"                      & "&";
    qs04 = "SignatureVersion="   & "2"                                  & "&";
    qs05 = "Timestamp="          & nowUTC & "&";
    qs06 = "Version="            & "2009-01-01"                         & "&";
    qs07 = "ContentMD5Value="    & ContentMD5Value_encodedForURL & "&";
    qs08 = "SignatureMethod="    & "HmacSHA256"                         & "&";
    qs09 = "FeedType="           & "_POST_ORDER_FULFILLMENT_DATA_"      & "&";
    qs10 = "PurgeAndReplace="    & "false"                                   ;
    
    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07 & qs08 & qs09 & qs10;
    signature0 = "POST" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>
<CFHTTP URL="https://mws.amazonservices.com/?#queryString#&Signature=#signature#" METHOD="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">
    <CFHTTPPARAM TYPE="body"   NAME="FeedContent"  VALUE="#theReadFile#">
</CFHTTP>
<CFSET var_xmlReceived = CFHTTP.FileContent>

<!--- for onscreen display only --->
<CFSET xmlParsed = XMLParse(var_xmlReceived)>
<CFDUMP VAR="#xmlParsed#"></CFDUMP>

<!--- for later use (processing errors) TEMP-->should be on the fly: --->
<CFSET this_fileName_xmlReceived = fileName_xmlReceived & "_" & "FeedSubmissionId_WILL_GO_HERE" & ".xml">
<CFFILE ACTION="WRITE" FILE="#this_fileName_xmlReceived#" OUTPUT="#var_xmlReceived#" ADDNEWLINE="yes">

INSERT:

FeedSubmissionId    XmlText 92166017188
FeedType            XmlText _POST_PRODUCT_PRICING_DATA_
SubmittedDate       XmlText 2017-01-22T21:21:03+00:00
<CFEXIT />!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
<CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)>
GetFeedSubmissionListResponse GetFeedSubmissionListResult FeedSubmissionInfo FeedSubmissionId 
<CFSET thisRoot       = thisXMLfile_parsed.ListOrdersResponse.ListOrdersResult.Orders>
<CFSET thisRootResult = thisXMLfile_parsed.ListOrdersResponse.ListOrdersResult>
<!--- <CFDUMP VAR="#thisXMLfile_parsed#"></CFDUMP><CFEXIT> --->
<CFSET numberOfOrders = ArrayLen(thisRoot.Order)>
<CFOUTPUT>## of orders in #thisXMLFileName#: #numberOfOrders#</CFOUTPUT><BR>    
        if each value NOT IN listOfMyValues, then a new value has been added by amazon
        see spreadsheet<HR>

<CFSCRIPT>
    if(StructKeyExists(thisRootResult,"NextToken"          )){NextToken         = thisRootResult.NextToken        ;}else{NextToken         = "noNextToken        ";}
    if(StructKeyExists(thisRootResult,"LastUpdatedBefore"  )){LastUpdatedBefore = thisRootResult.LastUpdatedBefore;}else{LastUpdatedBefore = "noLastUpdatedBefore";}
    if(StructKeyExists(thisRootResult,"CreatedBefore"      )){CreatedBefore     = thisRootResult.CreatedBefore    ;}else{CreatedBefore     = "noCreatedBefore    ";}
</CFSCRIPT>