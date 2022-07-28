<!--- ==========================================================================

Template:           admin_returns_searchOrders.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/4/2008  

Description:        

Notes:              from admin_searchOrders.cfm

                    confirm order qty 
                        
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
        WHERE 1=1 <!--- dt_createDate > '5/1/2008' --->
            
        <CFIF FORM.customerPON NEQ "">
            AND (vc_customerPON LIKE '%#Trim(FORM.customerPON)#%' OR vc_commentsStorePON LIKE '%#Trim(FORM.customerPON)#%')
        </CFIF>
        <CFIF FORM.stockNumber NEQ "">
            AND vc_stockNumber LIKE '#Trim(FORM.stockNumber)#%'
        </CFIF><!---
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
        </CFIF> --->
        <CFIF FORM.shippingPickupInfo NEQ "">
            AND vc_shippingPickupInfo LIKE '%#Trim(FORM.shippingPickupInfo)#%'
        </CFIF>
        <CFIF FORM.orderNumber NEQ "">
            AND ch_orderNumber LIKE '%#Trim(FORM.orderNumber)#%'
        </CFIF><!--- 
        <CFIF FORM.logonID NEQ "">
            AND vc_logonID = '#Trim(FORM.logonID)#'
        </CFIF>
        <CFIF FORM.aceInvoiceNumber NEQ "">
            AND vc_aceInvoiceNumber_acenet LIKE '%#Trim(FORM.aceInvoiceNumber)#%'
        </CFIF> ---><!--- 
        ORDER BY sm_totalCost --->
        ORDER BY dt_createDate
    </CFQUERY>
    
    
    
    <CFSET customerPON = "#Trim(FORM.customerPON)#">
    <CFSET stockNumber = "#Trim(FORM.stockNumber)#"><!--- 
    <CFSET ordQty = "#Trim(FORM.ordQty)#">
    <CFSET createDate_left = "#Trim(FORM.createDate_left)#">
    <CFSET createDate_right = "#Trim(FORM.createDate_right)#"> 
    <CFSET upsTrackingN = "#Trim(FORM.upsTrackingN)#">
    <CFSET totalCost = #Trim(FORM.totalCost)#>--->
    <CFSET shippingPickupInfo = "#Trim(FORM.shippingPickupInfo)#">
    <CFSET orderNumber = "#Trim(FORM.orderNumber)#"><!--- 
    <CFSET logonID = "#Trim(FORM.logonID)#">
    <CFSET aceInvoiceNumber = "#Trim(FORM.aceInvoiceNumber)#"> --->
</CFIF>

<HEAD>
<TITLE>Find Order Number</TITLE>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
<STYLE>INPUT{font-family:tahoma;font-size:11px}
    TD{background-color:white}
    .grayed{color:gray}
    BODY{margin : 10 10 10 10}
</STYLE>
</HEAD>
<CFIF IsDefined("FORM.customerPON")>
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR><!--- 
        <TD CLASS="solHeaders">Customer P.O.#</TD> --->
        <TD>SKU</TD><!--- 
        <TD>RSC</TD> --->
        <TD>Units</TD>
        <TD>Create Date</TD><!--- 
        <TD>Extract Date</TD>
        <TD>Shipping Method</TD>
        <TD>UPS Code</TD>
        <TD>UPS Tracking #</TD> 
        <TD>Total Cost</TD>--->
        <TD>Customer Name</TD><!--- 
        <TD>Order Num</TD> --->
        <TD>Order #</TD><!--- 
        <TD>Logon ID</TD>
        <TD>Ace Invoice #</TD> --->
        </TR>
    <CFOUTPUT QUERY="q_searchSOA">
        
        <TR><!--- 
        <TD>
            (#CurrentRow#)#vc_customerPON#</A></TD> --->
        <TD><A HREF="admin_returns_item.cfm?aceNumber=#vc_stockNumber#&oon=#vc_commentsStorePON#" TARGET="frame_adminItem_searchOrders">#vc_stockNumber#</A></A></TD><!--- 
        <TD>#ch_rsc#</TD> --->
        <TD>#in_ordQty#</TD>
        <TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD><!--- 
        <TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD>
        <TD>#vc_shippingMethod#</TD>
        <TD>#ch_upsCode#</TD>
        <TD>#ch_upsTrackingN#</A></TD> 
        <TD>#cleanFormat(sm_totalCost)#</TD>--->
        <TD>#vc_shippingPickupInfo#</TD><!--- 
        <TD>#ch_orderNumber#</TD> --->
        <TD>#vc_commentsStorePON#</A></TD><!--- 
        <TD>#vc_logonID#</TD>
        <TD>#vc_aceInvoiceNumber_acenet#</TD> --->
        </TR>

    </CFOUTPUT>
</TABLE>
</CFIF>

<FORM METHOD="post">
<CFOUTPUT>
	<TABLE CELLPADDING="3" CELLSPACING="0" BORDER="0" BGCOLOR="cccccc" WIDTH="450">

		<TR>
			<TD STYLE="border:0">
               <B>Search Orders</B></TD>
			<TD>
				&nbsp;</TD>
			<TD ALIGN="right"><A HREF="admin_returns_searchOrders.cfm" STYLE="color:red">new search</A></TD>
		</TR>
	</TABLE>
	<TABLE CELLPADDING="3" CELLSPACING="1" BORDER="0" BGCOLOR="cccccc">
		<TR STYLE="color:navy">
			<TD>&nbsp;</TD>
			<TD>
				&nbsp;</TD>
			<TD>example</TD>
		</TR>
		<TR>
			<TD>order number</TD>
			<TD>
				<INPUT TYPE="Text" NAME="customerPON" MAXLENGTH="19" VALUE="#customerPON#"></TD>
			<TD>50001165 or 058-3956907-2025126<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>sku</TD>
			<TD>
				<INPUT TYPE="Text" NAME="stockNumber" MAXLENGTH="7" VALUE="#stockNumber#"></TD>
			<TD>2536985<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR><!--- 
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
		</TR> --->
		<TR>
			<TD>upsTrackingN</TD>
			<TD>
				<INPUT TYPE="Text" NAME="upsTrackingN" MAXLENGTH="18" VALUE="#upsTrackingN#"></TD>
			<TD>1Z7214710340700291<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR><!--- 
		<TR>
			<TD>totalCost</TD>
			<TD>
				<INPUT TYPE="Text" NAME="totalCost" VALUE="#totalCost#"></TD>
			<TD>2.99<SPAN CLASS="grayed"> (total cost for a single line)</SPAN></TD>
		</TR> --->
		<TR>
			<TD>customer name</TD>
			<TD>
				<INPUT TYPE="Text" NAME="shippingPickupInfo" VALUE="#shippingPickupInfo#"></TD>
			<TD><SPAN CLASS="grayed">Customer Name (not "Attention to")</SPAN><BR>"MEDIA SOLUTIONS" or "John Hicks"<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR>
			<TD>ace order number</TD>
			<TD>
				<INPUT TYPE="Text" NAME="orderNumber" VALUE="#orderNumber#"></TD>
			<TD>E0860905300031<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR><!--- 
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
		</TR> --->
		<TR>
			<TD></TD>
			<TD ALIGN="center">
				<INPUT TYPE="Submit" VALUE="search"></TD>
			<TD></TD>
		</TR>
	</TABLE>
</CFOUTPUT>
</FORM>
