<!--- ==========================================================================

Template:           admin_ROI.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwaresupplies.com 
Date:               11/10/2008 

Description:         

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="thisInvoiceNumber" DEFAULT="50019922">
<CFINCLUDE TEMPLATE="admin_orders.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhs_cart1#">
	SELECT *
	FROM tb_customers, tb_invoices, tb_payments, tb_orders
	
	WHERE tb_invoices.pk_invoice_id         = '#thisInvoiceNumber#'
	AND   tb_invoices.in_customer_id        = tb_customers.pk_customer_id
	AND   tb_invoices.pk_invoice_id         = tb_orders.in_invoice_id
	AND   tb_customers.pk_customer_id       = tb_payments.in_customer_id
    ORDER BY pk_line_id
</CFQUERY>

<CFQUERY NAME="q_invoiceInstance" DATASOURCE="#application.bhs_cart1#">
    SELECT * 
    FROM tb_invoiceInstance
    WHERE in_invoice_id = #thisInvoiceNumber#
</CFQUERY>

<CFQUERY NAME="q_orderDetails" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_orderDetails
    WHERE vc_orderNumber = '#thisInvoiceNumber#'      
</CFQUERY>
<!---need for math--->
<CFIF q_orderDetails.sm_shipping EQ "">
    <CFSET sm_shipping = 0>
<CFELSE>
    <CFSET sm_shipping = q_orderDetails.sm_shipping>
</CFIF>

                <CFSET runningTotal_cost = 0>
                <CFSET runningTotal_line = 0>

                    <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_line_id">
                        
                        <CFSET counter = runningTotal_line + 1>
                        <!---will need each costDB and costAcenet--->
                        <CFSET cost = getCost(vc_sku)>
                        <!---for updating cost when OM > 1 and RSC Fill Quantity--->
                        <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                            SELECT dom_qty
                            FROM tb_detail
                            WHERE stk_num = '#vc_sku#'
                        </CFQUERY>
                        <CFIF q_om.RecordCount GT 0>
                            <CFSET fillQty = in_quantity * q_om.dom_qty>
                        <CFELSE>
                            <CFSET fillQty = in_quantity>
                        </CFIF>
<TABLE>                        <TR>
                            <TD WIDTH="95%" ROWSPAN="2" CLASS="bottomRow" STYLE="color:gray">#counter#</TD>
                        	<TD WIDTH="1%" ROWSPAN="2" CLASS="bottomRow">
                                #fillQty# (#in_quantity#)</TD>
                        	<TD WIDTH="1%" NOWRAP COLSPAN="6">
                                <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_sku#" TARGET="_blank" TITLE="(click to view on bhs live)">#vc_header1#</A>
                                <SPAN STYLE="color:gray">#vc_header2#</SPAN>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local" STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#";
                                    </SCRIPT>
                                </CFIF></TD>
                        </TR>
                        <TR>
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                #DecimalFormat(sm_price)#</TD>	
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                <CFSET lineTotal = in_quantity * sm_price>
                                #DecimalFormat(lineTotal)#</TD>	
                        	<TD WIDTH="1%" NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                #cost.DB#</TD>	
                        	<TD WIDTH="1%" NOWRAP CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="1">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A></TD>
                        	<TD WIDTH="1%" ALIGN="right" CLASS="bottomRow">
                                <CFSET costDB_total = in_quantity * cost.acenet>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>	
                        </TR>
                        <CFSET runningTotal_cost = runningTotal_cost + costDB_total>
                        <CFSET runningTotal_line = runningTotal_line + 1>
                    </CFOUTPUT>
                    <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_customer_id">
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                                #re_items_amount_total#&nbsp;&nbsp; #DecimalFormat(re_shipping_total)# &nbsp;&nbsp;<SPAN STYLE="color:gray">#DecimalFormat(re_tax_total)# </SPAN> </TD>	
                            <TD>
                               </TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right">
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="3"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               total cust. paid:</TD>	
                            <TD><CFSET grandTotalPaid = re_items_amount_total + re_shipping_total + re_tax_total>
                               <B>#DecimalFormat(grandTotalPaid)#</B></TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right" STYLE="color:red">
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 4.50) + sm_shipping>
                                <B><SPAN ID="ID_bhsTotal" ONCLICK="checkGrandTotal_checked()">#DecimalFormat(bhsTotal)#</SPAN></B></TD>
                            <TD ALIGN="center">
                                <CFSET profit = grandTotalPaid - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B><!--- 
                                <CFIF profit LT 2>
                                    <SPAN STYLE="font-size:9;color:magenta"><B></B>IM tony<BR>order ##</SPAN>
                                </CFIF> ---></TD>
                        </TR></TABLE>
                        <CFSET cust_totalPaid = re_items_amount_total + re_shipping_total>
                        <CFSET cust_totalPaidWithoutShipping = re_items_amount_total>
                    </CFOUTPUT>