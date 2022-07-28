<!--- ==================================================================================

                                *** _cartOwnerChange.CFM ***

Template:       _cartOwnerChange.cfm
Description:    Called when a customer just logged in after filling his/her cart, but the cookied
                customerID that was used with the cart was the owner of the machine, not the user
                that just logged in.
Author:         Brian Willy (bwilly)
Date:           12/21/99

Syntax:         <CF__cartOwnerChange    pWrongID  = ""
                                        pCorrectID  = "">

*** NOTES:      This script would not be necessary if the user had to log in before filling
                the cart, but that is not the best thing to force upon a shopper.

                Must be called before an invoice is created!

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET oldID = attributes.pWrongID><!--- higher number (new ID assigned on return)--->
<CFSET newID = attributes.pCorrectID><!---lower number (first ID ever assigned) --->

<CFQUERY Name="moveCart" Datasource="#dsnCart#">
    UPDATE tb_orders
    SET in_customer_id = #newID#<!---lower number (first ID ever assigned) --->
    WHERE in_customer_id = #oldID#<!--- higher number (new ID assigned on return)--->
    AND in_status_id = 1
</CFQUERY>

<!--- Now set the cookie to reflect the new customerID of this computer --->

<CFSET thisCustomerID_encrypt = Encrypt(newID, cartKey)><!---lower number (first ID ever assigned) --->

<!--- Set Cookie --->
<CFCOOKIE NAME="CUSTOMERID" VALUE="0" EXPIRES="NOW"><!--- needed? --->
<CFCOOKIE Name="CUSTOMERID" Value="#thisCustomerID_encrypt#" Expires="never">
