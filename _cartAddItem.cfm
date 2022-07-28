<!--- ==================================================================================

                                *** _cartAddItem.CFM ***

Template:       _cartAddItem.cfm
Description:    Custom Tag that allows insertion of item into database.
Author:         Brian Willy (bwilly)
Date:           10/14/99

Syntax:         <CF__cartAddItem    pItemID      = '[integer]'   *required
                                    pItemSKU     = '[string]'    *required
                                    pQuantity    = '[integer]'   *required
                                    pItemPrice   = '[interger]'  *required
                                    pHeader1     = '[string]'    *required (may be empty string)
                                    pHeader2     = '[string]'    *required (may be empty string)
                                    rSuccess   = '[true|false]'
                                    rWarning   = '[string]'>

*** NOTES:      Requires cartINI.cfm

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<!--- Initialize --->
<CFSET caller.rSuccess = true>
<CFSET rWarning = "">

<!--- Check parameters --->
<CFSET error = false>
<CFPARAM Name="attributes.pItemID"   Default="">
<CFPARAM Name="attributes.pQuantity" Default="">

<!---IDs from inventory2 contain letters, but cart1 only accepts int as in_item_id, so convert to int first--->
<CFIF NOT IsNumeric(attributes.pItemID)><!---
    <CFSET error = true>
    <CFSET rWarning = "pItemID was not ped as an integer.">--->
    <CFSET pItemID = Fix(REReplace(Hash(attributes.pItemID),"[A-Z]","9","ALL") / 2.0E+025)>
<CFELSE>
    <CFSET pItemID = attributes.pItemID>
</CFIF>

<CFIF NOT IsNumeric(attributes.pQuantity)>
    <CFSET error = true>
    <CFSET rWarning = "pQuantity was not ped as an integer.">
</CFIF>

<CFIF Len(attributes.pItemSKU) LT 2>
    <CFSET error = true>
    <CFSET rWarning = "pItemSKU is not a valid string.">
</CFIF>

<CFIF error IS true>
    <CFSET caller.rWarning = rWarning>
    <CFSET caller.rSuccess = false>
    <SCRIPT>alert("<CFOUTPUT>#rWarning#</CFOUTPUT>")</SCRIPT><!---
    <CFEXIT>--->
</CFIF>
<!--- End of Check --->

<!--- See if user has identity cookie or create if none--->
<CFIF IsDefined("cookie.CUSTOMERID")>
    <!---check if custumerID is in new database, else create new--->
    <CFSET originalCustomerID = Decrypt(cookie.CUSTOMERID, cartKey)>
    <CFQUERY NAME="q_checkForCustomerID" DATASOURCE="#dsnCart#">
        SELECT pk_customer_id
        FROM tb_customers
        WHERE pk_customer_id = #originalCustomerID#    
    </CFQUERY>    
    <CFIF q_checkForCustomerID.RecordCount NEQ 0>
        <CFSET thisCustomerID = originalCustomerID>
	<CFELSE>
        <!---overwrite the old one before setting a new one--->
        <CFCOOKIE NAME="CUSTOMERID" VALUE="" EXPIRES="NOW"> 
        <CF__cartSetCustomerCookie rCustomerID="">
        <CFSET thisCustomerID = rCustomerID>
    </CFIF>
<CFELSE>
    <CF__cartSetCustomerCookie rCustomerID="">
    <CFSET thisCustomerID = rCustomerID>
</CFIF>


<!--- Set up needed params --->
<CFSET thisItemID       = pItemID>
<CFSET thisItemSKU      = attributes.pItemSKU>
<CFSET thisQuantity     = attributes.pQuantity>
<CFSET thisItemPrice    = attributes.pItemPrice>
<CFSET thisHeader1      = attributes.pHeader1>
<CFSET thisHeader2      = attributes.pHeader2>

<CFQUERY Name="checkExistingItem" Datasource="#dsnCart#">
    SELECT pk_line_id, in_quantity
    FROM tb_orders
    WHERE in_customer_id = #thisCustomerID#
    AND in_item_id = #thisItemID#
    <!---AND in_status_id < 900  /*  because 900 and up means the item has already been ordered */
    ***no because I'm going to use a new number to signify  item was removed, besides, only in_status_id = 1 is applicable here***--->
    AND in_status_id = 1
</CFQUERY>

<!--- See if item already in cart --->
<CFIF checkExistingItem.recordCount EQ 1>
    <!--- Just change quantity if already in cart ...and price if quantity is GT 4, so pass in price as well (done in _cartQuantityChange)--->
    <CFSET oldQuantity = checkExistingItem.in_quantity>
    <CFSET newQuantity = checkExistingItem.in_quantity + thisQuantity>
    <CF__cartQuantityChange pLineID         = "#checkExistingItem.pk_line_id#"
                            pQuantityNew    = "#newQuantity#"
                            pQuantityOld    = "#oldQuantity#"
                            pPrice          = "#thisItemPrice#"
                            rSuccess        = "[true|false]">
<CFELSE>
    <CFSET bracketedPrice = thisItemPrice><!---
    <CFIF thisQuantity GT 4>
        <CFSET bracketedPrice = thisItemPrice * 95/100>
    </CFIF>--->
    <!--- Insert ped info into orders table --->
    <CFQUERY Name="insertOrder" Datasource="#dsnCart#">
        INSERT tb_orders
            (in_customer_id, in_item_id, in_quantity, sm_price, vc_sku, vc_header1, vc_header2)
        VALUES
            (#thisCustomerID#, #thisItemID#, #thisQuantity#, #bracketedPrice#, '#thisItemSKU#', '#thisHeader1#', '#thisHeader2#')
    </CFQUERY>
</CFIF>

<CFSET caller.rWarning = "">
<CFSET caller.rSuccess = true>




