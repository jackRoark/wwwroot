<!--- ==================================================================================

                                *** _cartPayment_cyberCash.CFM ***

Template:       _cartPayment_cyberCash.cfm
Description:    Uses cfx to send payment info to CyberCash.
Author:         Brian Willy (bwilly)
Date:           10/25/99

Syntax:         <CF_cartPayment_cyberCash
                    rSuccess = "[true|false]"
                    rWarning = "[string]"
                    rWarningCyberCash = "[string]"   *warning from CyberCash when sale fails

*** NOTES:

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET caller.rSuccess = true>
<CFSET caller.rWarning = "">
<CFSET caller.rWarningCyberCash = "">

<!--- Exit if no customer ID --->
<CF__cartIsCustomer rIsCustomer = "[true|false]" rID = "[integer]">

<CFIF rIsCustomer IS false>
    <CFSET caller.rWarning = "There is no customer on which to perform this action.">
    <CFSET caller.rSuccess = false>
    <CFEXIT>
<CFELSE>
    <CFSET thisCustomerID = rID>
</CFIF>
<!--- End of checking for customer ID --->

<!--- ================================================================ --->
<!--- Grab all the info that the Cybercash tag needs --->

<CF__cartInvoice    pMethod         = "extract"
                    rInvoiceID      = ""
                    rInvoiceTotal   = ""
                    rSuccess        = [true|false]>

<CFIF rSuccess IS false>
    <CFSET caller.rWarning = "The CF__cartInvoice tag failed inside the Cybercash script.">
    <CFSET caller.rSuccess = false>
    <CFEXIT>
</CFIF>

<!--- Invoice ID --->
<CFSET thisInvoiceID = rInvoiceID>

<!--- Charge Amount --->
<CF__cartMoneyValue pNumber="#rInvoiceTotal#" rMoneyValue="[real]">
<CFSET thisChargeAmount = rMoneyValue>

<!--- Card Info --->
<CF__cartPaymentInfo
    Method          = 'extract'

    CreditCardType  = "[AX|VS|MC]"
    CardNumber      = "[string]"
    ExpirationMonth = "[integer]"
    ExpirationYear  = "[integer]"

    rWarning   = ""
    rSuccess   = "">

<!--- Check success --->
<CFIF rSuccess IS false>
    <CFSET caller.rSuccess = false>
    <CFSET caller.rWarning = "Extracting payment info for customer failed while in _cartPayment_cybercash.">
    <CFEXIT>
</CFIF>
<!---
<CFSET thisCreditCardType = creditCardType>---> <!--- Doesn't seem to be needed by CyberCash --->
<CFSET thisCardNumber = cardNumber>
<CFSET thisExpirationString = expirationMonth & "/" & Right(expirationYear, 2)> <!--- Can only send in two digit year --->

<!--- Customer Info --->
<CF__cartCustomerInfo
    Type        = 'billing'
    Method      = 'extract'

    nameLast    = ""
    nameFirst   = ""
    address1    = ""
    address2    = ""
    city        = ""
    state       = ""
    zipCode     = ""
    country     = ""
    phone1      = ""
    phone2      = ""
    fax         = ""
    email       = ""

    rSuccess = "">

<!--- Check success --->
<CFIF rSuccess IS false>
    <CFSET caller.rSuccess = false>
    <CFSET caller.rWarning = "Extracting address info for customer failed while in _cartPayment_cybercash.">
    <CFEXIT>
</CFIF>

<CFSET thisCardName         = nameFirst & " " & nameLast>
<CFSET thisCardAddress      = address1 & " " & address2>
<CFSET thisCardCity         = city>
<CFSET thisCardState        = state>
<CFSET thisCardZip          = zipCode>
<CFSET thisCardCountry      = country>



<!--- Put together path for cybercash's config file --->
<CFSET thisPath = GetBaseTemplatePath()>
<CFSET thisPathNoFile = GetDirectoryFromPath(thisPath)>

<CFIF Find("www.networkpackaging.com", CGI.SERVER_NAME) GT 0>
    <CFSET FQP = thisPathNoFile & "networkPackaging-37\mck-cgi\conf\merchant_conf">
<CFELSE>
    <CFSET FQP = thisPathNoFile & "networkPackaging-37\mck-cgi\conf\TEST_merchant_conf">
</CFIF>

<!---non-alphaNumerics can fuck up transaction--->
<CFX_CYBERCASH VERSION="3.2"
    CONFIGFILE="#FQP#"
    TIME0UT="60"
    MO_ORDER_ID="#thisInvoiceID#"
    MO_VERSION="3.2.0.2"
    MO_CUSTOMER_ID="#thisCustomerID#"
    MO_PRICE="usd #thisChargeAmount#"
    CPI_CARD_NUMBER="#thisCardNumber#"
    CPI_CARD_EXP="#thisExpirationString#"
    CPI_CARD_NAME="#REReplaceNoCase(thisCardName, "[^[:alnum:]]", " ", "ALL")#"
    CPI_CARD_ADDRESS="#REReplaceNoCase(thisCardAddress, "[^[:alnum:]]", " ", "ALL")#"
    CPI_CARD_CITY="#REReplaceNoCase(thisCardCity, "[^[:alnum:]]", " ", "ALL")#"
    CPI_CARD_STATE="#thisCardState#"
    CPI_CARD_ZIP="#thisCardZip#"
    CPI_CARD_COUNTRY="#REReplaceNoCase(thisCardCountry, "[^[:alnum:]]", " ", "ALL")#"
    CPI_ACCOUNT_PAID="#thisCustomerID#"
    OUTPUTPOPQUERY="rsCyberCash_POP">

<!--- See if CyberCash CFX tag was successful --->
<!--- The 1-record query eminating from CFX is named in "OUTPUTPOPQUERY" --->
<CFIF FindNoCase("success", rsCyberCash_POP.status) IS 0>
    <CFSET caller.rSuccess = false>
    <CFSET caller.rWarning = "CyberCash was contacted, but the transaction failed.  See rWarningCyberCash.">
    <CFSET caller.rWarningCyberCash = rsCyberCash_POP.status & ". " & rsCyberCash_POP.error_message>
    <CFSET caller.rEntirePOP = rsCyberCash_POP><!---
    <CFPOP ACTION="GETHEADERONLY" NAME="queryName" SERVER="pop3.networkpackaging.com" USERNAME="tony%networkpackaging.com" PASSWORD="7432tt">
    <CFMAIL FROM="tony@networkpackaging.com" TO="tony@networkpackaging.com" SUBJECT="cfx error">succes: #caller.rSuccess#, warning: #caller.rWarningCyberCash#</CFMAIL>--->
    <CFEXIT>
</CFIF>

<!--- You only get here if the transaction was successful.  So, now it's time to change the items in the cart to sold and empty the cart. --->
<CFSTOREDPROC
    Procedure="sp_completeSale"
    Datasource="#dsnCart#"
    ReturnCode="no">

    <CFPROCPARAM Type="in"
        DBVARNAME="@thisInvoiceID"
        VALUE="#thisInvoiceID#"
        CFSQLTYPE="CF_SQL_INTEGER">
</CFSTOREDPROC>

