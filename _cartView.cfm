<!--- ==================================================================================

                                *** _cartView.CFM ***

Template:       _cartView.cfm
Description:    rs contents of shopping cart.
Author:         Brian Willy (bwilly)
Date:           10/14/99

Syntax:         <CF__cartView rArrayCart    = "[array]"
                              rRowCount     = "[integer]"
                              rSubTotal     = "[integer]"
                              rInvoiceID    = "[integer]"
                              rSuccess      = "[true|false]">

*** NOTES:      See cartINI.cfm for 'associative' array names

9/25/00     Hooked up the tier pricing.~Tony

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET success = true>
<CFSET caller.rSuccess = true>

<!--- Since viewing the cart requires there to be a customer cookie, exit if no cookie. --->
<CFIF NOT IsDefined("cookie.CUSTOMERID") AND NOT IsDefined("client.CUSTOMERID")>
    <CFSET success = false>
</CFIF>

<CFIF success IS false>
    <CFSET caller.rSuccess = false>
    <CFEXIT>
</CFIF>

<!--- If cookie not set yet, use client variable.  One is set because would have quit before this otherwise --->
<CFIF IsDefined("cookie.CUSTOMERID")><!---
    <CFSET thisCustomerID = Val(Decrypt(cookie.CUSTOMERID, cartKey))>--->
    <CFSET thisCustomerID = SESSION.custID>
<CFELSE>
    <CFSET thisCustomerID = client.CUSTOMERID>
</CFIF>

<CFQUERY Name="rsCart" Datasource="#dsnCart#">
    SELECT pk_line_id, in_item_id, vc_sku, in_quantity, sm_price, vc_header1, vc_header2, in_invoice_id
    FROM tb_orders
    WHERE in_customer_id = #thisCustomerID#
    AND in_status_id = 1
    <!---0 now means that the item was removed or the cart was emptied--->
    AND in_quantity > 0
    <!---this returns nothing if items were emptied--->
</CFQUERY>

<CFSET aCart        = ArrayNew(2)>
<CFSET loopIndex    = 1>
<CFSET subTotal     = 0>
<CFSET invoiceID    = 0>

<CFLOOP Query="rsCart">

    <!--- for the "tier" pricing--------------------------------- --->
<!---    <CFIF in_quantity GT 4>
        <CFSET reduced_price = sm_price*95/100>
        <!--- decimalFormat is used here for rounding off to avoid discrepancies when obtaining the product ~Tony --->
        <CFSET lineTotal = (in_quantity * decimalFormat(reduced_price))>
    <CFELSE>--->
        <CFSET lineTotal = (in_quantity * sm_price)><!---
    </CFIF>--->

    <CFSET aCart[loopIndex][xLineID]    = pk_line_id>
    <CFSET aCart[loopIndex][xItemID]    = in_item_id>
    <CFSET aCart[loopIndex][xSKU]       = vc_sku>
    <CFSET aCart[loopIndex][xQuantity]  = in_quantity>
    <CFSET aCart[loopIndex][xPrice]     = sm_price>
    <CFSET aCart[loopIndex][xH1]        = vc_header1>
    <CFSET aCart[loopIndex][xH2]        = vc_header2>
    <CFSET aCart[loopIndex][xLineTotal] = lineTotal>

    <CFSET loopIndex = loopIndex + 1>
    <CFSET subTotal = subTotal + lineTotal>

    <CFIF in_invoice_id GT 0>
        <CFSET invoiceID = in_invoice_id>
    </CFIF>
</CFLOOP>

<CFSET caller.rArrayCart    = aCart>
<CFSET caller.rRowCount     = loopIndex - 1>
<CFSET caller.rSubTotal     = subTotal>
<CFSET caller.rInvoiceID    = invoiceID>










