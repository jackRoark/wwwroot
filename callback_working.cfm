<!--- ==========================================================================

Template:       .cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           booneca.com
Date:           xxxx/11

Description:    begining of XML block

Notes:          Callbacks are sent to the URL on file to notify your system of
                changes in order status, product status, etc. Callbacks are
                essential to keeping the end-user up to date with the most
                accurate information available to the Doba platform.

Refer to the Sandbox Web Site section for information regarding the callback URL.

Callbacks are sent as an HTTP POST to the callback URL stored in your account. In PHP, the XML data is contained in the $_POST['xml'] variable.

To ensure proper security for callback updates, you should only accept callbacks originating from IP address range of 64.58.224.x.

Callbacks we send that don't get an HTTP 200 response will be retried 5 times.
If it fails 5 times we will stop attemping to send them. We then send an email
to the technical contact email address we have on file containing the responses
we received when attempting to send the callback to your callback URL so that
you are aware of the problem. If this happens 25 times, we will turn off
callbacks and stop sending them to you and you will need to contact Doba
Technical Support at api@doba.com to reset your account.

=========================================================================== --->
<cfscript>
        /*RequestData = GetHTTPRequestData();*/

        /*
        variables.xml_GCNotification = gc_ParseResponse(RequestData);
        WriteOutput(gc_Handshake(variables.xml_GCNotification));*/
    /*
    theDataReceived = toString(FORM);    */

    fileName_new    = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "HHmmss");
    writeToFileName = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\logs\callbackDumped_" & fileName_new & ".txt";
    writeToFileName2 = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\logs\callbackParsed_" & fileName_new & ".xml";

</cfscript> <!---
<cfdump var="#RequestData#">
<cfdump var="#theDataReceived#"> --->
<!---     <CFFILE ACTION="WRITE" FILE="#writeToFileName#" OUTPUT="#theDataReceived#" ADDNEWLINE="yes">

     --->
    <!---
<cfdump var="#FORM#" output="#writeToFileName#" format="text"> --->

<CFSET fileReceived = XMLParse(FORM.XML)>
<CFFILE ACTION="WRITE" FILE="#writeToFileName2#" OUTPUT="#fileReceived#" ADDNEWLINE="yes">