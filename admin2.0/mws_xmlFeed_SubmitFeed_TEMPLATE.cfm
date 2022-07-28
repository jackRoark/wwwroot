<!--- ==========================================================================

   Template:    mws_xmlFeed_SubmitFeed_TEMPLATE.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    2/03/17 4:31A Friday

Description:    for submitting Product and Order feeds:

                _POST_PRODUCT_DATA_                  _POST_ORDER_ACKNOWLEDGEMENT_DATA_            *** <MessageType> *** 
                _POST_INVENTORY_AVAILABILITY_DATA_   _POST_PAYMENT_ADJUSTMENT_DATA_               FulfillmentCenter                                                                                                               
                _POST_PRODUCT_OVERRIDES_DATA_        _POST_ORDER_FULFILLMENT_DATA_                Inventory                                                                                                         
                _POST_PRODUCT_PRICING_DATA_                                                       OrderAcknowledgment                                                                               
                _POST_PRODUCT_IMAGE_DATA_                                                         OrderAdjustment                                              
                                                                                                  OrderFulfillment
    !!!!BOTH    pass in feedName (line 36), feedType (line 37)                                    OrderReport                                                         
                                                                                                  Override
      Notes:    using fulfillment as an example:                                                  Price                                            
                sql built here: \SQLcode\admin2.0\feeds\fulfillment.sql                           ProcessingReport                                                                  
                xml built here: /xmlFactory/fulfillment.inc (use includeHolder.cfm                Product                                                                              
                to view on its own)                                                               ProductImage                              
                                                                                                  Relationship
                generate xml to send (\admin2.0\xmlFactory\fulfillment.inc)                       SettlementReport                                                                      
                write it to a file (K:\xmlSent\170125_075128_SubmitFeed_fulfillment.xml)   
                read the file and put in request body header
                generate post data/signature
                cfhttp the file and the post data/signature to mws. which is:
                SubmitFeed, then get SubmitFeedResponse w/id
                GetFeedSubmissionList (for the one id only (id is passed in))
                GetFeedSubmissionResult (when above says it's done)

                tag: inventory

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<TITLE>SubmitFeed</TITLE>
<CFIF isDefined("URL.fulfillment") OR isDefined("URL.inventory") OR isDefined("URL.product") OR isDefined("URL.pricing")>
            

            <CFIF isDefined("URL.fulfillment")>
                <CFSET feedName = "fulfillment">
                <CFSET feedType = "_POST_ORDER_FULFILLMENT_DATA_">
                <CFSET debugNumber = "(16.)">
                <CFSET howManyThisTime = 7432>    
                <CFSET mSecondsForFileToWrite =  4000> 04 sec
                <CFSET mSecondsForFeedID      = 45000> 45 sec
            <CFELSEIF isDefined("URL.inventory")>
                <CFSET feedName = "inventory">
                <CFSET feedType = "_POST_INVENTORY_AVAILABILITY_DATA_">  
                <CFSET debugNumber = "(10.)">
                <CFSET howManyThisTime = 7432>    
                <CFSET mSecondsForFileToWrite = 30000> 30 sec
                <CFSET mSecondsForFeedID      = 240000> 240 sec (4 min)
            <CFELSEIF isDefined("URL.product")>
                <CFSET feedName = "product">
                <CFSET feedType = "_POST_PRODUCT_DATA_">  
                <CFSET debugNumber = "(21.)">
                <CFSET howManyThisTime = 15000>    
                <CFSET mSecondsForFileToWrite = 120000> 120 sec (2  min)
                <CFSET mSecondsForFeedID      = 600000> 600 sec (10 min)
            <CFELSEIF isDefined("URL.pricing")>
                <CFSET feedName = "pricing">
                <CFSET feedType = "_POST_PRODUCT_PRICING_DATA_">  
                <CFSET debugNumber = "(22.)">
                <CFSET howManyThisTime = 7432>    
                <CFSET mSecondsForFileToWrite = 30000>   30 sec
                <CFSET mSecondsForFeedID      = 240000> 240 sec (4 min)
            </CFIF>
                    <CFSET now_date = DateFormat(Now(),"yymmdd")>
                    <CFSET now_time = TimeFormat(Now(),"HHMMSS")>
                    <CFSET fileName_prefixedMitPath = "Z:\xmlSent\"     & now_date & "_"  & now_time & "_SubmitFeed_" & feedName & "_(" & howManyThisTime & ")_" & ".xml">
                    <!--- not being used? --->
                    <CFSET fileName_xmlReceived     = "Z:\xmlReceived\" & now_date & "_"  & now_time & "_SubmitFeed_" & feedName & ".xml">
                    <CFSET its5or4 = GetTimeZoneInfo().utcHourOffset>
                    <CFSET nowUTC = dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z">
                    <CFSET includeNamePath = "./xmlFactory/" & feedName & ".inc">
                    <!--- 111111111111111111111111111111111111111111111111111111111111111111111 --->
                    <CFSAVECONTENT VARIABLE="var_xmlSent"><?xml version="1.0" encoding="UTF-8"?><CFINCLUDE TEMPLATE="#includeNamePath#"></CFSAVECONTENT>
                    <!--- 222222222222222222222222222222222222222222222222222222222222222222222 --->
                    <CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath#" OUTPUT="#var_xmlSent#" ADDNEWLINE="yes"><!--- 
                    <CFSCRIPT>
                        //  = fileRead(fileName_prefixedMitPath);
                        // writeOutput(theFileThatWasJustCreated.size);
                        // writeDump(var = server, label = "Server Scope");
                        if(){

                        }else{
                            // 5 min to millisends: = 5 * 60 * 1000
                            5min = 5 * 60 * 1000;
                            timeTowait
                        }
                    </CFSCRIPT>
                    use GetFileInfo()  for this (see scratch.cfm) --->
                    <!--- 333333333333333333333333333333333333333333333333333333333333333333333 --->
                    <CFSCRIPT>
                        theReadFile                   = FileRead(fileName_prefixedMitPath);
                        ContentMD5Value_encodedForURL = encodeForURL(ToBase64(BinaryDecode(Hash(theReadFile),'hex')));
                        qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"        & "&";
                        qs01 = "Action="             & "SubmitFeed"                  & "&";
                        qs02 = "Merchant="           & "A25J4B89MDHH0E"              & "&";
                        qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"               & "&";
                        qs04 = "SignatureVersion="   & "2"                           & "&";
                        qs05 = "Timestamp="          & nowUTC                        & "&";
                        qs06 = "Version="            & "2009-01-01"                  & "&";
                        qs07 = "ContentMD5Value="    & ContentMD5Value_encodedForURL & "&";
                        qs08 = "SignatureMethod="    & "HmacSHA256"                  & "&";
                        qs09 = "FeedType="           & feedType                      & "&";
                        qs10 = "PurgeAndReplace="    & "false"                            ;
                        queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07 & qs08 & qs09 & qs10;
                        signature0 = "POST" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString, "text", "asc", "&");
                        secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
                        signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
                    </CFSCRIPT>
                    <!--- 444444444444444444444444444444444444444444444444444444444444444444444 --->
                    <CFHTTP URL="https://mws.amazonservices.com/?#queryString#&Signature=#signature#" METHOD="POST" RESULT="CFHTTP_sentFeed">
                        <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">
                        <CFHTTPPARAM TYPE="body"   NAME="FeedContent"  VALUE="#theReadFile#">
                    </CFHTTP>
                    <!--- 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a 4a  --->
                    <CFSET var_xmlReceived = CFHTTP_sentFeed.FileContent>
                    <CFSET xmlParsed       = XMLParse(var_xmlReceived)>
                    <CFDUMP VAR="#xmlParsed#" expand = "no">
                    <!--- SubmitFeedResponse (immediate response) --->
                    <CFSET root_SubmitFeedResponse   = xmlParsed.SubmitFeedResponse.SubmitFeedResult.FeedSubmissionInfo>
                    <CFSET this_FeedSubmissionId     = root_SubmitFeedResponse.FeedSubmissionId.xmlText>
                    <CFSET this_FeedType             = root_SubmitFeedResponse.FeedType.xmlText>
                    <CFSET this_SubmittedDate        = root_SubmitFeedResponse.SubmittedDate.xmlText>
                    <CFSET this_FeedProcessingStatus = root_SubmitFeedResponse.FeedProcessingStatus.xmlText>

                    <!--- append FeedSubmissionId to file that was sent --->
                    <!--- 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b 4b  --->
                    <CFSET fileName_prefixedMitPath_mitID = Replace(fileName_prefixedMitPath,".xml","") & "_" & this_FeedSubmissionId & ".xml">
                    <CFOUTPUT>
                        working with <B>feedName:</B> #feedName# <B>feedType:</B> #feedType# <BR> 
                        rcvd SubmitFeedResponse #this_FeedSubmissionId#<BR>
                        giving time <I>#mSecondsForFileToWrite# ms</I> file to be written so we can rename<HR>
                    </CFOUTPUT>
                    <CFFLUSH />
                    <CFSCRIPT>sleep(mSecondsForFileToWrite);</CFSCRIPT>
                    <CFFILE ACTION="RENAME" SOURCE="#fileName_prefixedMitPath#" DESTINATION="#fileName_prefixedMitPath_mitID#">
                    renamed the file.<BR>
LOOP UNTIL _DONE_   <!--- 555555555555555555555555555555555555555555555555555555555555555555555 --->
                    <!--- wait, receive, GetFeedSubmissionList, loop until _DONE_ [[quota is 10//1/45s]]--->
                    <CFLOOP CONDITION="this_FeedProcessingStatus NEQ '_DONE_'">
                        <!--- wait 1.5 minute, then check if result available --->
                        <CFOUTPUT>#feedName# waiting <I>#mSecondsForFeedID# ms</I> to check status in GetFeedSubmissionList <!--- (10+20=30 but should wait 1.5 min but wanna see statuses)
                             (change to 45 seconds when files get bigger) --->
                             #now()#<HR>
                         </CFOUTPUT>
                        <CFFLUSH>
                        <CFSCRIPT>sleep(mSecondsForFeedID);</CFSCRIPT>
                        <!--- GetFeedSubmissionList (for the one id only (id is passed in)) --->
                        <!--- 66666666666666666666666666666666666666666666666666666666666666666 --->
                        <!--- timestamp needs to be fresh --->
                        <CFSET nowUTC2 = dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z">
                        <CFSCRIPT>
                            qs20 = "AWSAccessKeyId="            & "AKIAIJFMETC37FW2CKIQ"  & "&";
                            qs21 = "Action="                    & "GetFeedSubmissionList" & "&";
                            qs22 = "Merchant="                  & "A25J4B89MDHH0E"        & "&";
                            qs23 = "MWSAuthToken="              & "ATVPDKIKX0DER"         & "&";
                            qs24 = "SignatureVersion="          & "2"                     & "&";
                            qs25 = "Timestamp="                 & nowUTC2                 & "&";//with the fresher timestamp 
                            qs26 = "Version="                   & "2009-01-01"            & "&";
                            qs27 = "SignatureMethod="           & "HmacSHA256"            & "&";
                            qs28 = "FeedSubmissionIdList.Id.1=" & this_FeedSubmissionId                     ;    
                            queryString_2 = qs20 & qs21 & qs22 & qs23 & qs24 & qs25 & qs26 & qs27 & qs28;
                            signature0_2 = "POST" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString_2, "text", "asc", "&");
                            secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
                            signature_2 = encodeForURL(toBase64(binaryDecode(hmac(signature0_2, secretKey, "HmacSHA256", "UTF-8"), "hex")));
                        </CFSCRIPT>
                        <!--- 77777777777777777777777777777777777777777777777777777777777777777 --->
                        <CFHTTP URL="https://mws.amazonservices.com/?#queryString_2#&Signature=#signature_2#" METHOD="POST" RESULT="CFHTTP_GetFeedSubmissionList">
                            <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">            
                        </CFHTTP>
                        <!--- 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a 7a --->
                        <CFSET var_xmlReceived2 = CFHTTP_GetFeedSubmissionList.FileContent>
                        <CFSET xmlParsed2       = XMLParse(var_xmlReceived2)>
                        <CFDUMP VAR="#xmlParsed2#" expand = "no"></CFDUMP>

                        <CFIF StructKeyExists(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo,"FeedProcessingStatus")>
                            <CFSET this_FeedProcessingStatus = xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.FeedProcessingStatus.xmlText>
                        <CFELSE>
                            <CFDUMP VAR="#xmlParsed2#" expand = "no"></CFDUMP><CFEXIT>
                        </CFIF>

                        <!--- replaced w/better code (sometimes when _IN_PROGRESS_ was skipped this_StartedProcessingDate would be undefined of course):
                        <CFOUTPUT>
                            #this_FeedProcessingStatus#
                            <CFIF this_FeedProcessingStatus EQ "_DONE_">
                                <CFDUMP VAR="#xmlParsed2#"></CFDUMP>
                                <CFSET this_CompletedProcessingDate = mid(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.CompletedProcessingDate.xmlText, 12, 8)>
                                |submitted:#this_SubmittedDate#
                                |started:  #this_StartedProcessingDate#
                                |completed:#this_CompletedProcessingDate#<BR>
                            <CFELSEIF this_FeedProcessingStatus EQ "_IN_PROGRESS_">
                                <CFSET this_StartedProcessingDate   = mid(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.StartedProcessingDate.xmlText  , 12, 8)>
                                |submitted:#this_SubmittedDate#
                                |started:  #this_StartedProcessingDate#
                            <CFELSEIF this_FeedProcessingStatus EQ "_SUBMITTED_">
                                <CFSET this_SubmittedDate           = mid(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.SubmittedDate.xmlText          , 12, 8)>
                                |submitted:#this_SubmittedDate#
                            <CFELSE>
                                <SPAN style=font-size:26px;color:red>some other status! tell Tony!</SPAN>        
                            </CFIF>
                            <BR>
                        </CFOUTPUT> --->



                        <CFIF StructKeyExists(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo,"SubmittedDate")>
                            <CFSET this_SubmittedDate           = xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.SubmittedDate.xmlText>
                        <CFELSE>
                            <CFSET this_SubmittedDate           = "no this_SubmittedDate">
                        </CFIF>
                        <CFIF StructKeyExists(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo,"StartedProcessingDate")>
                            <CFSET this_StartedProcessingDate   = xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.StartedProcessingDate.xmlText>
                        <CFELSE>
                            <CFSET this_StartedProcessingDate   = "no this_StartedProcessingDate">
                        </CFIF>
                        <CFIF StructKeyExists(xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo,"CompletedProcessingDate")>
                            <CFSET this_CompletedProcessingDate = xmlParsed2.GetFeedSubmissionListResponse.GetFeedSubmissionListResult.FeedSubmissionInfo.CompletedProcessingDate.xmlText>
                        <CFELSE>
                            <CFSET this_CompletedProcessingDate = "no this_CompletedProcessingDate">
                        </CFIF>

                        <CFOUTPUT>
                            #this_FeedProcessingStatus#<BR>
                            <B>this_SubmittedDate:</B> #this_SubmittedDate#---<B>this_StartedProcessingDate</B>: #this_StartedProcessingDate#---<B>this_CompletedProcessingDate</B>: #this_CompletedProcessingDate#---
                        </CFOUTPUT>
                        <BR>
                    </CFLOOP>


                    now you can get the result!<HR>

                    <!--- sig GetFeedSubmissionResult--->
                    <!--- 888888888888888888888888888888888888888888888888888888888888888888888 --->
                    <CFSET nowUTC3 = dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z">
                    <CFSCRIPT>
                        qs30 = "AWSAccessKeyId="   & "AKIAIJFMETC37FW2CKIQ"    & "&";
                        qs31 = "Action="           & "GetFeedSubmissionResult" & "&";
                        qs32 = "Merchant="         & "A25J4B89MDHH0E"          & "&";
                        qs33 = "MWSAuthToken="     & "ATVPDKIKX0DER"           & "&";
                        qs34 = "SignatureVersion=" & "2"                       & "&";
                        qs35 = "Timestamp="        & nowUTC3                    & "&";
                        qs36 = "Version="          & "2009-01-01"              & "&";
                        qs37 = "SignatureMethod="  & "HmacSHA256"              & "&";
                        qs38 = "FeedSubmissionId=" & this_FeedSubmissionId          ;    
                        queryString_3 = qs30 & qs31 & qs32 & qs33 & qs34 & qs35 & qs36 & qs37 & qs38;
                        signature0_3 = "POST" & chr(10) & "mws.amazonservices.com" & chr(10) & "/" & chr(10) & listSort(queryString_3, "text", "asc", "&");
                        secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
                        signature_3 = encodeForURL(toBase64(binaryDecode(hmac(signature0_3, secretKey, "HmacSHA256", "UTF-8"), "hex")));
                    </CFSCRIPT>
                    <!--- cfhttp --->
                    <!--- 999999999999999999999999999999999999999999999999999999999999999999999 --->
                    <CFHTTP URL="https://mws.amazonservices.com/?#queryString_3#&Signature=#signature_3#" METHOD="POST" RESULT="CFHTTP_GetFeedSubmissionResult">
                        <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="text/xml; charset=iso-8859-1">            
                    </CFHTTP>
                    <CFOUTPUT>https://mws.amazonservices.com/?#queryString_3#&Signature=#signature_3#</CFOUTPUT>
                    <!--- receive --->
                    <!--- 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a 9a  --->
                    <CFSET var_xmlReceived3 = CFHTTP_GetFeedSubmissionResult.FileContent>
                    <CFSET xmlParsed3       = XMLParse(var_xmlReceived3)>
                    <!--- 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c 9c  --->
                    display it<HR>
                    <CFIF StructKeyExists(xmlParsed3,"AmazonEnvelope")>
                        <CFSET root_result         = xmlParsed3.AmazonEnvelope.Message.ProcessingReport>
                        <CFSET thisStatusCode      = root_result.StatusCode.xmlText>
                        <CFSET MessagesProcessed   = root_result.ProcessingSummary.MessagesProcessed.xmlText>
                        <CFSET MessagesSuccessful  = root_result.ProcessingSummary.MessagesSuccessful.xmlText>
                        <CFSET MessagesWithError   = root_result.ProcessingSummary.MessagesWithError.xmlText>
                        <CFSET MessagesWithWarning = root_result.ProcessingSummary.MessagesWithWarning.xmlText>
                    <CFELSE>
                        <CFDUMP VAR="#xmlParsed3#" expand = "no"></CFDUMP>
                    </CFIF>  
                    <CFOUTPUT>
<TEXTAREA rows="7" cols="50" onclick="this.select()" STYLE="width:450;height:170;background-color:yellow">
feedName            = #feedName#
feedType            = #feedType#
thisStatusCode      = #thisStatusCode#
MessagesProcessed   = #MessagesProcessed#
MessagesSuccessful  = #MessagesSuccessful#
MessagesWithError   = #MessagesWithError#
MessagesWithWarning = #MessagesWithWarning#
debugNumber         = #debugNumber#
</TEXTAREA>
                    </CFOUTPUT>
                    <!--- save --->
                    <!--- 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b 9b  --->
                    <BR>
                    not to complicate things but if no errors, rename the SENT xml append 0errors, else, save results file with numberErrors appended
                    <CFSET fileName_prefixedMitPath_mitID_results = fileName_prefixedMitPath_mitID & "_" & this_FeedSubmissionId & "_" & MessagesWithError & ".xml">
                    <CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath_mitID_results#" OUTPUT="#var_xmlReceived3#" ADDNEWLINE="yes">
                    process it? yes.

                    if MessagesProcessed <> MessagesSuccessful<!--- 
                    <CFLOOP FROM="1" TO="#numberOfOrders#" INDEX="i">
                        
                    </CFLOOP>
                     ---><!--- too big?
                         <CFDUMP VAR="#xmlParsed3#"></CFDUMP>  --->   


<CFELSE>
    ListOrders
    <A HREF="http://54.165.169.31/admin2.0/mws_xmlGetParse_ListOrders_ListOrderItems.cfm?thisDaysBack=0">5 hours</A>&nbsp;
    <A HREF="http://54.165.169.31/admin2.0/mws_xmlGetParse_ListOrders_ListOrderItems.cfm?thisDaysBack=-1">29 hours</A> (1 day, 5 hours)&nbsp;
    <A HREF="http://54.165.169.31/admin2.0/mws_xmlGetParse_ListOrders_ListOrderItems.cfm?thisDaysBack=-2">53 hours</A> (2 days, 5 hours)<BR><BR>
    after SOL, click:            <A HREF="?fulfillment" onclick="this.style.color='red';this.innerHTML = 'espera porfavor'">fulfillment</A><BR><BR>
    after tb_4, click:           <A HREF="?inventory"   onclick="this.style.color='red';this.innerHTML = 'please wait'"    >inventory</A><BR><BR>
    after images update, click:  <A HREF="?product"     onclick="this.style.color='red';this.innerHTML = 'warten bitte'"   >product</A><BR>
    after product update, click: <A HREF="?pricing"     onclick="this.style.color='red';this.innerHTML = 'warten bitte'"   >pricing</A><BR>
</CFIF>