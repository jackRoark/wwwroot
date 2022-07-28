<!--- ==========================================================================

Template:           admin_upsTnRequest.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              tags UPS, tracking, order info, 

*******************************************************************************
*******************************************************************************
***************************     old   version  ********************************
***************************                    ********************************
***************************                    ********************************
***************************                    ********************************
***************************                    ********************************
*******************************************************************************
*******************************************************************************
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_phoneFormat.inc">
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
<CFQUERY NAME="q_getAllInfo" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings, tb_mwsOrders
    WHERE vc_commentsStorePON = '#URL.thisInvoiceNumber#'
    AND vc_commentsStorePON = ch_AmazonOrderId
</CFQUERY>
<CFQUERY NAME="q_rscEmail" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_rscContacts
    WHERE ch_rsc = '#q_getAllInfo.ch_rsc#'
    AND b_firstChoice = 1
</CFQUERY>
<CFQUERY NAME="q_desc" DATASOURCE="#application.bhs_inventory1#">
    SELECT vc_shortDesc
    FROM tb_detail6
    WHERE vc_sku = '#q_getAllInfo.vc_stockNumber#'
    
</CFQUERY>
<!---
<SPAN STYLE="font-family:arial;font-size:10pt">For the order below, the UPS tracking number isn't coming up on Acenet. Could you please send it to me when you get a chance?<BR><BR></SPAN>
---><!---
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1">
        <TR>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Customer P.O.#</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Stock Number</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">RSC</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Ord Qty</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Create Date</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Extract Date</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Shipping Method</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">UPS Code</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Total Cost</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Shipping/Pickup Info</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Order Num</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Comments/Store P.O.#</TD>
        <TD STYLE="font-family:verdana;font-size:10px;color:navy">Ace Invoice #</TD>
        </TR>
    <CFOUTPUT QUERY="q_getAllInfo">
        <TR>
            <TD STYLE="font-family:verdana;font-size:10px">#vc_customerPON#</TD>
            <TD STYLE="font-family:verdana;font-size:10px">#vc_stockNumber#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#ch_rsc#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#in_ordQty#</TD>
            <TD STYLE="font-family:verdana;font-size:10px">#DateFormat(dt_createDate,"mm/dd/yy")#</TD>
            <TD STYLE="font-family:verdana;font-size:10px">#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#vc_shippingMethod#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#ch_upsCode#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#DecimalFormat(sm_totalCost)#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#vc_shippingPickupInfo#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#ch_orderNumber#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#vc_commentsStorePON#</TD>
        	<TD STYLE="font-family:verdana;font-size:10px">#vc_aceInvoiceNumber#</TD>
       </TR>
    </CFOUTPUT>
</TABLE>--->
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
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
<SPAN STYLE="font-family:verdana;font-size:10px">
<STYLE>INPUT{font-family:verdana;font-size:10px;width:400}</STYLE>
<CFIF q_getAllInfo.ch_rsc NEQ "J">
    <CFOUTPUT QUERY="q_rscEmail">
        Requestor: <INPUT TYPE="text" NAME="requestor" ID="requestor" VALUE="#nvc_email#" READONLY CLASS="address" onClick="copyToClipBoard(this)"><BR>
    </CFOUTPUT>
    
        <HR>
        Subject: <INPUT TYPE="text" NAME="requestor" ID="requestor" VALUE="Acenet missing tracking #s (<CFOUTPUT>#q_getAllInfo.vc_commentsStorePON#</CFOUTPUT>)" READONLY CLASS="address" onClick="copyToClipBoard(this)"><BR>
        <HR>
    <CFOUTPUT QUERY="q_rscEmail">
        Hi #vc_firstName#,<BR>
    </CFOUTPUT>
        <BR>
        May I please have the UPS tracking number for the SOA order below?  It's 
        coming up blank on Acenet.<BR><BR>
    
    <CFIF q_getAllInfo.RecordCount GT 1>
        <SPAN STYLE="color:red">More than one "SOA ORDER DETAILS" was returned!  Make sure to copy and paste the correct one.<BR><BR></SPAN>
    </CFIF>
        
    <CFOUTPUT QUERY="q_getAllInfo">       
--------------SOA ORDER DETAILS------------------------------------------------<BR>
ORDER##:&nbsp;&nbsp;#ch_orderNumber#<BR>
PO##:&nbsp;&nbsp;#vc_customerPON#<BR>
SKU:&nbsp;&nbsp;#vc_stockNumber#<BR>
QTY:&nbsp;&nbsp;#in_ordQty#<BR>
DESC:&nbsp;&nbsp;#q_desc.vc_shortDesc#<BR>
RSC:&nbsp;&nbsp;#ch_rsc#<BR>
Create Date:&nbsp;&nbsp;#DateFormat(dt_createDate,"mm/dd/yy")#<BR>
Extract Date:&nbsp;&nbsp;#DateFormat(dt_ExtractDate,"mm/dd/yy")#<BR>
Shipping Method:&nbsp;&nbsp;#vc_shippingMethod#<BR>
Invoice ##: #vc_aceInvoiceNumber_acenet#<BR>
Tracking ##: #ch_upsTrackingN#<BR><BR><!--- 
        UPS Code:&nbsp;&nbsp;#ch_upsCode#<BR>
Total Cost:&nbsp;&nbsp;#DecimalFormat(sm_totalCost)#<BR> --->
SHIP TO:<BR>
#vc_shippingPickupInfo#<BR><!--- 
        Comments/Store P.O.##:&nbsp;&nbsp;#vc_commentsStorePON#<BR>
        Ace Invoice ##:&nbsp;&nbsp;#vc_aceInvoiceNumber_acenet#<BR> ---><!--- 
vc_name#vc_Name#<BR>not showing! wtf? --->
#vc_AddressLine1#<BR>
<CFIF vc_AddressLine2 NEQ "">
    #vc_AddressLine2#<BR>
</CFIF>    
<CFIF vc_AddressLine3 NEQ "">
    #vc_AddressLine3#<BR>
</CFIF>    
#vc_City#, #vc_StateOrRegion# #vc_PostalCode#<BR>
#phoneFormat(vc_Phone)#<BR>
----------------------------------------------------------------------------------------------<BR><BR>
Thanks!<BR>
--Tony<BR>
(617) 415-1888<BR>
Store 9053F
    </CFOUTPUT>
<CFELSE>
    <CFOUTPUT>    
        <OL>
        	<LI>Call 804.504.7400</LI>
        	<LI>"Hi, Customer Service, please."</LI>
        	<LI>"Hi, this is xxxx from Store 9053, how's it going!"</LI>
        	<LI>"I need a tracking number for an SOA that isn't coming up on Acenet."</LI>
        	<LI>It was extracted on #DateFormat(q_getAllInfo.dt_ExtractDate,"mm/dd/yy")#</LI>            
                <OL>
                	<LI>Ace Number:&nbsp;&nbsp;#q_getAllInfo.vc_stockNumber#</LI>
                	<LI>"#q_getAllInfo.ch_rsc#" Order Number:&nbsp;&nbsp;#q_getAllInfo.ch_orderNumber#</LI>
                	<LI>Customer's name: #q_getAllInfo.vc_shippingPickupInfo#</LI>
                </OL><FORM METHOD="post" ONSUBMIT="popWindow('http://wwwapps.ups.com/WebTracking/processInputRequest?sort_by=status&tracknums_displayed=1&TypeOfInquiryNumber=T&loc=en_US&InquiryNumber1=' + this.text_tN.value,'win_ups','800','800')">
        	<LI>If they're giving it to you now:
                <OL>
                	<LI>Enter it here, as they give it to you and ask them to hold on while you check it: 
                    <INPUT TYPE="Text" NAME="text_tN" VALUE="" STYLE="border:1px solid green;font:tahoma 10px;width:150px">
                    </FORM>
                    </LI>
                </OL>    
        	<LI>If they're calling back:
                <OL>
                	<LI>Give them this number 617.415.1888 
                	<LI>Record in notes that rsc-J is calling back on [m/dd] 
                </OL></LI>
        </OL>
     </CFOUTPUT>  <BR><BR><BR>
    <CFOUTPUT QUERY="q_getAllInfo">       
        ------SOA ORDER DETAILS------<BR>
        Customer P.O.##:&nbsp;&nbsp;#vc_customerPON#<BR>
    	Stock Number:&nbsp;&nbsp;#vc_stockNumber#<BR>
    	RSC:&nbsp;&nbsp;#ch_rsc#<BR>
    	Ord Qty:&nbsp;&nbsp;#in_ordQty#<BR>
    	Create Date:&nbsp;&nbsp;#DateFormat(dt_createDate,"mm/dd/yy")#<BR>
    	Extract Date:&nbsp;&nbsp;#DateFormat(dt_ExtractDate,"mm/dd/yy")#<BR>
    	Shipping Method:&nbsp;&nbsp;#vc_shippingMethod#<BR>
    	UPS Code:&nbsp;&nbsp;#ch_upsCode#<BR>
    	Total Cost:&nbsp;&nbsp;#DecimalFormat(sm_totalCost)#<BR>
    	Shipping/Pickup Info:&nbsp;&nbsp;#vc_shippingPickupInfo#<BR>
    	Order Num:&nbsp;&nbsp;#ch_orderNumber#<BR>
    	Comments/Store P.O.##:&nbsp;&nbsp;#vc_commentsStorePON#<BR>
    	Ace Invoice ##:&nbsp;&nbsp;#vc_aceInvoiceNumber_acenet#<BR>
        ------------------------------------<BR><BR>
    </CFOUTPUT>
</CFIF>
    
    
<HR><!---
<SPAN STYLE="font-family:arial;font-size:10pt">Thanks!</SPAN>--->
<BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR>