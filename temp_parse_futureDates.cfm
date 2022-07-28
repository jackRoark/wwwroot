<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/29/2006 

Description:        admin_xmlParse_OrderReport.cfm and 
                    admin_xmlBuild_OrderAcknowledgement.cfm  in one

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

        
        <CFFILE ACTION="READ" FILE="g:\inetpub\wwwroot\buyHardwareSupplies\temp\PROCESSING1055546383.xml" VARIABLE="thisXMLfile">
        
        <CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)>
        <CFSET thisRoot = thisXMLfile_parsed.AmazonEnvelope>
        <CFSET numberOfOrders = ArrayLen(thisXMLfile_parsed.AmazonEnvelope.Message.ProcessingReport.Result)>
        
        <SCRIPT>
            function copyToClipBoard(thisObject){
                thisObject.innerText = thisObject.value;
                thisValue = thisObject.createTextRange();
                thisValue.execCommand("Copy");
                thisObject.style.backgroundColor = 'FFFFCC';
            }
            function selectThis(thisObject){
                thisObject.select();
            }
        </SCRIPT>
        <STYLE>INPUT{font-family:verdana;font-size:11px;background-color:white;width:65}</STYLE>
        <!--- loop through orders in each file --->
        <CFLOOP FROM="1" INDEX="i" TO="#numberOfOrders#">
            <CFSCRIPT>
                sku            = "#thisRoot.Message[1].ProcessingReport.Result[i].AdditionalInfo.SKU.XmlText#";
             </CFSCRIPT>
             <CFOUTPUT>#i#<INPUT VALUE="#sku#" STYLE="font-size" ONCLICK="copyToClipBoard(this)">&nbsp;<INPUT VALUE="09/10/2006" ONCLICK="copyToClipBoard(this)" STYLE="width:75"><BR></CFOUTPUT>
        </CFLOOP>