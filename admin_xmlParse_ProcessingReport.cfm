<!--- ==========================================================================

Template:           admin_xmlParse_ProcessingReport.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/17/2006  

Description:        get errors in order fulfillment uploads in order to fix them
                    by hand 

Notes:              from admin_xmlBuild_OrderFulfillment.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<meta http-equiv="refresh" content="1200;<!---  url=template_yourAccount.cfm?logout&sessionTimedOut --->">
<STYLE>BODY,TD{font-size:9px;font-family:verdana;white-space:nowrap}</STYLE>
<!---get all xml files in processingreports folder--->
<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports" NAME="list_processingreportsFolder" SORT="DATELASTMODIFIED">
<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\sent" NAME="list_sentFolder" SORT="DATELASTMODIFIED DESC">
<BR><CFOUTPUT>## of  PROCESSING files: #list_processingreportsFolder.RecordCount# (including allSet dir?)</CFOUTPUT><BR><BR>

<!---loop through each xml file in folder --->
<CFSET counter_processingFiles = 0>
<CFOUTPUT QUERY="list_processingreportsFolder">
    <CFIF Left(name,10) IS "PROCESSING">
        <CFSET thePath = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\">
        <CFSET thisXMLFileName = name>
        <CFSET thisXMLFileFullPath = thePath & thisXMLFileName>
        
        <CFFILE ACTION="READ" FILE="#thisXMLFileFullPath#" VARIABLE="thisXMLfile">
        
        <CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)>
        <CFSET thisRoot = thisXMLfile_parsed.AmazonEnvelope>
        
        <CFSCRIPT>
            MessageType             = "#thisRoot.MessageType.XmlText#";
            DocumentTransactionID   = "#thisRoot.Message.ProcessingReport.DocumentTransactionID.XmlText#";
            StatusCode              = "#thisRoot.Message.ProcessingReport.StatusCode.XmlText#";
            MessagesProcessed       = "#thisRoot.Message.ProcessingReport.ProcessingSummary.MessagesProcessed.XmlText#";
            MessagesSuccessful      = "#thisRoot.Message.ProcessingReport.ProcessingSummary.MessagesSuccessful.XmlText#";
            MessagesWithError       = "#thisRoot.Message.ProcessingReport.ProcessingSummary.MessagesWithError.XmlText#";
            MessagesWithWarning     = "#thisRoot.Message.ProcessingReport.ProcessingSummary.MessagesWithWarning.XmlText#";
            if(MessagesProcessed NEQ MessagesSuccessful){
                numberOfResults     = ArrayLen(thisRoot.Message.ProcessingReport.Result);
            }else{
                numberOfResults     = 0;
            }
        </CFSCRIPT>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" BGCOLOR="##F3F2EB">
            <TR>
                <TD WIDTH="1%">thisXMLFileName</TD>
                <TD WIDTH="1%">#thisXMLFileName#</TD>
                <TD WIDTH="98%" ROWSPAN="9"></TD>
            </TR>
            <TR>
                <TD>MessageType</TD>
                <TD>#MessageType#</TD>
            </TR>
            <TR>
                <TD>DocumentTransactionID</TD>
                <TD>#DocumentTransactionID#</TD>	
            </TR>
            <TR>
                <TD>StatusCode</TD>
                <TD>#StatusCode#</TD>	
            </TR>
            <TR>
                <TD>MessagesProcessed</TD>
                <TD>#MessagesProcessed#</TD>	
            </TR>
            <TR>
                <TD>MessagesSuccessful</TD>
                <TD>#MessagesSuccessful#</TD>	
            </TR>
            <TR>
                <TD>MessagesWithError</TD>
                <TD>#MessagesWithError#</TD>	
            </TR>
            <TR>
                <TD>MessagesWithWarning</TD>
                <TD>#MessagesWithWarning#</TD>		
            </TR>
            <TR>
                <TD>numberOfResults</TD>
                <TD>#numberOfResults#</TD>	
            </TR>
            <CFIF MessagesProcessed NEQ MessagesSuccessful>
                <TR>
                    <TD COLSPAN="2">
                        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" ALIGN="center">
                            <TR>
                            	<TD>MessageID</TD>
                            	<TD>ResultCode</TD>
                            	<TD>ResultMessageCode</TD>
                            	<TD>ResultDescription</TD>
                            	<TD>SKU</TD>
                            </TR>
                            <!--- loop through errors in each file --->
                            <CFLOOP FROM="1" INDEX="i" TO="#numberOfResults#">
                                <CFSCRIPT>
                                    MessageID           = thisRoot.Message.ProcessingReport.Result[i].MessageID.XmlText;
                                    ResultCode          = thisRoot.Message.ProcessingReport.Result[i].ResultCode.XmlText;
                                    ResultMessageCode   = thisRoot.Message.ProcessingReport.Result[i].ResultMessageCode.XmlText;
                                    ResultDescription   = thisRoot.Message.ProcessingReport.Result[i].ResultDescription.XmlText; 
                                    //searchElements_orders   = XmlSearch(thisXMLfile_parsed, "/AmazonOrderID/FulfillmentDate/CarrierCode/ShipperTrackingNumber/AmazonOrderItemCode/Quantity");
                                    //searchElements_products = XmlSearch(thisXMLfile_parsed, "/SKU");
                                    if(structKeyExists(thisRoot.Message.ProcessingReport.Result[i], "AdditionalInfo")){
                                        SKU = thisRoot.Message.ProcessingReport.Result[i].AdditionalInfo.SKU.XmlText; 
                                    }else{
                                        SKU = 'no sku?';
                                    }
                                </CFSCRIPT>
                                <TR>
                                	<TD STYLE=";color:red">#MessageID#</TD>
                                	<TD STYLE=";color:red">#ResultCode#</TD>
                                	<TD>#ResultMessageCode#</TD>
                                	<TD STYLE="white-space:normal">#ResultDescription#</TD>
                                	<TD STYLE="white-space:normal">#SKU#</TD>
                                    <CFIF SKU NEQ "no sku?">
                                        <CFQUERY NAME="q_checkIfAlreadyThere" DATASOURCE="#application.bhs_inventory1#">
                                            SELECT *
                                            FROM tb_sellerCentral_failedProductCfm
                                            WHERE vc_sku = '#SKU#'
                                        </CFQUERY>
                                        <CFIF q_checkIfAlreadyThere.RecordCount EQ 0>
                                            <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                                                INSERT tb_sellerCentral_failedProductCfm(
                                                    vc_sku,
                                                    vc_errorMessage
                                                    )
                                                VALUES(
                                                    '#SKU#',
                                                    '#ResultDescription#'
                                                    )
                                            </CFQUERY>
                                        <CFELSE>
                                            <CFOUTPUT>#SKU#</CFOUTPUT> already in tb_sellerCentral_failedProductCfm
                                        </CFIF>                                           
                                    </CFIF>
                                </TR>
                                <CFIF structKeyExists(thisRoot.Message.MessageID,"OrderFulfillment")>                                
                                                <CFTRY><!--- no longer need this try/catch --->
                                                    <CFLOOP QUERY="list_sentFolder">
                                                        <CFIF Right(name,10) EQ DocumentTransactionID>
                                                            <CFSET thePath = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\sent\">
                                                            <CFSET thisXMLFileName = name>
                                                            <CFSET thisXMLFileFullPath = thePath & thisXMLFileName>
                                                            
                                                            <CFFILE ACTION="READ" FILE="#thisXMLFileFullPath#" VARIABLE="thisXMLfile">
                                                            
                                                            <CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)> 
                                                            <CFSET thisRoot2 = thisXMLfile_parsed.AmazonEnvelope>
                                                                <CFSCRIPT>
                                                                    AmazonOrderID           = thisRoot2.Message[MessageID].OrderFulfillment.AmazonOrderID.XmlText;
                                                                    FulfillmentDate         = thisRoot2.Message[MessageID].OrderFulfillment.FulfillmentDate.XmlText;
                                                                    CarrierCode             = thisRoot2.Message[MessageID].OrderFulfillment.FulfillmentData.CarrierCode.XmlText;
                                                                    ShipperTrackingNumber   = thisRoot2.Message[MessageID].OrderFulfillment.FulfillmentData.ShipperTrackingNumber.XmlText;
                                                                    AmazonOrderItemCode     = thisRoot2.Message[MessageID].OrderFulfillment.Item.AmazonOrderItemCode.XmlText;
                                                                    Quantity                = thisRoot2.Message[MessageID].OrderFulfillment.Item.Quantity.XmlText;
                                                                </CFSCRIPT>
                                                                <TR>
                                                                	<TD STYLE=";color:red" COLSPAN="4">
                                                                        <A HREF="admin_orders.cfm?thisInvoiceNumber=#AmazonOrderID#" TARGET="frame_admin">#AmazonOrderID#</A>&nbsp;&nbsp;<!--- #FulfillmentDate#, #CarrierCode#,  --->#ShipperTrackingNumber#, &nbsp;&nbsp;#AmazonOrderItemCode#, &nbsp;&nbsp;#Quantity#</TD>
                                                                </TR><!--- 
                                                                <CFMAIL TO="bhs<service@BuyHardwareSupplies.com>"
                                                                        BCC="BHS Server<tbilbao@BuyHardwareSupplies.com>"                                                
                                                                        FROM="BHS Server - XML Processing Reports<tbilbao@BuyHardwareSupplies.com>"
                                                                        SUBJECT="Error when placing amz order #AmazonOrderID# !"
                                                                        TYPE="HTML">
                                                                        (automatically sent from the BHS server)<BR><BR>
                                                                        <!--- Who goofed? --->  Look up this order in the admin:<BR><BR>
                                                                        amz Order ID: #AmazonOrderID#<BR>
                                                                        Quantity: #Quantity#<BR>
                                                                        ShipperTrackingNumber: #ShipperTrackingNumber#<BR>
                                                                        AmazonOrderItemCode: #AmazonOrderItemCode#<BR>
                                                                        <BR><BR>
                                                                        amz says the error message was:<BR><BR>
                                                                        "#ResultDescription#"<BR><BR>
                                                                        (This occured when sending qty, SKU, UPS tracking numbers to amz from the SOL via XML.)<BR><BR>
                                                                        Don't forget to associate with order,
                                                                        --Tony
                                                                </CFMAIL> --->
                                                                <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\errors_some\">
                                                            </CFIF>
                                                        </CFLOOP>
                                                    <CFCATCH TYPE="Any">
                                                        <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\errors_other\">
                                                            <TR>
                                                                <TD COLSPAN="4" STYLE="white-space:normal;color:red">
                                                                    try/catch caught: failed at root2 values--AmazonOrderID, etc--not all were there<BR>
                                                                    <CFOUTPUT>
                                                                        #thePath#<BR>
                                                                        #thisXMLFileName#
                                                                        <HR NOSHADE COLOR="Blue">
                                                                    </CFOUTPUT>
                                                                    <CFEXIT>
                                                                    </TD>		
                                                            </TR>
                                                    </CFCATCH>
                                                </CFTRY><!--- 
                                <CFELSE>
                                    <TR><TD COLSPAN="5">failed at root2 values--AmazonOrderID, etc--not all were there</TD></TR><BR> --->
                                </CFIF>
                            </CFLOOP>
                        </TABLE></TD>		
                </TR>
                <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\errors_some\">
            <CFELSEIF MessagesProcessed EQ 0 OR MessagesSuccessful EQ 0>
                <TR>
                    <TD COLSPAN="3" STYLE="white-space:normal;color:red"><!--- 
                        <CFMAIL TO="bhs<tbilbao@BuyHardwareSupplies.com>"
                                FROM="BHS Server<tony@rpcpackaging.com>"
                                SUBJECT="all had errors"
                                TYPE="HTML">
                                #thisXMLFileName#
                        </CFMAIL> --->
                        <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\errors_allHadErrors\">
                        all had errors. #thisXMLFileName#, emailed tony and  moved to processingreports\emailedAboutErrors</TD>		
                </TR>
            <CFELSE>
                <TR>
                    <TD COLSPAN="3" STYLE="white-space:normal;color:green">
                        <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\allSet\">
                        no errors.<BR>
                        #thisXMLFileName# was moved to E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\processingreports\allSet\</TD>		
                </TR>
            </CFIF>
        </TABLE>
        <BR>
    
        <CFSET counter_processingFiles = counter_processingFiles + 1><!--- 
        <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\Amazon\MerchantTransport\DocumentTransport\production\done\"> --->
    </CFIF>
</CFOUTPUT>


<CFOUTPUT>
There were #counter_processingFiles# PROCESSING files <!--- from
#thisXMLFileFullPath#<BR> 
were moved to "done"<BR>
end orderReport--->
</CFOUTPUT>

