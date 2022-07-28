<!--- ==================================================================================

                                *** _cartCustomerInfo.CFM ***

Template:       _cartCustomerInfo.cfm
Description:    Inserts Customer info into database.
Author:         Brian Willy (bwilly)
Date:           9/18/99 

Syntax:         <CF__cartCustomerInfo
                    Type        = 'billing|shipping'
                    Method      = 'apply|extract'
                    Special     = 'copyBilltoShip|copyShiptoBill' *overrides type and method 
                    
                    existingAddressID = 'id of address selected by user'

                    nameLast    = ""
                    nameFirst   = ""
                    address1    = ""
                    address2    = ""
                    city        = ""
                    state       = ""
                    zipCode     = ""
                    country     = ""
                    phone1      = ""
                    phone2      = ""
                    fax         = ""
                    email       = ""
                    
                    userAgent   = ""
                    appName     = ""

                    rSuccess = "">

*** NOTES:          will also record userAgent, appName when applying address
                    (move out of here)

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CFPARAM Name="attributes.type" Default="">
<CFPARAM Name="attributes.method" Default="">
<CFPARAM Name="attributes.special" Default="">
<CFPARAM Name="attributes.existingAddressID" Default="">

<CFSET thisType = attributes.type>
<CFSET thisMethod = attributes.method>
<CFSET thisSpecial = attributes.special>

<CFSET caller.rSuccess = true>

<!--- See if user has identity cookie or create if none--->
<!---(by this time, the user will already have a cookie from _cartAddItem.cfm; this 
would be used if there was a sign-up feature or if there was a way for the user
to enter his info before adding to cart--in that case, this code has to check if
user id still exists in db like in _cartAddItem)--->
<CFIF IsDefined('cookie.CUSTOMERID')>
    <CFSET thisCustomerID = Decrypt(cookie.CUSTOMERID, cartKey)>
<CFELSE>
    <CFIF thisMethod IS "extract">
        <!--- Can't extract cumstomer info w/o cookie --->
        <CFSET caller.rSuccess = false>
        <CFEXIT>
    <CFELSE>
        <CF__cartSetCustomerCookie rCustomerID="">
        <CFSET thisCustomerID = rCustomerID>
        <CFSET thisCustomerID_encrypt = Encrypt(thisCustomerID, cartKey)>
        <CFCOOKIE Name="CUSTOMERID" Value="#thisCustomerID_encrypt#" Expires="never">
    </CFIF>
</CFIF>

<!--- Determine whether address info exists for customer --->
<CFQUERY Name="checkForAddressInfo" Datasource="#dsnCart#">
    SELECT in_address_bill_id, in_address_ship_id
    FROM tb_customers
    WHERE pk_customer_id = #thisCustomerID#
</CFQUERY>

<CFIF checkForAddressInfo.in_address_bill_id LT 1>
    <CFSET addressBillingExist = false>
<CFELSE>
    <CFSET addressBillingExist = true>
</CFIF>

<CFIF checkForAddressInfo.in_address_ship_id LT 1>
    <CFSET addressShippingExist = false>
<CFELSE>
    <CFSET addressShippingExist = true>
</CFIF>

<CFIF (checkForAddressInfo.in_address_bill_id GT 1 AND checkForAddressInfo.in_address_ship_id GT 1) 
       AND 
      (checkForAddressInfo.in_address_bill_id EQ checkForAddressInfo.in_address_ship_id)>      
      <CFSET previousCustomerWithNoShipping = true>
<CFELSE>
      <CFSET previousCustomerWithNoShipping = false>
</CFIF>
		
<!--- Special Parameter -------------------------------------------------------------------->
<CFSWITCH Expression="#attributes.special#">
    <!--- Copy Billing Address to Shipping --->
    <CFCASE Value="copyBilltoShip">
        <CFQUERY Name="copyBilltoShip" Datasource="#dsnCart#">
            UPDATE tb_customers
            SET in_address_ship_id = (SELECT in_address_bill_id 
                                      FROM tb_customers
                                      WHERE pk_customer_id = #thisCustomerID#)
            WHERE pk_customer_id = #thisCustomerID#
        </CFQUERY>
    </CFCASE>    
    <!--- Copy Shipping Address to Billing --->
    <CFCASE Value="copyShipToBill">
        <CFQUERY Name="copyShiptoBill" Datasource="#dsnCart#">
            UPDATE tb_customers
            SET in_address_bill_id = (SELECT in_address_ship_id 
                                      FROM tb_customers
                                      WHERE pk_customer_id = #thisCustomerID#)
            WHERE pk_customer_id = #thisCustomerID#
        </CFQUERY>
    </CFCASE>
</CFSWITCH>
<!--- End Special Parameter ---------------------------------------------------------------->


<!--- Set up variable for bill or ship as owner of address --->
<CFIF thisType IS "billing">
    <CFSET billORship        = "in_address_bill_id"><!---
    <CFSET existingAddressID = "#SESSION.billingAddressID#">--->
<CFELSE>
    <CFSET billORship        = "in_address_ship_id"><!---
    <CFSET existingAddressID = "#SESSION.shipingAddressID#">--->
</CFIF>

<!--- Apply Billing or Shipping Address ---------------------------------------------------->
<CFIF thisMethod IS "apply">
    <!--- Insert address as new --->    
    <CFIF 
          <!---if there is no billing --->
          (thisType IS "billing" AND addressBillingExist IS false) 
           OR 
          <!---if there is no shipping --->
          (thisType IS "shipping" AND addressShippingExist IS false) 
           OR 
          <!---if bill and ship where the same and now shipping in different--->
          (thisType IS "shipping" AND previousCustomerWithNoShipping IS true)>
        <CFQUERY Name="insertAddress" Datasource="#dsnCart#">
            INSERT tb_address(
                vc_name_last,
                vc_name_first,
                vc_country,
                vc_address1,
                vc_address2,
                vc_city,
                vc_state,
                vc_zip
                )
            VALUES(
                '#attributes.nameLast#',
                '#attributes.nameFirst#',
                '#attributes.country#',
                '#attributes.address1#',
                '#attributes.address2#',
                '#attributes.city#',
                '#attributes.state#',
                '#attributes.zipCode#'
                )

            UPDATE tb_customers
            SET #billORship# = @@identity
            <!---this line was added by anna a long time ago--->
            WHERE pk_customer_id = #thisCustomerID#
            
            <!---add this new address to the custID/addresses table--->
            INSERT tb_custIDaddresses
                (in_customer_id, 
                in_address_id)
            VALUES
                (#thisCustomerID#, 
                @@identity)
        </CFQUERY>
    <!--- Update address info --->
    <CFELSE>
        <!---user may have hit the back button and process checkout2 again, in which case an update needs to be made--->
        <!---$$$$$$ THIS WON'T BE USED BECAUSE UPDATES ARE DONE IN YOURACCOUT$$$$$$--->
        <!---THIS SHOULD ONLY HAPPEN WHEN COMING FROM YOURACCOUNT --->
        <!---still need to update existing address in case changes were made, but don't overwrite the address whose id is in tb_customers, update the proper addressID--->
        <CFQUERY Name="updateAddress" Datasource="#dsnCart#">
            UPDATE tb_address
            SET vc_name_last    = '#attributes.nameLast#',
                vc_name_first   = '#attributes.nameFirst#',
                vc_country      = '#attributes.country#',
                vc_address1     = '#attributes.address1#',
                vc_address2     = '#attributes.address2#',
                vc_city         = '#attributes.city#',
                vc_state        = '#attributes.state#',
                vc_zip          = '#attributes.zipCode#'

            WHERE pk_address_id = (SELECT #billORship# 
                                   FROM tb_customers
                                   WHERE pk_customer_id = #thisCustomerID#)
<!---
            WHERE pk_address_id = #attributes.existingAddressID#--->
        </CFQUERY>
        <!---update ship id or bill id in customer info if address wasn't newly created-- done in yourAccount--->
        <CFQUERY Name="q_updateCurrentShipBillAddress" Datasource="#dsnCart#">
            UPDATE tb_customers
            SET #billORship# = (SELECT #billORship# 
                               FROM tb_customers
                               WHERE pk_customer_id = #thisCustomerID#)
            WHERE pk_customer_id = #thisCustomerID#
        </CFQUERY>
    </CFIF>
    
<!--- Extract Billing or Shipping Address ------------------------------------------>
<CFELSEIF thisMethod IS "extract">
    <CFQUERY Name="rsAddress" Datasource="#dsnCart#">
        SELECT * 
        FROM tb_address
        WHERE pk_address_id = (SELECT #billORship# 
                               FROM tb_customers
                               WHERE pk_customer_id = #thisCustomerID#)
    </CFQUERY>
    

    <CFOUTPUT Query="rsAddress">
        <CFIF rsAddress.recordCount NEQ 1>
            <CFSET caller.rSuccess = false>
            <CFEXIT>
        <CFELSE>
            <CFSCRIPT>
                caller.nameLast     = vc_name_last;
                caller.nameFirst    = vc_name_first;
                caller.address1     = vc_address1;
                caller.address2     = vc_address2;
                caller.city         = vc_city;
                caller.state        = vc_state;
                caller.zipCode      = vc_zip;
                caller.country      = vc_country;
                caller.phone1       = vc_phone1;
                caller.phone2       = vc_phone2;
                caller.fax          = vc_fax;
                caller.email        = vc_email;
            </CFSCRIPT>
        </CFIF>
    </CFOUTPUT>
</CFIF>
