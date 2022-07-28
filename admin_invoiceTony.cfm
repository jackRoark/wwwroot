<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com 
Date:               3/26/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="thisInvoiceNumber" DEFAULT="50001149">
<CFSET nextInvoiceNumer = thisInvoiceNumber + 1>
<CFSET prevInvoiceNumer = thisInvoiceNumber - 1>

<CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhs_cart1#">
	SELECT *
	FROM tb_customers, tb_invoices, tb_payments, tb_orders
	
	WHERE tb_invoices.pk_invoice_id         = #thisInvoiceNumber#
	AND   tb_invoices.in_customer_id        = tb_customers.pk_customer_id
	AND   tb_invoices.pk_invoice_id         = tb_orders.in_invoice_id
	<!---
	AND   tb_customers.in_address_bill_id   = tb_address.pk_address_id
	AND   tb_customers.in_address_ship_id   = tb_address.pk_address_id--->
	AND   tb_customers.pk_customer_id       = tb_payments.in_customer_id
</CFQUERY>

<CFIF q_singleStuff.RecordCount EQ 0>
    <CFABORT SHOWERROR="The large query (tb_customers, tb_invoices, tb_payments, tb_orders) returned nothing.--Tony">
</CFIF>


<CFQUERY NAME="q_addressShip" DATASOURCE="#application.bhs_cart1#">
    SELECT * 
    FROM tb_address
    WHERE pk_address_id = #q_singleStuff.in_address_ship_id#
</CFQUERY>


<CFQUERY NAME="q_addressBill" DATASOURCE="#application.bhs_cart1#">
    SELECT * 
    FROM tb_address
    WHERE pk_address_id = #q_singleStuff.in_address_bill_id#
</CFQUERY>

<CFQUERY NAME="q_cybercashErrors" DATASOURCE="#application.bhs_cart1#">
    SELECT * 
    FROM tb_cybercashErrors
    WHERE in_invoice_id = #thisInvoiceNumber#
</CFQUERY>

<CFQUERY NAME="q_invoiceInstance" DATASOURCE="#application.bhs_cart1#">
    SELECT * 
    FROM tb_invoiceInstance
    WHERE in_invoice_id = #thisInvoiceNumber#
</CFQUERY>

<STYLE>
TABLE{background-color:gray;border-left:1px solid black;border-top:1px solid black}
TABLE.none, TD.none{border-collapse:collapse;border:1px solid white;vertical-align:top}
TD{font-family:tahoma, verdana;font-size:11px;padding:4px;background-color:white;border-bottom:1px solid gray;border-right:1px solid gray}
</STYLE>
<BODY ONLOAD="document.form_invoiceNumber.thisInvoiceNumber.focus()">
<CFOUTPUT>
<TABLE><TR>
<TD><A HREF="admin_invoiceTony.cfm?thisInvoiceNumber=#prevInvoiceNumer#">#prevInvoiceNumer#</A></TD>
<TD ALIGN="center" STYLE="color:red"><FORM NAME="form_invoiceNumber"><INPUT TYPE="Text" NAME="thisInvoiceNumber" CLASS="TD" VALUE="<!---<CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT>--->"><BR><B>#thisInvoiceNumber#</B></FORM></TD>
<TD><A HREF="admin_invoiceTony.cfm?thisInvoiceNumber=#nextInvoiceNumer#">#nextInvoiceNumer#</A></TD>
</TR></TABLE>
</CFOUTPUT>
<TABLE CLASS="none">
    <TR>        
        <TD CLASS="none">
            <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_customer_id"><!---group because as many as there are orders will be returned--->
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <TR>
                        <TD COLSPAN="2"><B>tb_customers</B></TD>	
                    </TR>
                    <TR>
                        <TD>pk_customer_id</TD><TD>#pk_customer_id#</TD>	
                    </TR>
                    <TR>
                        <TD>dt_added</TD><TD>#dt_added#</TD>	
                    </TR>
                    <TR>
                        <TD>dt_last_action</TD><TD>#dt_last_action#</TD>	
                    </TR>
                    <TR>
                        <TD>in_address_bill_id</TD><TD>#in_address_bill_id#</TD>	
                    </TR>
                    <TR>
                        <TD>in_address_ship_id</TD><TD>#in_address_ship_id#</TD>	
                    </TR>
                    <TR>
                        <TD>in_payment_id</TD><TD>#in_payment_id#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_username</TD><TD>#vc_username#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_password</TD><TD>#vc_password#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_userAgent</TD><TD>#vc_userAgent#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_appName</TD><TD>#vc_appName#</TD>
                    </TR>
                    <TR>
                        <TD>vc_firstName</TD><TD>#vc_firstName#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_lastName</TD><TD>#vc_lastName#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_phone</TD><TD>#vc_phone#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_fax</TD><TD>#vc_fax#</TD>	
                    </TR>
                </TABLE>
            </CFOUTPUT>
        </TD>
        <TD CLASS="none">
            <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_customer_id">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <TR>
                        <TD COLSPAN="2"><B>tb_invoices</B></TD>	
                    </TR>
                    <TR>
                        <TD>pk_invoice_id</TD><TD>#pk_invoice_id#</TD>	
                    </TR>
                    <TR>
                        <TD>in_customer_id</TD><TD>#in_customer_id#</TD>	
                    </TR>
                    <TR>
                        <TD>re_items_amount_total</TD><TD>#re_items_amount_total#</TD>	
                    </TR>
                    <TR>
                        <TD>re_amount_total</TD><TD><B>#re_amount_total#</B></TD>	
                    </TR>
                    <TR>
                        <TD>re_tax_total</TD><TD>#re_tax_total#</TD>	
                    </TR>
                    <TR>
                        <TD>re_shipping_total</TD><TD>#re_shipping_total#</TD>	
                    </TR>
                    <TR>
                        <TD>dt_order</TD><TD>#dt_order#</TD>	
                    </TR>
                </TABLE>
            </CFOUTPUT>
        </TD>
        <TD CLASS="none">
            <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_customer_id">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <TR>
                        <TD COLSPAN="2"><B>tb_payments</B></TD>	
                    </TR>
                    <TR>
                        <TD>pk_payment_id</TD><TD>#pk_payment_id#</TD>	
                    </TR>
                    <TR>
                        <TD>in_customer_id</TD><TD>#in_customer_id#</TD>	
                    </TR>
                    <TR>
                        <TD>ch_card_type_id</TD><TD>#ch_card_type_id#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_card_number</TD><TD>#vc_card_number#</TD>	
                    </TR>
                    <TR>
                        <TD>in_exp_month</TD><TD>#in_exp_month#</TD>	
                    </TR>
                    <TR>
                        <TD>in_exp_year</TD><TD>#in_exp_year#</TD>	
                    </TR>
                </TABLE>
            </CFOUTPUT>
        </TD>
	</TR>
</TABLE>

<BR>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <TD COLSPAN="10"><B>tb_orders</B></TD>	
    </TR>
    <TR>
        <TD>pk_line_id</TD>
        <TD>in_customer_id</TD>
        <TD>in_invoice_id</TD>
        <TD>in_item_id</TD>
        <TD>in_quantity</TD>
        <TD>sm_price</TD>
        <TD>in_status_id</TD>
        <TD>vc_sku</TD>
        <TD>vc_header1</TD>
        <TD>vc_header2</TD>
    </TR>
    <CFOUTPUT QUERY="q_singleStuff">
        <TR>
            <TD>#pk_line_id#</TD>
            <TD>#in_customer_id#</TD>	
            <TD>#in_invoice_id#</TD>	
            <TD>#in_item_id#</TD>
            <TD>#in_quantity#</TD>	
            <TD>#sm_price#</TD>	
            <TD>#in_status_id#</TD>	
            <TD>#vc_sku#</TD>	
            <TD>#vc_header1#</TD>	
            <TD>#vc_header2#</TD>	
        </TR>
    </CFOUTPUT>
</TABLE>

<BR>

<TABLE CLASS="none" CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>        
        <TD CLASS="none">
            <CFOUTPUT QUERY="q_addressBill">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <TR>
                        <TD COLSPAN="2"><B>tb_address</B>&nbsp;&nbsp;(bill)</TD>	
                    </TR>
                    <TR>
                        <TD>pk_address_id</TD><TD>#pk_address_id#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_name_last</TD><TD>#vc_name_last#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_name_first</TD><TD>#vc_name_first#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_address1</TD><TD>#vc_address1#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_address2</TD><TD>#vc_address2#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_city</TD><TD>#vc_city#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_state</TD><TD>#vc_state#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_zip</TD><TD>#vc_zip#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_country</TD><TD>#vc_country#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_phone1</TD><TD>#vc_phone1#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_phone2</TD><TD>#vc_phone2#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_fax</TD><TD>#vc_fax#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_email</TD><TD>#vc_email#</TD>	
                    </TR>
                </TABLE>
            </CFOUTPUT>
        </TD>
        <TD CLASS="none">
            <CFOUTPUT QUERY="q_addressShip">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <TR>
                        <TD COLSPAN="2"><B>tb_address</B>&nbsp;&nbsp;(ship)</TD>	
                    </TR>
                    <TR>
                        <TD>pk_address_id</TD><TD>#pk_address_id#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_name_last</TD><TD>#vc_name_last#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_name_first</TD><TD>#vc_name_first#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_address1</TD><TD>#vc_address1#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_address2</TD><TD>#vc_address2#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_city</TD><TD>#vc_city#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_state</TD><TD>#vc_state#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_zip</TD><TD>#vc_zip#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_country</TD><TD>#vc_country#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_phone1</TD><TD>#vc_phone1#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_phone2</TD><TD>#vc_phone2#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_fax</TD><TD>#vc_fax#</TD>	
                    </TR>
                    <TR>
                        <TD>vc_email</TD><TD>#vc_email#</TD>	
                    </TR>
                </TABLE>
            </CFOUTPUT>
        </TD>
        <TD CLASS="none">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <TR>
                        <TD COLSPAN="2"><B>tb_status</B></TD>	
                    </TR>
                    <TR>
                        <TD>pk_status_id</TD>
                        <TD>pk_status_name</TD>	
                    </TR>
                    <TR>
                        <TD>1</TD>
                        <TD>basket</TD>	
                    </TR>
                    <TR>
                        <TD>3</TD>
                        <TD>cartEmptied</TD>	
                    </TR>
                    <TR>
                        <TD>900</TD>
                        <TD>onOrder</TD>	
                    </TR>
                    <TR>
                        <TD>2</TD>
                        <TD>submitted (not used)</TD>	
                    </TR>
                    <TR>
                        <TD>999</TD>
                        <TD>delivered (not used)</TD>	
                    </TR>
                </TABLE>
        </TD>
	</TR>
</TABLE>

<BR>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <TD COLSPAN="6"><B>tb_cybercashErrors</B></TD>	
    </TR>
    <TR>
        <TD>pk_error_id</TD>
        <TD>in_invoice_id</TD>
        <TD>vc_status</TD>
        <TD>vc_error_code</TD>
        <TD>vc_error_message</TD>
        <TD>dt_error</TD>
    </TR>
    <CFOUTPUT QUERY="q_cybercashErrors">
        <TR>
            <TD>#pk_error_id#&nbsp;</TD>
            <TD>#in_invoice_id#&nbsp;</TD>
            <TD>#vc_status#&nbsp;</TD>
            <TD>#vc_error_code#&nbsp;</TD>
            <TD>#vc_error_message#&nbsp;</TD>
            <TD>#dt_error#&nbsp;</TD>
        </TR>
    </CFOUTPUT>
</TABLE>

<BR>


<CFOUTPUT QUERY="q_invoiceInstance">
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
        <TR>
            <TD COLSPAN="2"><B>tb_invoiceInstance</B></TD>	
        </TR>
        <TR>
            <TD>pk_invoiceinstance_id</TD><TD>#pk_invoiceinstance_id#</TD>	
        </TR>
        <TR>
            <TD>in_invoice_id</TD><TD>#in_invoice_id#</TD>	
        </TR>
        <TR>
            <TD>vc_useragent</TD><TD>#vc_useragent#</TD>	
        </TR>
        <TR>
            <TD>vc_referer</TD><TD>#vc_referer#</TD>	
        </TR>
        <TR>
            <TD>vc_b_namelast</TD><TD>#vc_b_namelast#</TD>	
        </TR>
        <TR>
            <TD>vc_b_namefirst</TD><TD>#vc_b_namefirst#</TD>	
        </TR>
        <TR>
            <TD>vc_b_company</TD><TD>#vc_b_company#</TD>	
        </TR>
        <TR>
            <TD>vc_b_address1</TD><TD>#vc_b_address1#</TD>	
        </TR>
        <TR>
            <TD>vc_b_address2</TD><TD>#vc_b_address2#</TD>	
        </TR>
        <TR>
            <TD>vc_b_city</TD><TD>#vc_b_city#</TD>	
        </TR>
        <TR>
            <TD>vc_b_state</TD><TD>#vc_b_state#</TD>	
        </TR>
        <TR>
            <TD>vc_b_zipcode</TD><TD>#vc_b_zipcode#</TD>	
        </TR>
		
	        <TR>
	            <TD>vc_firstName</TD><TD>#vc_firstName#</TD>	
	        </TR>
	        <TR>
	            <TD>vc_lastName</TD><TD>#vc_lastName#</TD>	
	        </TR>
	        <TR>
	            <TD>vc_phone</TD><TD>#vc_phone#</TD>	
	        </TR>
	        <TR>
	            <TD>vc_fax</TD><TD>#vc_fax#</TD>	
	        </TR>
	        <TR>
	            <TD>vc_email</TD><TD>#vc_email#</TD>	
	        </TR>
		
        <TR>
            <TD>vc_s_namelast</TD><TD>#vc_s_namelast#</TD>	
        </TR>
        <TR>
            <TD>vc_s_namefirst</TD><TD>#vc_s_namefirst#</TD>	
        </TR>
        <TR>
            <TD>vc_s_company</TD><TD>#vc_s_company#</TD>	
        </TR>
        <TR>
            <TD>vc_s_address1</TD><TD>#vc_s_address1#</TD>	
        </TR>
        <TR>
            <TD>vc_s_address2</TD><TD>#vc_s_address2#</TD>	
        </TR>
        <TR>
            <TD>vc_s_city</TD><TD>#vc_s_city#</TD>	
        </TR>
        <TR>
            <TD>vc_s_state</TD><TD>#vc_s_state#</TD>	
        </TR>
        <TR>
            <TD>vc_s_zipcode</TD><TD>#vc_s_zipcode#</TD>	
        </TR>        
        <TR>
            <TD>ch_cctypeshort</TD><TD>#ch_cctypeshort#</TD>	
        </TR>
        <TR>
            <TD>vc_ccnumbervisible</TD><TD>#vc_ccnumbervisible#</TD>	
        </TR>
        <TR>
            <TD>in_ccmonth</TD><TD>#in_ccmonth#</TD>	
        </TR>
        <TR>
            <TD>in_ccyear</TD><TD>#in_ccyear#</TD>	
        </TR>
        <TR>
            <TD>vc_ponumber</TD><TD>#vc_ponumber#</TD>	
        </TR>
        <TR>
            <TD>vc_specialinstructions</TD><TD>#vc_specialinstructions#</TD>	
        </TR>
    </TABLE>
</CFOUTPUT>

</BODY>