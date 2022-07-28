<!--- ==========================================================================

   Template:    .cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:     

Description:    
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "1800"><!--- 30 min --->
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT><HR style="border:2px solid green">
<CFQUERY NAME="q_tNs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT Left(ch_upsTrackingN,18) AS thisTn, pk_specialOrderListingID AS thisPkSOLid
    FROM tb_specialOrderListings
    WHERE   (
            -- vc_upsStatusType <> 'DELIVERED' 
            -- OR
            vc_upsStatusType IS NULL
            )
    AND Left(ch_upsTrackingN,2) = '1Z'
    AND tb_specialOrderListings.dt_createDate > '11/22/17'
</CFQUERY>
<CFOUTPUT QUERY="q_tNs">

                <CFSAVECONTENT VARIABLE="XMLPacket">
                <?xml version="1.0"?>
                <AccessRequest xml:lang="en-US">
                  <AccessLicenseNumber>4C6D056375A10438</AccessLicenseNumber>
                  <UserId>bhsrocks</UserId>
                  <Password>b7432ttB</Password>
                </AccessRequest>
                <?xml version="1.0"?>
                <TrackRequest xml:lang="en-US">
                  <Request>
                    <TransactionReference>
                      <CustomerContext>Your Test Case Summary Description</CustomerContext>
                       <XpciVersion>1.0</XpciVersion>
                    </TransactionReference>
                    <RequestAction>Track</RequestAction>
                    <RequestOption>activity</RequestOption>
                  </Request>
                  <TrackingNumber>#thisTn#</TrackingNumber>
                </TrackRequest>
                </CFSAVECONTENT>

                <CFHTTP URL="https://www.ups.com/ups.app/xml/Track" port="443" method ="POST" throwonerror="yes">
                    <CFHTTPPARAM name="name" type="XML" value="#XMLPacket#">
                </CFHTTP>
                <CFSET xmlReceived_parsed = XmlParse(CFHTTP.FileContent)><!--- 
                <CFDUMP VAR="#xmlReceived_parsed#" EXPAND="yes"> --->
                <!--- structure:
                Service:    xmlReceived_parsed.TrackResponse.Shipment.Service.Description                           .XmlText;

                StatusType: xmlReceived_parsed.TrackResponse.Shipment.Package.Activity.Status.StatusType.Description.XmlText;
                StatusType: xmlReceived_parsed.TrackResponse.Shipment.Package.Activity.Date  .                      .XmlText;
                 --->
                <CFSCRIPT>
                    //set root
                    root_Activity = xmlReceived_parsed.TrackResponse.Shipment.Package;
                    
                    thisService = xmlReceived_parsed.TrackResponse.Shipment.Service.Description.XmlText;

                    thisNumberOfActivities = ArrayLen(root_Activity.Activity);
                </CFSCRIPT>
                <CFSET this_timeFinal       = '19880602 11:12:13'>
                <CFSET this_statusTypeFinal = 'BORN'><!--- 
                <CFDUMP VAR="#root_Activity#" EXPAND="yes"><CFEXIT> ---><!--- 
                <CFLOOP INDEX="i" FROM="1" TO="#thisNumberOfActivities#">    --->  
                    <CFSCRIPT>  
                        this_StatusType  = root_Activity.Activity[1].Status.StatusType.Description.XmlText;
                        this_Date        = root_Activity.Activity[1].Date.XmlText;
                        this_Time        = root_Activity.Activity[1].Time.XmlText;
                        this_Time_forSql = Mid(this_Time,1,2) & ":" & Mid(this_Time,3,2) & ":" & Mid(this_Time,5,2);
                        this_spaceTime_forSql   = this_Date & " " & this_Time_forSql; //'20120618 10:34:09'
                        if(this_spaceTime_forSql > this_timeFinal){
                            this_timeFinal       = this_spaceTime_forSql;
                            this_statusTypeFinal = this_StatusType;
                        }
                    </CFSCRIPT><!--- 
                    <CFOUTPUT>
                        #this_StatusType# 
                        #this_Date#
                        #this_Time#  
                        #this_Time_forSql#  
                        #this_spaceTime_forSql#  <HR>
                    </CFOUTPUT> ---><!--- 
                </CFLOOP> --->
<PRE>
    pk_specialOrderListingID: #thisPkSOLid#
    thisTn:                   #thisTn#
    thisService:              #thisService#
    this_statusTypeFinal:     #this_statusTypeFinal#
    this_timeFinal:           #this_timeFinal#
</PRE>
                <CFQUERY NAME="u_intoSOL" DATASOURCE="#application.bhsOrderInfo1#">
                    UPDATE tb_specialOrderListings
                    SET dt_delivered     = '#this_timeFinal#',
                        vc_upsService    = '#thisService#',
                        vc_upsStatusType = '#this_statusTypeFinal#'
                    WHERE pk_specialOrderListingID = #thisPkSOLid#
                    
                </CFQUERY>
                <HR style="border:2px solid orange">sleeping 6 seconds after finishing #CurrentRow#/#RecordCount#<HR style="border:2px solid orange">
                <CFFLUSH>
                <CFSCRIPT>sleep(6000);</CFSCRIPT><!--- 3 sec --->
</CFOUTPUT>
