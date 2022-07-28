<!--- ==========================================================================

Template:           _authorizenet.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:               7/6/2004

Description:        replaces _cartPayment_cyberCash.cfm

Notes:              from T:\buyHardwareSupplies\onlinePayments\authorize.net\coding\otherCustomTags\CfAN3
                    see readme.txt for documentation

-----minimum required:----------------------------------------------------------
x_version       set in Merchant Interface
x_delim_data    set in Merchant Interface

x_login
x_password

x_amount
x_method        CC, ECHECK
x_card_num
x_exp_date
x_type          (AUTH_CAPTURE, AUTH_ONLY, CAPTURE_ONLY, CREDIT, VOID, PRIOR_AUTH_CAPTURE


-----required by me:------------------------------------------------------------
x_test_request      set in Merchant Interface but overridden here
x_invoice_num
x_email             user's email address
x_email_customer    send to user? TRUE,FALSE
x_merchant_email    my email address

-----AVS------------------------------------------------------------------------
x_address
//x_city
//x_state
x_zip

=========================================================================== --->

<CFINCLUDE Template="cartINI.cfm">


<CFSETTING ENABLECFOUTPUTONLY="Yes">

<CFTRY>
    <!------ use cfhttp to post to authorize.net gateway -------><!---
	last one working before fiasco
    <CFHTTP url="https://secure.authorize.net/gateway/transact.dll"         method="post"> ---><!---
    <CFHTTP url="https://certification.authorize.net/gateway/transact.dll"  method="post">--->
	<CFHTTP url="https://secure2.authorize.net/gateway/transact.dll"         method="post">

        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_version"      VALUE="3.1">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_delim_data"   VALUE="TRUE">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_delim_char"   VALUE="|">

        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_login"        VALUE="BUYHARDWARE04">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_password"     VALUE="t7432tt">

        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_amount"       VALUE="#ATTRIBUTES.amount#">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_method"       VALUE="CC">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_card_num"     VALUE="#ATTRIBUTES.card_num#">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_exp_date"     VALUE="#ATTRIBUTES.exp_date#">
        <!---type of transaction--->
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_type"         VALUE="#ATTRIBUTES.type#">


        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_test_request"     VALUE="#ATTRIBUTES.test_request#">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_invoice_num"      VALUE="#ATTRIBUTES.invoice_num#"><!---
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_email"            VALUE="tony@tonybilbao.com">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_email_customer"   VALUE="TRUE">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_merchant_email"   VALUE="tbilbao@buyhardwaresupplies.com">--->
        <!---
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_address"  VALUE="#ATTRIBUTES.address#">
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_zip"      VALUE="#ATTRIBUTES.zip#">--->
        <!---for voids---><!---
        <CFHTTPPARAM TYPE="FORMFIELD" NAME="x_trans_id"      VALUE="">--->
    </CFHTTP>

    <CFSET response                     = StructNew()>
    <CFSET response.all                 = "blank (all)">
    <CFSET response.code                = "blank (code)">
    <CFSET response.subcode             = "blank (subcode)">
    <CFSET response.reason_code         = "blank (reason_code)">
    <CFSET response.reason_text         = "blank (reason_text)">
    <CFSET response.approval_code       = "blank (approval_code)">
    <CFSET response.avs_results_code    = "blank (avs_results_code)">
    <CFSET response.transaction_id      = "blank (transaction_id)">

    <CFSET response.all                 = cfhttp.fileContent>
    <CFSET response.code                = ListGetAt(cfhttp.fileContent, "1", "|")>
    <CFSET response.subcode             = ListGetAt(cfhttp.fileContent, "2", "|")>
    <CFSET response.reason_code         = ListGetAt(cfhttp.fileContent, "3", "|")>
    <CFSET response.reason_text         = ListGetAt(cfhttp.fileContent, "4", "|")>
    <CFSET response.approval_code       = ListGetAt(cfhttp.fileContent, "5", "|")>
    <CFSET response.avs_results_code    = ListGetAt(cfhttp.fileContent, "6", "|")>
    <CFSET response.transaction_id      = ListGetAt(cfhttp.fileContent, "7", "|")><!---
    <CFSET response.md5_hash            = ListGetAt(cfhttp.fileContent, "38", "|")>
    <CFSET response.card_code           = ListGetAt(cfhttp.fileContent, "39", "|")>
    <CFSET response.cavv                = ListGetAt(cfhttp.fileContent, "40", "|")>--->

    <CFCATCH>
        <CFSET response                     = StructNew()>
        <CFSET response.all                 = "CFcaught (all)">
        <CFSET response.code                = "CFcaught (code)">
        <CFSET response.subcode             = "CFcaught (subcode)">
        <CFSET response.reason_code         = "CFcaught (reason_code)">
        <CFSET response.reason_text         = "CFcaught (reason_text)">
        <CFSET response.approval_code       = "CFcaught (approval_code)">
        <CFSET response.avs_results_code    = "CFcaught (avs_results_code)">
        <CFSET response.transaction_id      = "CFcaught (transaction_id)">
        <CFSET response.reason_text = "An error occurred when attempting to charge your credit card.<BR>You will be contacted via email shortly.">
    </CFCATCH>
</CFTRY>


<!---if success, rSuccess-true, close invoice, empty cart---------------------->
<CFIF response.code IS 1>
    <CFSET caller.rSuccess = true>
    <!--- You only get here if the transaction was successful.  So, now it's time to change the items in the cart to sold and empty the cart. --->
    <CFSTOREDPROC
        Procedure="sp_completeSale"
        Datasource="#dsnCart#"
        ReturnCode="no">

        <CFPROCPARAM Type="in"
            DBVARNAME="@thisInvoiceID"
            VALUE="#ATTRIBUTES.invoice_num#"
            CFSQLTYPE="CF_SQL_INTEGER">
    </CFSTOREDPROC>

<!---if failure: rSuccess-failure, log, email ----------------------------- --->
<CFELSE>
    <CFSET caller.rSuccess      = false>
    <CFSET caller.rCode         = response.code>
    <CFSET caller.rReason_code  = response.reason_code>
    <CFSET caller.rReason_text  = response.reason_text>

<CFDUMP VAR="#ATTRIBUTES#">
<CFDUMP VAR="#response#">
    <!---log error--->
    <!---email myself--->
</CFIF>


<!---either way, return message--->
<CFSET caller.rMessage = response.reason_text>


<CFSETTING ENABLECFOUTPUTONLY="No">

