<!--- ==========================================================================

Template:           thankYou.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               4/29/2004

Description:        cybercash gets processed and this page is displayed if 
                    order was successful 

Notes:              coming from checkout3 or checkout4 

                    if successful:
                        extract and display
                            -invoice
                            -billing
                            -shipping
                            -payment
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="theBouncer.inc">
<!---if session timed-out during checkout3, cc is no longer available--->

<!--- apply invoice--->
<CFIF checkoutOrYourAccount IS "checkout">
    <!--- cartInvoice detail apply (for invoice later)--------------------- --->
    <CF__cartInvoice    
            pMethod         = "apply"
            shipService     = ""
            shipPriority    = ""
            rInvoiceID      = ""
            rTaxTotal       = ""
            rShippingTotal  = ""
            rProductTotal   = ""
            rInvoiceTotal   = ""
            rWarning        = ""
            rSuccess        = [true|false]>
</CFIF>

<!---extract everything to display below, use in cybercash tag, and write instance of invoice ********************************************************************************** --->

<!--- billing ------------------------------------------------------------- --->
<CF__cartCustomerInfo
    Type        = "billing"
    Method      = "extract">
    
    <CFSET this_b_nameLast  = nameLast> 
    <CFSET this_b_nameFirst = nameFirst> 
    <CFSET this_b_company   = country>
    <CFSET this_b_address1  = address1> 
    <CFSET this_b_address2  = address2> 
    <CFSET this_b_city      = city> 
    <CFSET this_b_state     = state> 
    <CFSET this_b_zipcode   = zipCode>
    

<!--- ...and shipping------------------------------------------------------ ---> 
<CF__cartCustomerInfo
    Type        = "shipping"
    Method      = "extract">
        
    <CFSET this_s_nameLast  = nameLast> 
    <CFSET this_s_nameFirst = nameFirst> 
    <CFSET this_s_address1  = address1> 
    <CFSET this_s_address2  = address2> 
    <CFSET this_s_city      = city> 
    <CFSET this_s_state     = state> 
    <CFSET this_s_zipCode   = zipCode> 
    <CFSET this_s_company   = country> 

<!--- invoice ------------------------------------------------------------- --->
<CF__cartInvoice    
    pMethod     = "extract">
    
    <CFSET this_invoiceNumber   = rInvoiceID>
    <CFSET this_tax             = rTaxTotal>
    <CFSET this_shipping        = rShippingTotal>
    <CFSET this_subTotal        = rProductTotal>
    <CFSET this_total           = rInvoiceTotal>
    <CFSET this_dateOrder       = rDateOrder>

<!---if coming from checkout 3, extract payment as well but... ------------ --->
<CFPARAM NAME="comingFromCheckout4" DEFAULT="no">
<CFIF comingFromCheckout4 IS "no">
    <CFSET this_ccnumberVisible = SESSION.ccnumber>
    <CFSET this_ccmonth         = SESSION.ccmonth>
    <CFSET this_ccyear          = SESSION.ccyear>
 
<!---...if coming from checkout 4, set incoming vars for use in update, CF__authorizenet and displaying below --->
<CFELSE>   
    <CFSCRIPT>
        SESSION.ccnumber        = FORM.ccNumber;
        SESSION.ccmonth         = FORM.ccMonth;
        SESSION.ccyear          = FORM.ccYear;
    </CFSCRIPT>
    <CFQUERY Name="q_updatePayment" Datasource="#dsnCart#">
        UPDATE tb_payments
        SET vc_card_number  = '#FORM.ccNumber#',
            in_exp_month    = #FORM.ccMonth#,
            in_exp_year     = #FORM.ccYear#

        WHERE pk_payment_id = #SESSION.paymentID#
    </CFQUERY>
        
    <CFSET this_ccnumberVisible = SESSION.ccnumber>
    <CFSET this_ccmonth         = SESSION.ccmonth>
    <CFSET this_ccyear          = SESSION.ccyear>
    
</CFIF>

<!---finally, opitionl info, to be inserted here along with the rest of invoice instance ---> 
<CFSET this_poNumber            = SESSION.poNumber>
<CFSET this_specialInstructions = SESSION.specialInstructions>

<!---contact info from session--->
<CFSET this_firstName      = UCase(SESSION.firstName)>
<CFSET this_lastName       = UCase(SESSION.lastName)>
<CFSET this_email          = LCASE(SESSION.email)>
<CFSET this_phone          = SESSION.phone>
<CFSET this_fax            = SESSION.fax>

<CFSCRIPT>
    //100 characters is most I'm allowing in this column of database 
    this_userAgent  = Left(CGI.HTTP_USER_AGENT, 100);
    this_referer    = Left(SESSION.referer, 8000);
    this_marketing  = SESSION.marketing;
</CFSCRIPT>
    
<!--- cybercash conditional ************************************************************************************************************************************************** --->
<CFSET this_ccMMYY          = this_ccmonth & this_ccyear>
<CFSET this_bAddress1and2   = this_b_address1 & " " & this_b_address2>
<CFSET this_bAddress1and2   = Left(this_bAddress1and2, 60)>

<CF__authorizenet 
    amount      = "#this_total#"
    card_num    = "#this_ccnumberVisible#"
    exp_date    = "#this_ccMMYY#"
    type        = "AUTH_CAPTURE"
    
    test_request    = "#SESSION.testRequest#"
    invoice_num     = "#this_invoiceNumber#"
    <!---
    address         = "#this_bAddress1and2#"
    zip             = "#this_b_zipcode#"--->
    
    rSuccess        = "[true/false]"
    rMessage        = "[a string]"
>
    
    <CFSET  this_cybercashSuccess   = rSuccess>
    <CFSET  this_cybercashErrorMessage = rMessage>
    <CFIF debug>
        <CFOUTPUT><BR>(this_cybercashSuccess #this_cybercashSuccess#, this_cybercashErrorMessage #this_cybercashErrorMessage#)</CFOUTPUT>
    </CFIF>
    
<CFIF this_cybercashSuccess EQ "true">

    <!---for displaying line items in both emails--->
    <CFQUERY NAME="q_lineItems" DATASOURCE="#application.np2003cart1#">
        SELECT *
        FROM tb_orders
        WHERE in_invoice_id = #this_invoiceNumber#
    </CFQUERY>
    <!---cfmail ORDER to mark, tony--->
    <CFSET this_protocol = "http">
    <CFINCLUDE TEMPLATE="cfmail_toMark.inc ">
        
    <!---cfmail CONFIRMATION to user, tony--->
    <CFINCLUDE TEMPLATE="cfmail_toUser.inc">
    
    <!---record permanent invoice--->
    <CFQUERY NAME="q_insertInvoiceInstance" DATASOURCE="#application.np2003cart1#">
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
            vc_fax,
                            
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
            in_ccyear,
            
            vc_poNumber,
            vc_specialInstructions,
            
            vc_userAgent,  
            vc_referer,
            ch_marketing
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
            '#this_fax#',
            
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
            #this_ccyear#,
            
            '#this_poNumber#',
            '#this_specialInstructions#',
            
            '#this_userAgent#',
            '#this_referer#',
            '#this_marketing#'
            
        )
    </CFQUERY>
    
    <!---display thank you page, invoice --->
    <CFOUTPUT>
    <TABLE ALIGN="center" CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="650">
        <TR>
            <TD CLASS="content">
                Your order has been processed successfully.  A confirmation
                email has been sent to #this_email#.  Please refer to  
                order number #this_invoiceNumber# in any communications regarding 
                your order.  If you have any questions regarding 
                your order or any of the products on our site, please email us at  
                <A HREF="mailto:service@buyhardwaresupplies.com" CLASS="content">service@buyhardwaresupplies.com</A>.<BR><BR><BR></TD>	
        </TR>
    </TABLE>
    <TABLE ALIGN="center" CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="600">
        <TR>
            <TD ALIGN="right">
                <A HREF="javascript:popWindow('thankYou_printThisInvoice.cfm?invoiceNumber=#this_invoiceNumber#','win_invoice','700','450','0','0','no','yes')"><IMG SRC="images/printer.gif" WIDTH="19" HEIGHT="11" ALT="" BORDER="0" ALIGN="absmiddle"></A> <A HREF="javascript:popWindow('thankYou_printThisInvoice.cfm?invoiceNumber=#this_invoiceNumber#','win_invoice','700','450','0','0','no','yes')" CLASS="printThisInvoice">Print This Invoice</A><BR><BR></TD>	
        </TR>
    </TABLE>
    </CFOUTPUT>
    <!---for site but not for email--->
    <CFSET this_protocol = "https">
    <CFINCLUDE TEMPLATE="thankYou_content.inc">
    <BR><BR><BR>
<CFELSE>
    false:<BR>
    
    <!---set error message for use below --->
    <CFSET this_status          = rCode>
    <CFSET this_error_code      = rReason_code>
    <CFSET this_error_message   = Left(rReason_text, 100)>
    <CFSET this_dateError       = CreateODBCDateTime(Now())>
    <!---for cfmail--->
    <CFSET this_error_messageLONG   = rReason_text>
    
    <!---set in session for use in checkout4--->
    <CFSET SESSION.cybercash_errorMessage = this_error_message>
    
    
    <!---cfmail ERROR to tony --->
    <CFINCLUDE TEMPLATE="cfmail_cybercashError.inc">
    
    <!---record ERROR --->
    <CFQUERY NAME="q_insertCybercashError" DATASOURCE="#application.np2003cart1#">
        INSERT tb_cybercashErrors(
            in_invoice_id,
            vc_status,
            vc_error_code,            
            vc_error_message,
            dt_error
        )                
        VALUES(
            #this_invoiceNumber#,
            '#this_status#',
            '#this_error_code#',
            '#this_error_message#',
            #this_dateError#
            
        )
    </CFQUERY>
    
    <!---send to checkout4 to try again --->
    <CFLOCATION URL="template_checkout.cfm?step=checkOut4" ADDTOKEN="No">
    
</CFIF><!--- 

<script language="JavaScript">
<CFOUTPUT>
    var merchant_id = '309390'
    var order_id = '##'
    var order_amt = '318,33'
    var category_id = '109'
    var category_name = 'elec-mp3_players'
    var product_id = '102983'
    var product_name = 'Apple iPod 20g'
</CFOUTPUT>
</script>
<script language="JavaScript" src="https://stat.DealTime.com/ROI/ROI.js?mid=309390"></script>

<script language="JavaScript">
    var merchant_id = '309390'
    var order_amt = '<?php echo $order_amt ?>'
    var category_name = '<?php echo $category_name?>'
    var category_id = '<?php echo $category_id?>'
    var product_name = '<?php echo $product_name?>'
    var product_id = '<?php echo $product_id?>'
    var order_id = '<?php echo $order_id?>'
</script>
<script language="JavaScript" rc="https://stat.DealTime.com/ROI/ROI.js?mid=309390">
</script>  --->