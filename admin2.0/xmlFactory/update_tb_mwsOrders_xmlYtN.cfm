<!--- ==========================================================================

   Template:    .cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    12/04/17 6:27A Monday 

Description:    
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT><BR>
<CFFILE ACTION = "read" file = "Z:\xmlSent\171220_114812_SubmitFeed_fulfillment_(7432)__124695017520.xml" VARIABLE="thisReceivedXMLfile"> 
<CFSET thisXMLreceived_parsed = xmlParse(thisReceivedXMLfile)>
<!--- 
<CFDUMP VAR="#thisXMLreceived_parsed#"></CFDUMP><CFEXIT> --->



<CFSCRIPT>
    //set roots
    root_OrderFulfillment = thisXMLreceived_parsed.AmazonEnvelope;
    
    //Messages
    thisNumberOfMessages = ArrayLen(root_OrderFulfillment.Message);

    // for (i=1; i LTE thisNumberOfMessages; i=i+1) {
    //     this_AmazonOrderID         = root_OrderFulfillment.Message[i].OrderFulfillment.AmazonOrderID.XmlText;
    //     this_ShipperTrackingNumber = root_OrderFulfillment.Message[i].OrderFulfillment.FulfillmentData.ShipperTrackingNumber.XmlText;
    // // writeOutput(this_AmazonOrderID);
    // // writeOutput(this_ShipperTrackingNumber);
    // }

</CFSCRIPT>

<CFOUTPUT>#thisNumberOfMessages#</CFOUTPUT><HR>
<H1>ok, now archive this!</H1>
<CFLOOP INDEX="i" FROM="1" TO="#thisNumberOfMessages#">        
    <CFSCRIPT>  
        this_AmazonOrderID         = root_OrderFulfillment.Message[i].OrderFulfillment.AmazonOrderID.XmlText;
        this_ShipperTrackingNumber = root_OrderFulfillment.Message[i].OrderFulfillment.FulfillmentData.ShipperTrackingNumber.XmlText;
    </CFSCRIPT> 

    <CFQUERY NAME="u_YtN" DATASOURCE="#application.bhsorderInfo1#">
        UPDATE tb_mwsOrderItems
        SET b_xml_YtN = 1
        WHERE ch_AmazonOrderId = '#this_AmazonOrderID#'    
    </CFQUERY>

    <CFOUTPUT>
        <PRE>
#this_AmazonOrderID#  #this_ShipperTrackingNumber#
        </PRE>
    </CFOUTPUT>

</CFLOOP>
