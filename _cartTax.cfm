<!--- ==================================================================================

                                *** _cartTax.CFM ***

Template:       _cartTax.cfm
Description:    Calculates tax using tb_state table and state of customer.
Author:         Brian Willy (bwilly)
Date:           9/19/99

Syntax:         <CF__cartTax rTax="[0.00]">

*** NOTES:

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET thisCustomerID = Val(Decrypt(cookie.CUSTOMERID, cartKey))>

<CFQUERY Name="rsCustomerState" Datasource="#dsnCart#">
    SELECT vc_state FROM tb_address, tb_customers
    WHERE pk_address_id = in_address_bill_id
    AND pk_customer_id = #thisCustomerID#
</CFQUERY>

<CFSET stateCustomer = rsCustomerState.vc_state>

<CFSET isTax = false>
<CFLOOP List = "#listStateSalesTax#"
        Index = "stateList">
    <CFIF stateCustomer IS stateList>
        <CFSET isTax = true>
    </CFIF>
</CFLOOP>

<CFIF isTax>
    <CFQUERY Name="rsTax" Datasource="#dsnCart#">
        SELECT re_tax FROM tb_states
        WHERE ch_state_code = '#stateCustomer#'
    </CFQUERY>

    <CF__cartMoneyValue pNumber="#rsTax.re_tax#" rMoneyValue="[real]">
    <CFSET thisTax = rMoneyValue>

    <CF__cartView 
                rArrayCart="[array]"
                rRowCount="[integer]"
                rSubTotal="[integer]"
                rSuccess="[true|false]">

    <CFSET thisTaxAmountUgly = (rSubTotal * thisTax)>
    <CF__cartMoneyValue pNumber     = "#thisTaxAmountUgly#"
                        rMoneyValue = "[real]">
    <CFSET thisTaxAmount = rMoneyValue>
<CFELSE>
    <CFSET thisTaxAmount = 0>
</CFIF>

<CFSET caller.rTax = thisTaxAmount>
