<!--- ==================================================================================

                                *** _cartDelete.CFM ***

Template:       _cartDelete.cfm
Description:    Removes all items in customer's cart and invoice if exist.
Author:         Brian Willy (bwilly)
Date:           10/15/99

Syntax:         <CF__cartDelete  rSuccess   = "[true|false]">

*** NOTES:      See cartINI.cfm for 'associative' array names.
                Setting quantity to 0 changes in_status_id to 3 on the items,
                which means they were emptied (see _cartQuantityChange)
==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET success = true>

<!--- Since changing the cart requires there to be a customer cookie, exit if no cookie. --->
<CFIF NOT IsDefined("cookie.CUSTOMERID")>
    <CFSET success = false>
</CFIF>

<CFIF success IS false>
    <CFSET caller.rSuccess = false>
    <CFEXIT>
</CFIF>

<CFSET thisCustomerID = Val(Decrypt(cookie.CUSTOMERID, cartKey))>

<!--- Delete any invoice that is associated with unordered items to be deleted ---><!---
<CFQUERY Name="deleteInvoice" Datasource="#dsnCart#">
    DELETE tb_invoices
    WHERE pk_invoice_id IN (
        SELECT in_invoice_id FROM tb_orders
        WHERE in_customer_id = #thisCustomerID#
        AND in_status_id = 1)
</CFQUERY>--->
<!---***no, leave invoice, and...***--->

<!--- Delete all items that have not been ordered ---><!---
<CFQUERY Name="deleteCart" Datasource="#dsnCart#">
    DELETE tb_orders
    WHERE in_customer_id = #thisCustomerID#
    AND in_status_id = 1
</CFQUERY>--->
<!---***...instead of deleting items in cart, just change their in_status_id to 3, which will mean they were emptied***--->
<CFQUERY Name="quantityChange" Datasource="#dsnCart#">
    UPDATE tb_orders
    SET in_status_id = 3
    WHERE in_customer_id = #thisCustomerID#
    AND in_status_id = 1
</CFQUERY>


<CFSET caller.rSuccess = true>


