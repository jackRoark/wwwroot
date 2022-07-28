
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhs_cart1#">
    	SELECT *
    	FROM tb_customers, tb_invoices, tb_payments, tb_orders
    	
    	WHERE tb_invoices.pk_invoice_id         = 50007545
    	AND   tb_invoices.in_customer_id        = tb_customers.pk_customer_id
    	AND   tb_invoices.pk_invoice_id         = tb_orders.in_invoice_id
    	AND   tb_customers.pk_customer_id       = tb_payments.in_customer_id
        ORDER BY pk_line_id
    </CFQUERY>
    
    <CFDUMP VAR="#q_singleStuff#">
    
    <CFOUTPUT QUERY="q_singleStuff">
    #tb_customers#, #tb_invoices#, #tb_payments#, #tb_orders#</CFOUTPUT>