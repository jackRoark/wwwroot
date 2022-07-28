<!--- ==================================================================================

                                *** _cartLogin.CFM ***

Template:       _cartLogin.cfm
Description:    Receives Username and Password.  Compares Username and Password to database.
                If successful, but cookied custID does not match custID of username, then cart is
                copied over to username's custID and cookie custID is updated to reflect change.
Author:         Brian Willy (bwilly)
Date:           12/21/99

Syntax:         <CF__cartLogin  pUserName   = ""
                                pPassword1  = ""
                                pPassword2  = ""
                                pLoginType  = "[new|return]"
                                rCustomerID = ""
                                rSuccess    = [true|false]
                                rWarning    = "">

*** NOTES:

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFPARAM Name="attributes.pPassword2" Default="">

<CFSCRIPT>
    thisLoginType   = attributes.pLoginType;
    thisUn          = Trim(attributes.pUserName);
    thisPw1         = Trim(attributes.pPassword1);
    thispw2         = Trim(attributes.pPassword2);
</CFSCRIPT>

<CFSET caller.rSuccess = true>
<CFSET caller.rWarning = "">

<CF__cartIsCustomer rIsCustomer = "[true|false]" rID = "[integer]">
<!--- Error trap --->
<CFIF rIsCustomer IS false>
    <CFSET caller.rSuccess = false>
    <CFSET caller.rWarning = "CustomerID and cookie do not yet exist.">
    <CFEXIT>
</CFIF>
<CFSET ckCustomerID = rID> <!--- cookied customerID --->

<!--- Start --->

<!--- ========================================================================================= --->
<!--- =============================         New Customer            =========================== --->
<!--- ========================================================================================= --->

<CFIF thisLoginType IS "new">
    <!---if new, these are also passed and stored--->
    <CFSCRIPT>
        thisFirstName   = Trim(attributes.pFirstName);
        thisLastName    = Trim(attributes.pLastName);
        thisPhone       = Trim(attributes.pPhone);
        thisFax         = Trim(attributes.pFax);
    </CFSCRIPT>
    <!--- See if username is available --->
    <CFQUERY Name="rsUserName" Datasource="#dsnCart#">
        SELECT pk_customer_id FROM tb_customers
        WHERE vc_username = '#thisUn#'
    </CFQUERY>

    <!--- Username is NOT available --->
    <CFIF rsUserName.recordCount>
        <CFSET caller.rSuccess = false>
        <CFSET caller.rWarning = "Username not available">
        <CFEXIT>

    <!--- Username IS available --->
    <CFELSE>
        <!--- See if pw1 and pw2 match --->
        <CFIF thisPw1 NEQ thisPw2>
            <CFSET caller.rSuccess = false>
            <CFSET caller.rWarning = "Passwords do not match">
            <CFEXIT>

        <!--- Passwords match and username is available, so insert info to custID record --->
        <CFELSE>
            <!--- See if this machine already associated with existing user.  If so, then cart must be moved to this new user. --->
            <CFQUERY Name="checkCustomerID" Datasource="#dsnCart#">
                SELECT vc_username FROM tb_customers
                WHERE pk_customer_id = #ckCustomerID#
            </CFQUERY>

            <!--- If the username has any length, then this is not a newly created id.  It belongs to the owner of this computer, but the user wants to be a new customer --->
            <CFIF Len(checkCustomerID.vc_username)>
                <CFSET oldID = ckCustomerID>

                <!--- Create a new customerID for this person that is trying to login as a new user, but could already have a populated cart in the id of the computer owner --->
                <CF__cartSetCustomerCookie rCustomerID="[integer]">
                <CFSET newID = rCustomerID>

                <CF__cartOwnerChange    pWrongID="#oldID#" pCorrectID="#newID#">
                <CFSET ckCustomerID = newID>
            </CFIF>

            <!--- Insert username and password --->
            <CFQUERY Name="insertNewUserName" Datasource="#dsnCart#">
                UPDATE tb_customers
                SET vc_username     = '#thisUn#',
                    vc_password     = '#thisPw1#',
                    vc_firstName    = '#thisFirstName#',
                    vc_lastName     = '#thisLastName#',
                    vc_phone        = '#thisPhone#',
                    vc_fax          = '#thisFax#'
                WHERE pk_customer_id = #ckCustomerID#
            </CFQUERY>
            
            <CFSET caller.rCustomerID = ckCustomerID>

            <!--- Done with all tasks related to new customer login --->
        </CFIF>
    </CFIF>

<!--- ========================================================================================= --->
<!--- =======================            Existing Customer            ========================= --->
<!--- ========================================================================================= --->

<CFELSEIF thisLoginType IS "return">
    <!--- Find Username and password from Database --->
    <CFQUERY Name="rsPassword" Datasource="#dsnCart#">
        SELECT pk_customer_id, vc_password FROM tb_customers
        WHERE vc_username = '#thisUn#'
    </CFQUERY>

    <!--- Did not find Username --->
    <CFIF rsPassword.recordCount LT 1>
        <CFSET caller.rSuccess = false>
        <CFSET caller.rWarning = "username did not match">
        <CFEXIT>

    <!--- Password did not match --->
    <CFELSEIF rsPassword.vc_password NEQ thisPw1>
        <CFSET caller.rSuccess = false>
        <CFSET caller.rWarning = "password did not match">
        <CFEXIT>

    <!--- Username and Password are valid --->
    <CFELSE>
        <CFSET dbCustomerID = rsPassword.pk_customer_id>

        <!--- Now see if the custID of username is custID of cookied user --->
        <CFIF dbCustomerID EQ ckCustomerID>
            <CFSET caller.rCustomerID = dbCustomerID>
            <CFEXIT>
            <!--- Done logging in existing customer --->

        <!--- This is an existing customer, but dbCustomerID is not that of ckCustomerID --->
        <!--- Must copy populated cart from ckCustID to dbCustID and set cookie --->
        <CFELSE>
            <CF__cartOwnerChange pWrongID  = "#ckCustomerID#" pCorrectID  = "#dbCustomerID#">
            <CFSET caller.rCustomerID = dbCustomerID>
        </CFIF>

        <!--- Moved ownership of cart from computerOwner to login CustomerID --->
        <!--- Existing customer is logged in, and we are done --->
        
    </CFIF>

<!--- ========================================================================================= --->
<!--- ========================================================================================= --->

<CFELSE>
    <CFSET caller.rSuccess = false>
    <CFSET caller.rWarning = "pLoginType did not contain a valid string.">
    <CFEXIT>
</CFIF>



