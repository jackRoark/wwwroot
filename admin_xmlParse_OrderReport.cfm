<!--- ==========================================================================

Template:           admin_xmlParse_OrderReport.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/29/2006 

Description:        admin_xmlParse_OrderReport.cfm and 
                    admin_xmlBuild_OrderAcknowledgement.cfm  in one

Notes:              if order is not db, and lines are, order can still be updated
                    but not vice versa 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<meta http-equiv="refresh" content="1200;<!---  url=template_yourAccount.cfm?logout&sessionTimedOut --->">
<TITLE>admin_xmlParse_OrderReport.cfm</TITLE>
<STYLE>BODY,TD{font-size:9px;font-family:verdana;white-space:nowrap}</STYLE>
<!---get all xml files in reports folder--->
<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\reports" NAME="reportsFolder" SORT="DATELASTMODIFIED">
<BR><CFOUTPUT>## of XML files: #reportsFolder.RecordCount# (including Settlement Reports)</CFOUTPUT><BR><BR>

<!---loop through each xml file in folder --->
<CFSET counter_orderFiles = 0>
<CFOUTPUT QUERY="reportsFolder">
    <CFIF Left(name,5) IS "ORDER">
        <CFSET thePath = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\reports\">
        <CFSET thisXMLFileName = name>
        <CFSET thisXMLFileFullPath = thePath & thisXMLFileName>
        
        <CFFILE ACTION="READ" FILE="#thisXMLFileFullPath#" VARIABLE="thisXMLfile">
        
        <CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)>
        <CFSET thisRoot = thisXMLfile_parsed.AmazonEnvelope>
        <CFSET numberOfOrders = ArrayLen(thisXMLfile_parsed.AmazonEnvelope.Message)>
        <B>## of orders in #thisXMLFileName#: #numberOfOrders#</B><BR>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
            <TR>
                <TD>AmazonOrderID</TD>
                <TD>AmazonSessionID</TD>
                <TD>OrderDate</TD>
                <TD>OrderPostedDate</TD>
                <TD>BuyerEmailAddress</TD>
                <TD>BuyerName</TD>
                <TD>BuyerPhoneNumber</TD>
                <TD>FulfillmentServiceLevel</TD>
                <TD>amz_Name</TD>
                <TD>AddressFieldOne</TD>
                <TD>AddressFieldTwo</TD>
                <TD>AddressFieldThree</TD>
                <TD>City</TD>
                <TD>StateOrRegion</TD>
                <TD>PostalCode</TD>
                <TD>PhoneNumber</TD>
                <TD>xmlFileName</TD>
                <TD>b_isLateOrder</TD>
                <TD>b_isFulfilled1_justShipConfirmed</TD>
                <TD>b_isFulfilled2_mitTrackingNumberAsWell</TD>
            </TR>
        <!--- loop through orders in each file --->
        <CFLOOP FROM="1" INDEX="i" TO="#numberOfOrders#">
                <CFSCRIPT>
                    AmazonOrderID            = "#thisRoot.Message[i].OrderReport.AmazonOrderID.XmlText#";
                    AmazonSessionID          = "#thisRoot.Message[i].OrderReport.AmazonSessionID.XmlText#";
                    OrderDate                = "#thisRoot.Message[i].OrderReport.OrderDate.XmlText#";
                    OrderPostedDate          = "#thisRoot.Message[i].OrderReport.OrderPostedDate.XmlText#";
                    
                    BuyerEmailAddress        = "#thisRoot.Message[i].OrderReport.BillingData.BuyerEmailAddress.XmlText#";
                    BuyerName                = "#thisRoot.Message[i].OrderReport.BillingData.BuyerName.XmlText#";
                    BuyerPhoneNumber         = "#thisRoot.Message[i].OrderReport.BillingData.BuyerPhoneNumber.XmlText#";
                    
                    FulfillmentServiceLevel  = "#thisRoot.Message[i].OrderReport.FulfillmentData.FulfillmentServiceLevel.XmlText#";
                    
                    amz_Name                 = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.Name.XmlText#";
                    
                    AddressFieldOne     = XmlSearch(thisXMLfile_parsed, "//AddressFieldOne");
                    AddressFieldTwo     = XmlSearch(thisXMLfile_parsed, "//AddressFieldTwo");
                    AddressFieldThree   = XmlSearch(thisXMLfile_parsed, "//AddressFieldThree");
                    

                    try{
                        AddressFieldOne     = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.AddressFieldOne.XmlText#";
                     }catch(any excpt){
                        AddressFieldOne = "";        
                     }
                    try{
                        AddressFieldTwo     = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.AddressFieldTwo.XmlText#";
                     }catch(any excpt){
                        AddressFieldTwo = "";        
                     } 
                    try{
                        AddressFieldThree     = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.AddressFieldThree.XmlText#";
                     }catch(any excpt){
                        AddressFieldThree = "";        
                     }      
                    
                    City                = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.City.XmlText#";
                    StateOrRegion       = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.StateOrRegion.XmlText#";
                    PostalCode          = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.PostalCode.XmlText#";
                    try{
                        PhoneNumber         = "#thisRoot.Message[i].OrderReport.FulfillmentData.Address.PhoneNumber.XmlText#";
                     }catch(any excpt){
                        PhoneNumber = "0";        
                     } 
                    
                    xmlFileName         = "#thisXMLFileName#";
                    b_isLateOrder       = 1;
                    b_isFulfilled1_justShipConfirmed = 0;
                    b_isFulfilled2_mitTrackingNumberAsWell = 0;
                </CFSCRIPT>
                <CFQUERY NAME="q_checkIfORDERExists" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_sellerCentralOrders
                    WHERE ch_AmazonOrderID = '#AmazonOrderID#'
                </CFQUERY>
                <CFIF q_checkIfORDERExists.RecordCount EQ 0>
                    <CFQUERY NAME="i_sellerCentralOrders" DATASOURCE="#application.bhsOrderInfo1#">
                        INSERT INTO tb_sellerCentralOrders(
                            ch_AmazonOrderID, 
                            ch_AmazonSessionID, 
                            ch_OrderDate, 
                            ch_OrderPostedDate, 
                            vc_BuyerEmailAddress, 
                            vc_BuyerName, 
                            vc_BuyerPhoneNumber, 
                            vc_FulfillmentServiceLevel, 
                            vc_Name,
                            vc_AddressFieldOne, 
                            vc_AddressFieldTwo,   
                            vc_AddressFieldThree,
                            vc_City,
                            vc_StateOrRegion,
                            vc_PostalCode,
                            vc_PhoneNumber,
                            vc_xmlFileName,
                            b_isLateOrder,
                            b_isFulfilled2_mitTrackingNumberAsWell,
                            b_isFulfilled1_justShipConfirmed
                            )
                        VALUES (
                            '#AmazonOrderID#',
                            '#AmazonSessionID#',
                            '#OrderDate#',
                            '#OrderPostedDate#',
                            '#BuyerEmailAddress#',
                            '#BuyerName#',
                            '#BuyerPhoneNumber#',
                            '#FulfillmentServiceLevel#',
                            '#amz_Name#',
                            '#AddressFieldOne#',
                            '#AddressFieldTwo#',
                            '#AddressFieldThree#',
                            '#City#',
                            '#StateOrRegion#',
                            '#PostalCode#',
                            '#PhoneNumber#',
                            '#xmlFileName#',
                            #b_isLateOrder#,
                            #b_isFulfilled1_justShipConfirmed#,
                            #b_isFulfilled2_mitTrackingNumberAsWell#
                            )
                    </CFQUERY>
                    <TR>
    	                <TD COLSPAN="17">inserted into tb_sellerCentralOrders</TD>
                    </TR>
                <CFELSE>
                    <TR STYLE="color:red">
    	                <TD COLSPAN="17">did NOT insert into tb_sellerCentralOrders (AmazonOrderID already existed in tb_sellerCentralOrders)</TD>
                    </TR>
                    <TR STYLE="color:red">
                </CFIF>            
                        <TD>#AmazonOrderID#</TD>
                        <TD>#AmazonSessionID#</TD>
                        <TD>#OrderDate#</TD>
                        <TD>#OrderPostedDate#</TD>
                        <TD>#BuyerEmailAddress#</TD>
                        <TD>#BuyerName#</TD>
                        <TD>#BuyerPhoneNumber#</TD>
                        <TD>#FulfillmentServiceLevel#</TD>
                        <TD>#amz_Name#</TD>
                        <TD>#AddressFieldOne#</TD>
                        <TD>#AddressFieldTwo#</TD>
                        <TD>#AddressFieldThree#</TD>
                        <TD>#City#</TD>
                        <TD>#StateOrRegion#</TD>
                        <TD>#PostalCode#</TD>
                        <TD>#PhoneNumber#</TD>
                        <TD>#xmlFileName#</TD>
                        <TD>#b_isLateOrder#</TD>
                        <TD>#b_isFulfilled1_justShipConfirmed#</TD>
                        <TD>#b_isFulfilled2_mitTrackingNumberAsWell#</TD>
                    <TD>
                    
                    <CFSET totalItems = #ArrayLen(thisRoot.Message[i].OrderReport.Item)#>
                    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
                    <TR>
                    <TD>ch_AmazonOrderItemCode</TD>
                    <TD>vc_SKU</TD>
                    <TD>vc_Title</TD>
                    <TD>in_Quantity</TD>
                    <TD>sm_Principal</TD>
                    <TD>sm_Shipping</TD>
                    <TD>sm_Commission</TD></TR>
                    <CFLOOP FROM="1" INDEX="j" TO="#totalItems#">
                        <CFSCRIPT>
                            ch_AmazonOrderItemCode = "#thisRoot.Message[i].OrderReport.Item[j].AmazonOrderItemCode.XmlText#";
                            vc_SKU                 = "#thisRoot.Message[i].OrderReport.Item[j].SKU.XmlText#";
                            vc_Title               = "#thisRoot.Message[i].OrderReport.Item[j].Title.XmlText#";
                            in_Quantity            = #thisRoot.Message[i].OrderReport.Item[j].Quantity.XmlText#;
                            
                            sm_Principal = #thisRoot.Message[i].OrderReport.Item[j].ItemPrice.Component[1].Amount.XmlText#;
                            sm_Shipping  = #thisRoot.Message[i].OrderReport.Item[j].ItemPrice.Component[2].Amount.XmlText#;
                            
                            sm_Commission = #thisRoot.Message[i].OrderReport.Item[j].ItemFees.Fee.Amount.XmlText#;
                        </CFSCRIPT>
                        <CFQUERY NAME="q_checkIfITEMExist" DATASOURCE="#application.bhsOrderInfo1#">
                            SELECT *
                            FROM tb_sellerCentralOrderLines
                            WHERE ch_AmazonOrderItemCode = '#ch_AmazonOrderItemCode#'
                            AND  vc_SKU = '#vc_SKU#'
                        </CFQUERY>
                        <CFIF q_checkIfITEMExist.RecordCount EQ 0>
                            <CFQUERY NAME="i_sellerCentralOrderLines" DATASOURCE="#application.bhsOrderInfo1#">
                                INSERT INTO tb_sellerCentralOrderLines(
                                    fk_orderID,
                                    ch_AmazonOrderItemCode, 
                                    vc_SKU, 
                                    vc_Title, 
                                    in_Quantity, 
                                    sm_Principal, 
                                    sm_Shipping, 
                                    sm_Commission
                                    )
                                VALUES (
                                    IDENT_CURRENT('tb_sellerCentralOrders'),
                                    '#ch_AmazonOrderItemCode#',
                                    '#vc_SKU#',
                                    '#vc_Title#',
                                    #in_Quantity#,
                                    #sm_Principal#,
                                    #sm_Shipping#,
                                    #sm_Commission#
                                    )
                            </CFQUERY>
                            <TR>
	                            <TD COLSPAN="7">inserted into tb_sellerCentralOrderLines</TD>
                            </TR>
                            <TR>
                        <CFELSE>
                            <TR STYLE="color:red">
	                            <TD COLSPAN="7">
                                did not UPDATE tb_sellerCentralOrderLines because this order was already in.
                                
                                <!--- updated  fk_orderID only in tb_sellerCentralOrderLines from #q_checkIfITEMExist.fk_orderID# to
                                <CFQUERY NAME="i_sellerCentralOrderLines" DATASOURCE="#application.bhsOrderInfo1#">
                                    UPDATE tb_sellerCentralOrderLines
                                    SET fk_orderID = '#q_checkIfORDERExists.pk_sellerCentralOrderID#'  
                                    WHERE ch_AmazonOrderItemCode = '#ch_AmazonOrderItemCode#'
                                    AND  vc_SKU = '#vc_SKU#'                              
                                </CFQUERY>
                                <CFQUERY NAME="q_newFK" DATASOURCE="#application.bhsOrderInfo1#">
                                    SELECT fk_orderID
                                    FROM tb_sellerCentralOrderLines
                                    WHERE ch_AmazonOrderItemCode = '#ch_AmazonOrderItemCode#'
                                    AND  vc_SKU = '#vc_SKU#'
                                </CFQUERY>
                                #q_newFK.fk_orderID# --->
                            </TD>
                            </TR>
                            <TR STYLE="color:red">
                        </CFIF>
                            <TD>#ch_AmazonOrderItemCode#</TD>
                            <TD>#vc_SKU#</TD>
                            <TD>#vc_Title#</TD>
                            <TD>#in_Quantity#</TD>
                            <TD>#sm_Principal#</TD>
                            <TD>#sm_Shipping#</TD>
                            <TD>#sm_Commission#</TD></TR>
                    </CFLOOP>
                    </TD></TR></TABLE>
        </CFLOOP>
        </TD></TR></TABLE>
    
        <CFSET counter_orderFiles = counter_orderFiles + 1>
        <CFFILE ACTION="MOVE" SOURCE="#thisXMLFileFullPath#" DESTINATION="E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\done\">
    </CFIF>
</CFOUTPUT>
<CFOUTPUT>
#counter_orderFiles# ORDER files from<!--- 
#thisXMLFileFullPath#<BR> --->
were moved to "done"<BR>
end orderReport
</CFOUTPUT>
<HR>
start orderAcknowledgement<BR><BR>

<CFINCLUDE TEMPLATE="admin_xmlBuild_OrderAcknowledgement.cfm">
