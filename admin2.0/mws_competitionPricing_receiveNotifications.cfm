<!--- ==========================================================================

   Template:    mws_competitionPricing_receiveNotifications.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    10/30/17 3:40A Monday     

Description:    receive xml files (containing listings' competitors' price 
                changes) pushed by SNS that it's getting from SQS which it got 
                from MWS Subscription
                
      Notes:    
                    
=========================================================================== --->
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFSCRIPT>
    //common to both types
    thisMessageType     = GetHttpRequestData().headers["x-amz-sns-message-type"];
    thisMessageID       = GetHttpRequestData().headers["x-amz-sns-message-id"];

    jsonRaw             = GetHttpRequestData().content;
    jsonDecoded         = urlDecode(jsonRaw);
    jsonDeserialized    = DeserializeJSON(jsonDecoded);

    thisTimeStamp       = jsonDeserialized.Timestamp;
    thisMessage         = jsonDeserialized.Message;
</CFSCRIPT>


<CFIF thisMessageType IS "SubscriptionConfirmation">
    <!--- unique to this type --->
    <CFSET thisSubscribeURL = jsonDeserialized.SubscribeURL>
    <CFSET thisLogEntry     = thisMessageType & "|" &  Replace(thisTimeStamp,":","","ALL") & "|" & thisMessageID & "|" & thisMessage & "|" & thisSubscribeURL & "||">

    <!--- cfttp get (visit) SubscribeURL, save response----------------------------- --->
    <CFHTTP URL="#thisSubscribeURL#" />
    <CFSET subscribeConfirmResponse = cfhttp.FileContent />
    <CFSET fileName_subscribeConfirmResponse  = "Z:\competitionPricing\" & thisMessageType & "_" &  Replace(thisTimeStamp,":","","ALL") & "_" & thisMessageID & ".xml">
    <CFFILE ACTION="WRITE" FILE="#fileName_subscribeConfirmResponse#" OUTPUT="#subscribeConfirmResponse#" ADDNEWLINE="yes">

<CFELSE><!--- thisMessageType IS "Notification" --->    
    <!--- unique to this type --->
    <CFSET thisSubject   = jsonDeserialized.Subject>
    <CFSET thisLogEntry  = thisMessageType & "|" &  Replace(thisTimeStamp,":","","ALL") & "|" & thisMessageID & "|" & thisSubject & "||">

    <!--- save the xml file --->
    <CFSAVECONTENT VARIABLE="thisCFsaveContent_xml"><CFOUTPUT>#thisMessage#</CFOUTPUT></CFSAVECONTENT>
    <CFSET fileName_subscribeConfirmResponse  = "Z:\competitionPricing\" & thisMessageType & "_" &  Replace(thisTimeStamp,":","","ALL") & "_" & thisMessageID & ".xml">
    <CFFILE ACTION="WRITE" FILE="#fileName_subscribeConfirmResponse#" OUTPUT="#thisCFsaveContent_xml#" ADDNEWLINE="yes">

</CFIF>


<!--- log what happened --->
<CFSAVECONTENT VARIABLE="thisCFsaveContent_log"><CFOUTPUT>#thisLogEntry#</CFOUTPUT></CFSAVECONTENT>
<CFFILE ACTION="append" FILE="Z:\competitionPricing\log_subscriptionConfirmation_log.txt" OUTPUT="#thisCFsaveContent_log#" ADDNEWLINE="YES"> 

<!--- 
hide from amz

<CFOUTPUT>
<B>thisMessageType :: </B>#thisMessageType#<BR>
<B>thisMessageID   :: </B>#thisMessageID#<BR>
<B>jsonRaw         :: </B>#jsonRaw#<BR>
<B>jsonDecoded     :: </B>#jsonDecoded#<BR><!--- 
<B>jsonDeserialized:: </B>#jsonDeserialized#<BR> --->
<B>thisTimeStamp   :: </B>#thisTimeStamp#<BR>
<B>thisMessage     :: </B>#thisMessage#<BR>
</CFOUTPUT>
 --->










<BR><BR>
do a GET of the subscription URL then save the 



<!--- 
<CFFILE ACTION="WRITE" FILE="#writeToFileName2#" OUTPUT="#fileReceived#" ADDNEWLINE="yes"> --->