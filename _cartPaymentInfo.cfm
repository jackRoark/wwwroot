<!--- ==================================================================================

                                *** _cartPaymentInfo.CFM ***

Template:       _cartPaymentInfo.cfm
Description:    Inserts Customer Credit Card info into DB.
Author:         Brian Willy (bwilly)
Date:           9/18/99

Syntax:         <CF__cartPaymentInfo
                    Method          = '[apply|extract]'

                    CreditCardType  = "[AX|VS|MC]"
                    CardNumber      = "[string]"
                    ExpirationMonth = "[integer]"
                    ExpirationYear  = "[integer]"

                    rWarning   = ""
                    rSuccess   = "">

*** NOTES:  Currently (for ease of 1st release) there is a one card per person limitation.

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET caller.rSuccess = true>
<CFSET caller.rWarning = "">
<CFSET thisMethod = attributes.method>

<!--- See if user has identity cookie --->
<CFIF IsDefined('cookie.CUSTOMERID')>
    <CFSET thisCustomerID = Decrypt(cookie.CUSTOMERID, cartKey)>
<CFELSE>
    <CFSET caller.rWarning = "There is no customer to perform this action on.">
    <CFSET caller.rSuccess = false>
    <CFEXIT>
</CFIF>

<!--- Insert Payment Info --->
<CFIF thisMethod IS "apply">
    <CFQUERY Name="infoCustomer" Datasource="#dsnCart#">
        SELECT pk_payment_id FROM tb_payments
        WHERE in_customer_id = #thisCustomerID#
    </CFQUERY>

    <!--- Insert Payment Info --->
    <CFIF infoCustomer.recordCount LT 1>
        <CFQUERY Name="insertPaymentInfo" Datasource="#dsnCart#">
            INSERT tb_payments
               (in_customer_id,
                vc_card_number,
                in_exp_month,
                in_exp_year)
            VALUES
               (#thisCustomerID#,
                '#attributes.cardNumber#',
                #attributes.expirationMonth#,
                #attributes.expirationYear#)

            <!---update the paymentID for this customer--->
            UPDATE tb_customers
            SET in_payment_id = @@identity
            WHERE pk_customer_id = #thisCustomerID#
            
            <!---add this new paymentID to the custID/payments table--->
            INSERT tb_custIDpayments
                (in_customer_id, 
                in_payment_id)
            VALUES
                (#thisCustomerID#, 
                @@identity)
        </CFQUERY>
    <!--- Update Payment Info --->
    <CFELSE>
        <CFQUERY Name="updatePaymentInfo" Datasource="#dsnCart#">
            UPDATE tb_payments
            SET vc_card_number      = '#attributes.cardNumber#',
                in_exp_month        = #attributes.expirationMonth#,
                in_exp_year         = #attributes.expirationYear#
            WHERE in_customer_id    = #thisCustomerID#
        </CFQUERY>
    </CFIF>
<!--- Extract payment info --->
<CFELSE>
    <CFQUERY Name="rsPaymentInfo" Datasource="#dsnCart#">
        SELECT * 
        FROM tb_payments
        WHERE pk_payment_id = (
                                SELECT in_payment_id 
                                FROM tb_customers
                                WHERE pk_customer_id = #thisCustomerID#
                                )
                                   
    </CFQUERY>

    <CFOUTPUT Query="rsPaymentInfo">
        <CFIF rsPaymentInfo.recordCount NEQ 1>
            <CFSET caller.rWarning = "recordCount NEQ 1.">
            <CFSET caller.rSuccess = false>
            <CFEXIT>
        <CFELSE>
            <CFSCRIPT>
                caller.cardNumber       = vc_card_number;
                caller.expirationMonth  = in_exp_month;
                caller.expirationYear   = in_exp_year;
            </CFSCRIPT>
        </CFIF>
    </CFOUTPUT>
</CFIF>
