<!--- ==================================================================================

                                *** _cartQuantityChange.CFM ***

Template:       _cartQuantityChange.cfm
Description:    Changes Quantity of specific item.
Author:         Brian Willy (bwilly)
Date:           10/14/99

Syntax:         <CF__cartQuantityChange pLineID      = "[list,]"
                                    pQuantityNew = "[list,]"
                                    rSuccess   = "[true|false]">

*** NOTES:      See cartINI.cfm for 'associative' array names.
                Setting quantity to 0 (zero) removes item order from database.
                The list can be generated from a form from the cart page that loops over all
                the items to be display and keeps the same field names.

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET success = true>

<!--- Since changing the cart requires there to be a customer cookie, exit if no cookie. --->
<CFIF NOT IsDefined("cookie.CUSTOMERID")>
    <CFSET success =false>
</CFIF>

<CFIF success IS false>
    <CFSET caller.rSuccess = false>
    <CFEXIT>
</CFIF>

<CFSET thisCustomerID = Val(Decrypt(cookie.CUSTOMERID, cartKey))>

<CFSET listLineID       = attributes.pLineID>
<CFSET listQuantityOld  = attributes.pQuantityOld>
<CFSET listQuantityNew  = attributes.pQuantityNew>
<CFSET listPrice        = attributes.pPrice>

<!--- Make sure both lists are same length --->
<CFIF ListLen(listLineID) NEQ ListLen(listQuantityNew)>
    The application quit because the length of list pLineID and list pQuantityChange were not equal.
    <CFABORT>
</CFIF>

<CFLOOP index="loopIndex"
        From = "1"
        To = "#ListLen(listLineID)#">
    <CFSET thisLineID       = Trim(ListGetAt(listLineID, loopIndex))>
    <CFSET thisQuantityNew  = Trim(ListGetAt(listQuantityNew, loopIndex))>
    <CFSET thisQuantityOld  = Trim(ListGetAt(listQuantityOld, loopIndex))>
    <CFSET thisPrice        = Trim(ListGetAt(listPrice, loopIndex))>

    <CFIF NOT IsNumeric(thisLineID) OR NOT IsNumeric(thisQuantityNew)>
        The application quite because either thisLineID or thisQuantityNew is not numeric.
    </CFIF>

    <CFIF thisQuantityNew EQ 0>
        <!--- Remove Item Order from database --->
        <!---go ahead and remove instead of changing qty to zero, that way zero is only used for empty carts--->
        <CFQUERY Name="removeLineItem" Datasource="#dsnCart#">
            DELETE tb_orders
            WHERE pk_line_id = #thisLineID#
        </CFQUERY>
    <CFELSE>
        <!--- Change quantity of Item Order ...and update price if needed --->
        <CFSET bracketedPrice = thisPrice><!---
        <CFIF thisQuantityOld LT 5 AND thisQuantityNew GT 4>
            <CFSET bracketedPrice = thisPrice * 95/100>
        <CFELSEIF thisQuantityOld GT 4 AND thisQuantityNew LT 5>
            <CFSET bracketedPrice = thisPrice * 100/95>
        </CFIF>--->
        <!--- these other 2 possibilities are not needed in the conditional
        <CFIF thisQuantityOld < 5 AND thisQuantityNew LT 5>
            no change
        <CFIF thisQuantityOld GT 4 AND thisQuantityNew GT 4>
            no change
        --->
        <CFQUERY Name="quantityChange" Datasource="#dsnCart#">
            UPDATE tb_orders
            SET in_quantity = #thisQuantityNew#, 
                sm_price = #bracketedPrice#
            WHERE pk_line_id = #thisLineID#
        </CFQUERY>
    </CFIF>
</CFLOOP>

<CFSET caller.rSuccess = true>

