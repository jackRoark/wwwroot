<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFPARAM NAME="customerPON" DEFAULT="">
<CFPARAM NAME="stockNumber" DEFAULT="">
<CFPARAM NAME="ordQty" DEFAULT="">
<CFPARAM NAME="createDate_left" DEFAULT="">
<CFPARAM NAME="createDate_right" DEFAULT="">
<CFPARAM NAME="upsTrackingN" DEFAULT="">
<CFPARAM NAME="totalCost" DEFAULT="">
<CFPARAM NAME="shippingPickupInfo" DEFAULT="">
<CFPARAM NAME="orderNumber" DEFAULT="">
<CFPARAM NAME="logonID" DEFAULT="">
<CFPARAM NAME="aceInvoiceNumber" DEFAULT="">


<CFIF IsDefined("FORM.customerPON")>
    <CFQUERY NAME="q_searchSOA" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_specialOrderListings
        WHERE 1 = 1
            
        <CFIF FORM.customerPON NEQ "">
            AND (vc_customerPON LIKE '%#Trim(FORM.customerPON)#%' OR vc_commentsStorePON LIKE '%#Trim(FORM.customerPON)#%')
        </CFIF>
        <CFIF FORM.stockNumber NEQ "">
            AND vc_stockNumber LIKE '#Trim(FORM.stockNumber)#%'
        </CFIF>
        <CFIF FORM.ordQty NEQ "">
            AND in_ordQty = #Trim(FORM.ordQty)#
        </CFIF>
        
        <CFIF FORM.createDate_left NEQ "">
            AND dt_createDate > '#Trim(FORM.createDate_left)#'
        </CFIF>
        <CFIF FORM.createDate_right NEQ "">
            AND dt_createDate < '#Trim(FORM.createDate_right)#'
        </CFIF>
        <CFIF FORM.upsTrackingN NEQ "">
            AND ch_upsTrackingN LIKE '%#Trim(FORM.upsTrackingN)#%'
        </CFIF>   
         
        <CFIF FORM.totalCost NEQ "">
            AND sm_totalCost = #Trim(FORM.totalCost)#
        </CFIF>
        <CFIF FORM.shippingPickupInfo NEQ "">
            AND vc_shippingPickupInfo LIKE '%#Trim(FORM.shippingPickupInfo)#%'
        </CFIF>
        <CFIF FORM.orderNumber NEQ "">
            AND ch_orderNumber LIKE '%#Trim(FORM.orderNumber)#%'
        </CFIF>
        <CFIF FORM.logonID NEQ "">
            AND vc_logonID = '#Trim(FORM.logonID)#'
        </CFIF>
        <CFIF FORM.aceInvoiceNumber NEQ "">
            AND vc_aceInvoiceNumber_acenet LIKE '%#Trim(FORM.aceInvoiceNumber)#%'
        </CFIF><!--- 
        ORDER BY sm_totalCost --->
        ORDER BY dt_createDate
    </CFQUERY>
    
    
    
    <CFSET customerPON = "#Trim(FORM.customerPON)#">
    <CFSET stockNumber = "#Trim(FORM.stockNumber)#">
    <CFSET ordQty = "#Trim(FORM.ordQty)#">
    <CFSET createDate_left = "#Trim(FORM.createDate_left)#">
    <CFSET createDate_right = "#Trim(FORM.createDate_right)#">
    <CFSET upsTrackingN = "#Trim(FORM.upsTrackingN)#">
    <CFSET totalCost = #Trim(FORM.totalCost)#>
    <CFSET shippingPickupInfo = "#Trim(FORM.shippingPickupInfo)#">
    <CFSET orderNumber = "#Trim(FORM.orderNumber)#">
    <CFSET logonID = "#Trim(FORM.logonID)#">
    <CFSET aceInvoiceNumber = "#Trim(FORM.aceInvoiceNumber)#">
</CFIF>

<HEAD>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
<STYLE>INPUT{font-family:tahoma;font-size:11px}
    TD{background-color:white}
    .grayed{color:gray}
</STYLE>
</HEAD>
<CFIF IsDefined("FORM.customerPON")>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR>
        <TD CLASS="solHeaders">Customer P.O.#</TD>
        <TD>Stock Number</TD>
        <TD>RSC</TD>
        <TD>Ord Qty</TD>
        <TD>Create Date</TD>
        <TD>Extract Date</TD>
        <TD>Shipping Method</TD>
        <TD>UPS Code</TD>
        <TD>UPS Tracking #</TD>
        <TD>Total Cost</TD>
        <TD>Shipping/Pickup Info</TD>
        <TD>Order Num</TD>
        <TD>Comments/Store P.O.#</TD>
        <TD>Logon ID</TD>
        <TD>Ace Invoice #</TD>
        </TR>
    <CFOUTPUT QUERY="q_searchSOA">
        
        <TR>
        <TD>
            <A HREF="admin_orders.cfm?thisInvoiceNumber=#vc_commentsStorePON#&dontLoad" TARGET="frame_admin">#vc_customerPON#</A></TD>
        <TD><A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_stockNumber#" TARGET="_blank">#vc_stockNumber#</A></TD>
        <TD>#ch_rsc#</TD>
        <TD>#in_ordQty#</TD>
        <TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD>
        <TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD>
        <TD>#vc_shippingMethod#</TD>
        <TD>#ch_upsCode#</TD>
        <TD> <A HREF="http://wwwapps.ups.com/etracking/tracking.cgi?UPS_HTML_License=1B77E906C047B1A2&UPS_HTML_Version=3.0&TypeOfInquiryNumber=T&IATA=us&Lang=eng&nonUPS_title=UPS+Tracking&InquiryNumber1=#ch_upsTrackingN#" TARGET="_blank">#ch_upsTrackingN#</A></TD>
        <TD>#cleanFormat(sm_totalCost)#</TD>
        <TD>#vc_shippingPickupInfo#</TD>
        <TD>#ch_orderNumber#</TD>
        <TD>
            <A HREF="admin_orders.cfm?thisInvoiceNumber=#vc_commentsStorePON#&dontLoad" TARGET="frame_admin">#vc_commentsStorePON#</A></TD>
        <TD>#vc_logonID#</TD>
        <TD>#vc_aceInvoiceNumber_acenet#</TD>
        </TR>

    </CFOUTPUT>
</TABLE>
</CFIF>
<A HREF="admin_searchOrders.cfm" STYLE="color:red">new search</A>
<FORM METHOD="post">
<CFOUTPUT>
    <BR>
	<TABLE CELLPADDING="3" CELLSPACING="1" BORDER="0" BGCOLOR="cccccc">
		<TR>
			<TD COLSPAN="3" ALIGN="center" STYLE="background-color:ffefd5"><B>SEARCH: &nbsp;Special Order Listing (acenet2)</B><BR>(orders already placed)</TD>
		</TR>
		<TR STYLE="color:navy">
			<TD>&nbsp;</TD>
			<TD>
				&nbsp;</TD>
			<TD>example</TD>
		</TR>
		<TR>
			<TD>customerPON</TD>
			<TD>
				<INPUT TYPE="Text" NAME="customerPON" MAXLENGTH="19" VALUE="#customerPON#"></TD>
			<TD>50001165 or 058-3956907-2025126<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>stockNumber</TD>
			<TD>
				<INPUT TYPE="Text" NAME="stockNumber" MAXLENGTH="7" VALUE="#stockNumber#"></TD>
			<TD>2536985<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>ordQty</TD>
			<TD>
				<INPUT TYPE="Text" NAME="ordQty" VALUE="#ordQty#"></TD>
			<TD>12</TD>
		</TR>
		<TR>
			<TD>createDate_left</TD>
			<TD>
				<INPUT TYPE="Text" NAME="createDate_left" VALUE="#createDate_left#"></TD>
			<TD>4/3/06</TD>
		</TR>
		<TR>
			<TD>createDate_right</TD>
			<TD>
				<INPUT TYPE="Text" NAME="createDate_right" VALUE="#createDate_right#"></TD>
			<TD>5/4/07</TD>
		</TR>
		<TR>
			<TD>upsTrackingN</TD>
			<TD>
				<INPUT TYPE="Text" NAME="upsTrackingN" MAXLENGTH="18" VALUE="#upsTrackingN#"></TD>
			<TD>1Z7214710340700291<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>totalCost</TD>
			<TD>
				<INPUT TYPE="Text" NAME="totalCost" VALUE="#totalCost#"></TD>
			<TD>2.99<SPAN CLASS="grayed"> (total cost for a single line)</SPAN></TD>
		</TR>
		<TR>
			<TD>shippingPickupInfo</TD>
			<TD>
				<INPUT TYPE="Text" NAME="shippingPickupInfo" VALUE="#shippingPickupInfo#"></TD>
			<TD><SPAN CLASS="grayed">Customer Name (not "Attention to")</SPAN><BR>"MEDIA SOLUTIONS" or "John Hicks"<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>orderNumber</TD>
			<TD>
				<INPUT TYPE="Text" NAME="orderNumber" VALUE="#orderNumber#"></TD>
			<TD>R0860905300031<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>logonID</TD>
			<TD>
				<INPUT TYPE="Text" NAME="logonID" VALUE="#logonID#"></TD>
			<TD>hfloyd OR profit11</TD>
		</TR>
		<TR>
			<TD>aceInvoiceNumber</TD>
			<TD>
				<INPUT TYPE="Text" NAME="aceInvoiceNumber" VALUE="#aceInvoiceNumber#"></TD>
			<TD>09053C6R31</TD>
		</TR>
		<TR>
			<TD></TD>
			<TD ALIGN="center">
				<INPUT TYPE="Submit" VALUE="search"></TD>
			<TD></TD>
		</TR>
	</TABLE>
</CFOUTPUT>
</FORM>
