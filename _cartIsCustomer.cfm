<!--- ==================================================================================

                                *** _cartIsCustomer.CFM ***

Template:       _cartIsCustomer.cfm
Description:    Checks to see if customer cookie exists.
Author:         Brian Willy (bwilly)
Date:           9/15/99

Syntax:         <CF__cartIsCustomer rIsCustomer = "[true|false]"
                                            rID = "[integer]">

*** NOTES:

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFIF NOT IsDefined("cookie.CUSTOMERID")>c1
    <CFSET caller.rIsCustomer = false>
    <CFSET caller.rID = 0>
<CFELSE>
    <CFSET caller.rIsCustomer = true>
    <CFSET caller.rID = Decrypt(cookie.CUSTOMERID, cartKey)>
</CFIF>


