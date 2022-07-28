<!--- =================================================================================

                                *** _cartSetCustomerCookie.CFM ***

Template:       _cartSetCustomerCookie.cfm
Description:    Gets a unique id from Datasource for creating a new customer.
Author:         Brian Willy (bwilly)
Date:           10/14/99

Syntax:         <CF__cartSetCustomerCookie pCustomerID="[integer]" rCustomerID="[integer]">

*** NOTES:      If pCustomerID is defined, this will be the value that the cookie is set to.
 
==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFSET createNewID = true>

<CFIF IsDefined('attributes.pCustomerID')>
    <CFIF IsNumeric(attributes.pCustomerID)>
        setID sees that a value is being passed in.
        <CFSET thisCustomerID = attributes.pCustomerID>
        <CFSET createNewID = false>
    </CFIF>
</CFIF>

<CFIF createNewID IS true>
    <!--- Add only the current date/time to record and r pk_customer_id as "statusCode" ---><!--- 
    <CFSTOREDPROC
        Procedure   = "sp_createCustomerID"
        Datasource  = "#dsnCart#"
        returnCode  = "yes">
    <CFSET thisCustomerID = cfstoredproc.statusCode> --->
    <CFSET thisCustomerID = "7432">
</CFIF>

<CFSET thisCustomerID_encrypt = Encrypt(thisCustomerID, cartKey)>

<!--- Set Cookie --->
<CFCOOKIE Name="CUSTOMERID" Value="#thisCustomerID_encrypt#" Expires="never">

<!--- Set Client Variable for a page that may need this value before it is written as a cookie --->
<CFSET client.CUSTOMERID = thisCustomerID>

<!--- r thisCustomerID --->
<CFSET caller.rCustomerID = thisCustomerID>

