<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<FORM METHOD="post"><INPUT TYPE="Text" NAME="text_invoiceNumber"></FORM>

<CFIF IsDefined("FORM.text_invoiceNumber")>
    <CFQUERY NAME="q_exists" DATASOURCE="#application.bhs_cart1#">
        SELECT in_invoice_id
        FROM tb_invoiceInstance
        WHERE in_invoice_id = #FORM.text_invoiceNumber#
    </CFQUERY><CFOUTPUT>
    <CFIF q_exists.RecordCount GT 0>
        <BR>#FORM.text_invoiceNumber# already in tb_invoiceInstance
    <CFELSE>
        <BR>#FORM.text_invoiceNumber# not in tb_invoiceInstance.  <A HREF="?goForIt&text_invoiceNumber=#FORM.text_invoiceNumber#">add</A>
    </CFIF></CFOUTPUT>
    

</CFIF>

<CFIF IsDefined("URL.goForIt")>
    <CFSET this_invoiceNumber = URL.text_invoiceNumber>
    
    <CFQUERY NAME="q_invoices" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_invoices 
        WHERE pk_invoice_id = #this_invoiceNumber#
    </CFQUERY>
    <CFSET this_custID = q_invoices.IN_CUSTOMER_ID>
    
    <CFQUERY NAME="q_billing" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_address 
        WHERE pk_address_id IN (
                                SELECT in_address_bill_id 
                                FROM tb_customers 
                                WHERE pk_customer_ID = #this_custID#) 
    </CFQUERY>
    <CFSET this_b_nameLast = q_billing.VC_NAME_LAST>
    <CFSET this_b_nameFirst = q_billing.VC_NAME_FIRST>
    <CFSET this_b_company = q_billing.VC_COUNTRY>
    <CFSET this_b_address1 = q_billing.VC_ADDRESS1>
    <CFSET this_b_address2 = q_billing.VC_ADDRESS2>
    <CFSET this_b_city = q_billing.VC_CITY>
    <CFSET this_b_state = q_billing.VC_STATE>
    <CFSET this_b_zipcode = q_billing.VC_ZIP>
    
    <CFQUERY NAME="q_customers" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_customers  
        WHERE PK_CUSTOMER_ID = #this_custID#
    </CFQUERY>    
    <CFSET this_firstName = q_customers.VC_FIRSTNAME>
    <CFSET this_lastName = q_customers.VC_LASTNAME>
    <CFSET this_email = q_customers.VC_USERNAME>
    <CFSET this_phone = q_customers.VC_PHONE>
    
    <CFQUERY NAME="q_shipping" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_address 
        WHERE pk_address_id IN (
                                SELECT in_address_ship_id 
                                FROM tb_customers 
                                WHERE pk_customer_ID = #this_custID#) 
    </CFQUERY>
    <CFSET this_s_nameLast = q_shipping.VC_NAME_LAST>
    <CFSET this_s_nameFirst = q_shipping.VC_NAME_FIRST>
    <CFSET this_s_company = q_shipping.VC_COUNTRY>
    <CFSET this_s_address1 = q_shipping.VC_ADDRESS1>
    <CFSET this_s_address2 = q_shipping.VC_ADDRESS2>
    <CFSET this_s_city = q_shipping.VC_CITY>
    <CFSET this_s_state = q_shipping.VC_STATE>
    <CFSET this_s_zipcode = q_shipping.VC_ZIP>
    
    <CFQUERY NAME="q_payments" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_payments 
        WHERE pk_payment_id IN (
                                SELECT in_payment_id 
                                FROM tb_customers 
                                WHERE pk_customer_ID = #this_custID#
                                ) 
    </CFQUERY>
    <CFSET this_ccnumberVisible = q_payments.VC_CARD_NUMBER>
    <CFSET this_ccmonth = q_payments.IN_EXP_MONTH>
    <CFSET this_ccyear = q_payments.IN_EXP_YEAR>
    

    

    <!---record permanent invoice--->
    <CFQUERY NAME="q_insertInvoiceInstance" DATASOURCE="#application.bhs_cart1#">
        INSERT tb_invoiceInstance(
            in_invoice_id,
            
            vc_b_nameLast,
            vc_b_nameFirst,
            vc_b_company,
            vc_b_address1,
            vc_b_address2,
            vc_b_city,
            vc_b_state,
            vc_b_zipcode,
            
            vc_firstName,
            vc_lastName,
            vc_email,
            vc_phone,
                            
            vc_s_nameLast,
            vc_s_nameFirst,
            vc_s_company,
            vc_s_address1,
            vc_s_address2,
            vc_s_city,
            vc_s_state,
            vc_s_zipcode,
                            
            vc_ccnumberVisible,
            in_ccmonth,
            in_ccyear
            
        )                
        VALUES(
            #this_invoiceNumber#,
            
            '#this_b_nameLast#',
            '#this_b_nameFirst#',
            '#this_b_company#',
            '#this_b_address1#',
            '#this_b_address2#',
            '#this_b_city#',
            '#this_b_state#',
            '#this_b_zipcode#',
            
            '#this_firstName#',
            '#this_lastName#', 
            '#this_email#',
            '#this_phone#',
            
            '#this_s_nameLast#',
            '#this_s_nameFirst#',
            '#this_s_company#',
            '#this_s_address1#',
            '#this_s_address2#',
            '#this_s_city#',
            '#this_s_state#',
            '#this_s_zipcode#',
            
            '#this_ccnumberVisible#',
            #this_ccmonth#,
            #this_ccyear#
        )
    </CFQUERY>

</CFIF>    