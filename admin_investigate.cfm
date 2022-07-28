<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              add tb_custIDaddress, tb_custIDpayments, tb_cybercashErrors
                    later
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="FORM.invoiceORcustID" DEFAULT="true" TYPE="boolean">
<CFPARAM NAME="FORM.invoiceNumber" DEFAULT="50001238">
<CFPARAM NAME="FORM.custID" DEFAULT="77537">

<TITLE>Investigate</TITLE>

<CFIF FORM.invoiceNumber NEQ "">
    <CFSET invoiceORcustID = true>
    By Invoice Number: <CFOUTPUT>#FORM.invoiceNumber#</CFOUTPUT>
<CFELSE>
    <CFSET invoiceORcustID = false>
    By Customer ID: <CFOUTPUT>#FORM.custID#</CFOUTPUT>
</CFIF><!---
<CFDUMP VAR="#FORM#">--->
<FORM METHOD="post">
    <INPUT TYPE="text" NAME="invoiceNumber" VALUE="<CFOUTPUT>#FORM.invoiceNumber#</CFOUTPUT>" ONCLICK="this.form.custID.value='';this.form.invoiceNumber.value=''">
    <INPUT TYPE="text" NAME="custID" VALUE="<CFOUTPUT>#FORM.custID#</CFOUTPUT>" ONCLICK="this.form.custID.value='';this.form.invoiceNumber.value=''">
    <INPUT TYPE="Submit" VALUE="go">
</FORM>

<CFQUERY NAME="q_orders" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_orders
    <CFIF invoiceORcustID>
        WHERE in_invoice_id = #FORM.invoiceNumber# 
    <CFELSE>
        WHERE in_customer_id = #FORM.custID# 
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="orders" VAR="#q_orders#">

<CFQUERY NAME="q_invoice" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_invoices
    <CFIF invoiceORcustID>
        WHERE pk_invoice_id = #FORM.invoiceNumber# 
    <CFELSE>
        WHERE in_customer_id = #FORM.custID#
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="invoice" VAR="#q_invoice#">

<CFQUERY NAME="q_customers" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_customers
    <CFIF invoiceORcustID>
        WHERE pk_customer_id IN (SELECT in_customer_id
                                 FROM tb_invoices
                                 WHERE pk_invoice_ID = #FORM.invoiceNumber#)
    <CFELSE>
        WHERE pk_customer_id = #FORM.custID# 
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="customers" VAR="#q_customers#">

<CFQUERY NAME="q_addressBill" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_address
    <CFIF invoiceORcustID>
        WHERE pk_address_id IN (SELECT in_address_bill_id
                                FROM tb_customers
                                WHERE pk_customer_ID IN (SELECT in_customer_id
                                                         FROM tb_invoices
                                                         WHERE pk_invoice_ID = #FORM.invoiceNumber#)
                                )
    <CFELSE>
        WHERE pk_address_id IN (SELECT in_address_bill_id
                                FROM tb_customers
                                WHERE pk_customer_ID = #FORM.custID#
                                )
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="address billing" VAR="#q_addressBill#">

<CFQUERY NAME="q_addressShip" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_address
    <CFIF invoiceORcustID>
        WHERE pk_address_id IN (SELECT in_address_ship_id
                                FROM tb_customers
                                WHERE pk_customer_ID IN (SELECT in_customer_id
                                                         FROM tb_invoices
                                                         WHERE pk_invoice_ID = #FORM.invoiceNumber#)
                                )
    <CFELSE>
        WHERE pk_address_id IN (SELECT in_address_ship_id
                                FROM tb_customers
                                WHERE pk_customer_ID = #FORM.custID#
                                )
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="address shipping" VAR="#q_addressShip#">
<!--- 

SELECT     *
FROM         tb_custIDaddresses
WHERE     (in_customer_id IN
 --->


<CFQUERY NAME="q_payments" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_payments
    <CFIF invoiceORcustID>
        WHERE pk_payment_id IN (SELECT in_payment_id
                                FROM tb_customers
                                WHERE pk_customer_id IN (SELECT in_customer_id
                                                         FROM tb_invoices
                                                         WHERE pk_invoice_ID = #FORM.invoiceNumber#)
                                )
    <CFELSE>
        WHERE in_customer_id = #FORM.custID#
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="payments" VAR="#q_payments#">

<CFIF NOT invoiceORcustID>
    <CFQUERY NAME="q_custIDpayments" DATASOURCE="#dsnCart#">
        SELECT *
        FROM tb_custIDpayments
            WHERE in_customer_id = #FORM.custID#
            
    </CFQUERY>
    <CFDUMP LABEL="custIDpayments" VAR="#q_custIDpayments#">
</CFIF>

<CFQUERY NAME="q_cybercashErrors" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_cybercashErrors
    <CFIF invoiceORcustID>
        WHERE in_invoice_id = #FORM.invoiceNumber# 
    <CFELSE>
        WHERE in_invoice_id IN (SELECT pk_invoice_ID
                                 FROM tb_invoices
                                 WHERE in_customer_id = #FORM.custID#)
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="cybercashErrors" VAR="#q_cybercashErrors#">

<CFQUERY NAME="q_invoiceInstance" DATASOURCE="#dsnCart#">
    SELECT *
    FROM tb_invoiceInstance
    <CFIF invoiceORcustID>
        WHERE in_invoice_id = #FORM.invoiceNumber# 
    <CFELSE>
        WHERE in_invoice_id IN (SELECT pk_invoice_ID
                                 FROM tb_invoices
                                 WHERE in_customer_id = #FORM.custID#)
    </CFIF>
</CFQUERY>
<CFDUMP LABEL="invoiceInstance" VAR="#q_invoiceInstance#">
