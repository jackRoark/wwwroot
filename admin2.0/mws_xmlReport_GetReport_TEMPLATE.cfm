<!--- ==========================================================================

   Template:    mws_xmlFeed_GetReport_TEMPLATE.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    2/04/17 5:56A Saturday

Description:    get report after requesting it


      Notes:    variables: Enumeration value (feed name), GeneratedReportId, xmlOrTsv 
                maybe this should just go in the bottom of 
                mws_xmlFeed_RequestReport_TEMPLATE.cfm (which isn't finished yet)

                3/21/17 6:19P Tuesday
                what I've been doing is requesting at scratchpad, 
                getting list wtih reportid at scratchpad, 
                then using reportid here to get report
                
                common uses:
                _GET_MERCHANT_LISTINGS_ALL_DATA_, tsv
                _GET_MERCHANT_LISTINGS_DATA_     , tsv (active only)
                GetFeedSubmissionResult, xml

=========================================================================== ---> <!--- 
<CFINCLUDE TEMPLATE="/notPublic.inc"> --->
<CFSETTING requestTimeOut = "25200">

<!--- automatically get these from the report list? --->
<CFSET feedName              = "_GET_MERCHANT_LISTINGS_ALL_DATA_">
<CFSET thisGeneratedReportId = "7256295320017493"> <!--- "GeneratedReportId"  isn't it "ReportId"? --->
<CFSET xmlOrTsv              = "tsv">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(),"HHMMSS")><!--- 
<CFSET fileName_prefixedMitPath = "Z:\xmlSent\"     & now_date & "_"  & now_time & "_GetReport_" & feedName & ".xml"> ---><!--- 
<CFSET fileName_xmlReceived     = "Z:\xmlReceived\" & now_date & "_"  & now_time & "_GetReport_" & feedName & "_" & thisGeneratedReportId & "." & xmlOrTsv> --->
<CFSET fileName_xmlReceived     = "Z:\xmlReceived\todays__GET_MERCHANT_LISTINGS_ALL_DATA_.tsv">
<CFSET its5or4 = GetTimeZoneInfo().utcHourOffset>
<CFSET nowUTC = dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z">

<CFSCRIPT>
  //theReadFile                   = FileRead(fileName_prefixedMitPath);
  //ContentMD5Value_encodedForURL = encodeForURL(ToBase64(BinaryDecode(Hash(theReadFile),'hex')));
    qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"               & "&";
    qs01 = "Action="             & "GetReport"                          & "&";
    qs02 = "Merchant="           & "A25J4B89MDHH0E"                     & "&";
    qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"                      & "&";
    qs04 = "SignatureVersion="   & "2"                                  & "&";
    qs05 = "Timestamp="          & nowUTC                               & "&";
    qs06 = "Version="            & "2009-01-01"                         & "&";
  //qs07 = "ContentMD5Value="    & ContentMD5Value_encodedForURL        & "&";
    qs08 = "SignatureMethod="    & "HmacSHA256"                         & "&";
  //qs09 = "FeedType="          
  //qs10 = "PurgeAndReplace="   
    qs11 = "ReportId="           & thisGeneratedReportId                              ;
    
    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs08 & qs11;
    signature0 = "POST" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>
<CFHTTP URL="https://mws.amazonservices.com/?#queryString#&Signature=#signature#" METHOD="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">
        
</CFHTTP>
<CFSET var_xmlReceived = CFHTTP.FileContent>

<!--- for only onscreen display only --->
<CFIF xmlOrTsv EQ "xml">
    <CFSET xmlParsed = XMLParse(var_xmlReceived)>
    <CFDUMP VAR="#xmlParsed#"></CFDUMP>
</CFIF>    

<CFFILE ACTION="WRITE" FILE="#fileName_xmlReceived#" OUTPUT="#var_xmlReceived#" ADDNEWLINE="yes">


<CFOUTPUT>#thisGeneratedReportId#</CFOUTPUT><BR>
<CFOUTPUT>#nowUTC#</CFOUTPUT>





































