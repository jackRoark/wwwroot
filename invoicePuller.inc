<!--- ==========================================================================

Template:           invoicePuller.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com
Date:               9/5/2004

Description:        prepares variables for thankYou_content.inc

Notes:              
                        
=========================================================================== --->

<CFQUERY NAME="q_invoiceInstance" DATASOURCE="#application.np2003cart1#">
    SELECT *
    FROM tb_invoiceInstance
    WHERE in_invoice_id = <CFQUERYPARAM VALUE="#URL.invoiceNumber#" CFSQLTYPE="CF_SQL_BIGINT" MAXLENGTH="8">
</CFQUERY>

<!---extract invoice data not in invoiceInstance--->
<CFQUERY Name="q_invoiceInfo" Datasource="#dsnCart#">
    SELECT * 
    FROM tb_invoices
    WHERE pk_invoice_id = <CFQUERYPARAM VALUE="#URL.invoiceNumber#" CFSQLTYPE="CF_SQL_BIGINT" MAXLENGTH="8">
</CFQUERY>

<CFIF debug>
    <CFOUTPUT>
    SESSION.custID = (#SESSION.custID#)<BR>
    q_invoiceInfo.in_customer_id = (#q_invoiceInfo.in_customer_id#)<BR>
    </CFOUTPUT>
</CFIF>
    
<!---catch url param tampering--->
<CFIF SESSION.custID NEQ q_invoiceInfo.in_customer_id>
    <CFIF debug><B>error: rID NEQ q_invoiceInfo.in_customer_id</B><BR></CFIF>
    <CFIF NOT debug><CFLOCATION URL="hardware_supplies.cfm?urlParamTampering" ADDTOKEN="No"></CFIF>
</CFIF>

<CFIF q_invoiceInstance.RecordCount NEQ 0>
    <CFOUTPUT QUERY="q_invoiceInstance">
        <CFSET this_b_nameLast  = vc_b_nameLast> 
        <CFSET this_b_nameFirst = vc_b_nameFirst> 
        <CFSET this_b_address1  = vc_b_address1> 
        <CFSET this_b_address2  = vc_b_address2> 
        <CFSET this_b_city      = vc_b_city> 
        <CFSET this_b_state     = vc_b_state> 
        <CFSET this_b_zipcode   = vc_b_zipcode> 
        <CFSET this_b_company   = vc_b_company> 
        
        <CFSET this_firstName   = vc_firstName> 
        <CFSET this_lastName    = vc_lastName> 
        <CFSET this_email       = vc_email>    
        <CFSET this_phone       = vc_phone> 
        <CFSET this_fax         = vc_fax> 
         
        <CFSET this_s_nameLast  = vc_s_nameLast> 
        <CFSET this_s_nameFirst = vc_s_nameFirst> 
        <CFSET this_s_address1  = vc_s_address1> 
        <CFSET this_s_address2  = vc_s_address2> 
        <CFSET this_s_city      = vc_s_city> 
        <CFSET this_s_state     = vc_s_state> 
        <CFSET this_s_zipcode   = vc_s_zipcode> 
        <CFSET this_s_company   = vc_s_company> 
        
        <CFSET this_cctypeShort = ch_cctypeShort>
        <CFSET this_ccnumberVisible = vc_ccnumberVisible>
        <CFSET this_ccmonth = in_ccmonth>
        <CFSET this_ccyear = in_ccyear>
        
        <CFSET this_poNumber            = vc_poNumber>
        <CFSET this_specialInstructions = vc_specialInstructions> 
    </CFOUTPUT>
<CFELSE>    
    <CFSET this_b_nameLast  = ""> 
    <CFSET this_b_nameFirst = ""> 
    <CFSET this_b_address1  = ""> 
    <CFSET this_b_address2  = ""> 
    <CFSET this_b_city      = ""> 
    <CFSET this_b_state     = ""> 
    <CFSET this_b_zipcode   = ""> 
    <CFSET this_b_company   = ""> 
    <CFSET this_firstName   = ""> 
    <CFSET this_lastName    = ""> 
    <CFSET this_email       = "">    
    <CFSET this_phone       = ""> 
    <CFSET this_fax         = ""> 
    <CFSET this_s_nameLast  = ""> 
    <CFSET this_s_nameFirst = "<SPAN STYLE=color:red>There was a problem processing your order. Please contact us at <A HREF=mailto:service@buyhardwaresupplies.com>service@buyhardwaresupplies.com</A></SPAN>"> 
    <CFSET this_s_address1  = ""> 
    <CFSET this_s_address2  = ""> 
    <CFSET this_s_city      = ""> 
    <CFSET this_s_state     = ""> 
    <CFSET this_s_zipcode   = ""> 
    <CFSET this_s_company   = ""> 
    <CFSET this_cctypeShort = "">
    <CFSET this_ccnumberVisible = "">
    <CFSET this_ccmonth = "">
    <CFSET this_ccyear = "">
    <CFSET this_poNumber            = "">
    <CFSET this_specialInstructions = "">
    
    <CFMAIL TO="service@buyhardwaresupplies.com" CC="BHS Server<tbilbao@buyhardwaresupplies.com>" FROM="service@buyhardwaresupplies.com" SUBJECT="Order History ERROR #URL.invoiceNumber#" TYPE="HTML">
        <CFDUMP VAR="#variables#">
    </CFMAIL>
</CFIF>   

<CFOUTPUT QUERY="q_invoiceInfo">
    <CFSET this_invoiceNumber   = pk_invoice_id>
    <CFSET this_tax             = re_tax_total>
    <CFSET this_shipping        = re_shipping_total>
    <CFSET this_subTotal        = re_items_amount_total>
    <CFSET this_total           = re_amount_total>
    <CFSET this_dateOrder       = dt_order>
</CFOUTPUT>

<CFQUERY NAME="q_lineItems" DATASOURCE="#application.np2003cart1#">
    SELECT *
    FROM tb_orders
    WHERE in_invoice_id = #this_invoiceNumber#
</CFQUERY>