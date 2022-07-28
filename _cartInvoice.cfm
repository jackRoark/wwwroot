<!--- ==================================================================================

                                *** _cartInvoice.CFM ***

Template:       _cartInvoice.cfm
Description:
Author:         Brian Willy (bwilly)
Date:           9/19/99

Syntax:         <CF__cartInvoice    pMethod         = "[apply|extract|recalculate]"
                                    shipService     = ""
                                    shipPriority    = ""
                                    rInvoiceID      = ""
                                    rTaxTotal       = ""
                                    rShippingTotal  = ""
                                    rProductTotal   = ""
                                    rInvoiceTotal   = ""
                                    rWarning        = ""
                                    rSuccess        = [true|false]>

*** NOTES:      Shipping apply and extract are not yet working because the shipping
                tag cannot yet handle these params.

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET caller.rSuccess = true>

<!--- Exit if no customer ID --->
<CF__cartIsCustomer rIsCustomer = "[true|false]"
                    rID = "[integer]">

<CFIF rIsCustomer IS false>
    <CFSET caller.rWarning = "There is no customer record.">
    <CFSET caller.rSuccess = false>
    <CFEXIT>
<CFELSE>
    <CFSET thisCustomerID = rID>
</CFIF>
<!--- End of checking for customer ID --->

<CFSET thisMethod = attributes.pMethod>

<!--- ===================================================================================== --->
<!---                               Apply Invoice                                           --->
<!--- ===================================================================================== --->

<!--- "apply" and "recalculate" do essentialy the same thing.  The difference is that recalculate does not need shipping info. --->
<CFIF (thisMethod IS "apply") OR (thisMethod IS "recalculate")>
    <!--- Confirm that there are open orders for an invoice to be applied to --->
    <CF__cartView   rArrayCart="[array]"
                    rRowCount="[integer]"
                    rSubTotal="[integer]"
                    rInvoiceID="[integer]"
                    rSuccess="[true|false]">

    <!--- If there are no items in the cart do below --->
    <CFIF rRowCount LT 1>
        <CFSET caller.rSuccess = false>
        <CFSET caller.rWarning = "You cannot create an invoice when there are no items in the shopping cart.">
        <CFEXIT>
    </CFIF>

    <!--- get Tax --->
    <CF__cartTax rTax="[0.00]">
    <CFSET thisTax = rTax>

    <!--- get Shipping Cost --->
    <!--- When the pFormula is working, the info should be taken fro cartINI.cfm --->
    <CF__cartShipping
            pAction     = "extract"
            pFormula    = "[]"
            rShipTotal  = "[integer]">
    <CFSET thisShipTotal = rShipTotal>

    <!--- Info needed here was executed in the cartView tag above here --->
    <CFSET thisProductCostSubTotal = rSubTotal>
    <CF__cartMoneyValue pNumber="#thisProductCostSubTotal#" rMoneyValue="[real]">
    <CFSET thisProductCostSubTotal = rMoneyValue>

    <CFSET invoiceTotal = thisProductCostSubTotal + thisShipTotal + thisTax>
    <CF__cartMoneyValue pNumber="#invoiceTotal#" rMoneyValue="[real]">
    <CFSET invoiceTotal = rMoneyValue>

    <!--- ============================================================================= --->
    <!---I'm assuming the brian is using a stored procedure here because he is updating all the items in tb_orders with a newly created invoice id --->
    <CFIF rInvoiceID LT 1>
        <!--- rInvoice is only LT 1 if NO open item has an invoice attached to it. 
               in other words, invoiceID is still 0, as defined in cartView, if this is first time here
               OR...if cart was emptied, assigning a 3 for status, causing cartView to return nothing, thus, rInvoice staying 0 --->
        <!--- Insert Invoice if one does not exist --->
        <!--- 
        <CFDUMP VAR="#thisCustomerID#">
        <CFDUMP VAR="#thisProductCostSubTotal#">
        <CFDUMP VAR="#invoiceTotal#">
        
        <CFDUMP VAR="#thisTax#">
        <CFDUMP VAR="#thisShipTotal#">
        <CFDUMP VAR="#CreateODBCDateTime(Now())#"> --->
        
        
        <CFSTOREDPROC
            Procedure="sp_createInvoice"
            Datasource="#dsnCart#"
            ReturnCode="yes">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisCustomerID"
                VALUE="#thisCustomerID#"
                CFSQLTYPE="CF_SQL_INTEGER">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisProductCostSubTotal"
                VALUE="#thisProductCostSubTotal#"
                CFSQLTYPE="CF_SQL_REAL">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisInvoiceTotal"
                VALUE="#invoiceTotal#"
                CFSQLTYPE="CF_SQL_REAL">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisTax"
                VALUE="#thisTax#"
                CFSQLTYPE="CF_SQL_REAL">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisShipTotal"
                VALUE="#thisShipTotal#"
                CFSQLTYPE="CF_SQL_REAL">
<!--- 
            <CFPROCPARAM Type="in"
                DBVARNAME="@thisDateTime"
                VALUE="#CreateODBCDateTime(Now())#"
                CFSQLTYPE="CF_SQL_TIMESTAMP"> --->

        </CFSTOREDPROC>

        <CFSET thisInvoiceID = cfstoredproc.statusCode>

    <!--- ============================================================================== --->
    <CFELSE>
        <CFSET thisInvoiceID = rInvoiceID>

        <CFQUERY Name="confirmInvoice" Datasource="#dsnCart#">
            SELECT dt_order FROM tb_invoices
            WHERE pk_invoice_id = #thisInvoiceID#
        </CFQUERY>

        <CFIF confirmInvoice.recordCount NEQ 1>
            <CFSET caller.rWarning = "Tried to update an invoice that doesn't exist. You must create an invoice and then change all orders with erroneous invoice to new invoice">
            <CFSET caller.rSuccess = false>
            <CFEXIT>
        </CFIF>

        <!--- Make all open order items with no invoice now belong to this invoice ID --->
        <CFQUERY Name="syncInvoice" Datasource="#dsnCart#">
            UPDATE tb_orders
            SET in_invoice_id = #thisInvoiceID#
            WHERE in_status_id = 1
            AND in_customer_id = #thisCustomerID#
        </CFQUERY>

        <!--- Is not updating the orders of no invoices to the invoice number (a.k.a. Broken)
        <CFSTOREDPROC
            Procedure="sp_invoiceSync"
            Datasource="#dsnCart#"
            ReturnCode="no">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisCustomerID"
                VALUE="#thisCustomerID#"
                CFSQLTYPE="CF_SQL_INTEGER">

            <CFPROCPARAM Type="in"
                DBVARNAME="@thisInvoiceID"
                VALUE="#thisInvoiceID#"
                CFSQLTYPE="CF_SQL_INTEGER">
        </CFSTOREDPROC>
        --->

        <!--- Update Invoice --->
        <CFQUERY Name="updateInvoice" Datasource="#dsnCart#">
            UPDATE tb_invoices
            SET re_items_amount_total   = #thisProductCostSubTotal#,
                re_amount_total         = #invoiceTotal#,
                re_tax_total            = #thisTax#,
                re_shipping_total       = #thisShipTotal#,
                dt_order                = #CreateODBCDateTime(Now())#
            WHERE pk_invoice_id         = #thisInvoiceID#
        </CFQUERY>

    </CFIF>


<!--- ===================================================================================== --->
<!---                               Extract Invoice                                         --->
<!--- ===================================================================================== --->

<!--- pMethod IS  "extract" --->
<CFELSEIF thisMethod IS "extract">
    <!--- Find invoice of open orders for this customer --->
    <CFQUERY Name="rsInvoiceID" Datasource="#dsnCart#">
        SELECT in_invoice_id
        FROM tb_orders
        WHERE in_customer_id = #thisCustomerID#
        AND in_status_id = 1
    </CFQUERY>

    <CFSET thisInvoiceID = 0>  <!--- This value will be overwritten if query has results --->
    <CFOUTPUT Query="rsInvoiceID" MaxRows=1>
        <CFSET thisInvoiceID = rsInvoiceID.in_invoice_id>
    </CFOUTPUT>

    <!--- If invoice LTE 0 then no invoice exists --->
    <CFIF thisInvoiceID LT 1>
        <CFSET caller.rWarning = "Cannot extract info on a non-existent invoice.  First, create one.">
        <CFSET caller.rSuccess = false>
        <CFEXIT>
    <!--- An invoice exists, so return all the info --->
    <CFELSE>
        <!--- Call self as custom tag to recalculate data before outputing --->
        <CF__cartInvoice    pMethod         = "recalculate"
                            rWarning        = ""
                            rSuccess        = [true|false]>

        <CFIF rSuccess IS false>
            The self-call of the custom tag failed.  This required some research.
            <CFABORT>
        </CFIF>

        <CFQUERY Name="rsInvoiceInfo" Datasource="#dsnCart#">
            SELECT * FROM tb_invoices
            WHERE pk_invoice_id = #thisInvoiceID#
        </CFQUERY>

        <CFIF rsInvoiceInfo.recordCount NEQ 1>
            <CFSET caller.rWarning = "Couldn't find invoice number " & thisInvoiceID & ".">
            <CFSET caller.rSuccess = false>
            <CFEXIT>
        </CFIF>

        <CFSET caller.rInvoiceID        = thisInvoiceID>
        <CFSET caller.rProductTotal     = rsInvoiceInfo.re_items_amount_total>
        <CFSET caller.rInvoiceTotal     = rsInvoiceInfo.re_amount_total>
        <CFSET caller.rShippingTotal    = rsInvoiceInfo.re_shipping_total>
        <CFSET caller.rTaxTotal         = rsInvoiceInfo.re_tax_total>
        <CFSET caller.rDateOrder        = rsInvoiceInfo.dt_order>
        <!--- Not yet working below --->
        <CFSET caller.shipService       = "">
        <CFSET caller.shipPriority      = "">

    </CFIF>
</CFIF>




