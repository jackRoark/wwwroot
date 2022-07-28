<!--- ==================================================================================

                                *** cartINI.CFM ***

Template:       cartINI.cfm
Description:    Initialization of site-specific cart required parameters
Author:         Brian Willy (bwilly)
Date:           10/14/99

*** NOTES:      Client Management MUST be turn ON.  The only reason for this is because the cartView
                page required a cookie to work and when an item is first added to the cart and the
                next page needs access to the cookie, it is not there because the page hasn't stopped yet.
                To get around this, I have to use client management.

                When calling rWarning in any tag, first confirm that rSuccess was FALSE.  Otherwise,
                CF will crash, as rWarning will be undefined.

                When switching over to the secure server, here are the issues:
                The custom tags automatically check the browser's cookie to see if there is a customer ID.
                The browser does not and cannot share the customer cookie between these two servers.  Therefore,
                without proper coding, a new customerID would be set upon arriving at the secure server.
                To avoid this, the existing customerID must be passed to the secure server on the first run.

                I cleaned this up a lot.  see vss previous versions 

==================================================================================== --->
<!---(later these should be changed to request scope variables so as to not have to call cart.ini from every custom tag)--->
<CFSET dsnCart = "#application.bhs_cart1#">
<CFSET Request.dsnCart = "#application.bhs_cart1#">

<CFSET cartKey = "thisIsMyCrazyCartKey">

<!--- Cart Array Variables ---> <!--- 'x' for index --->
<CFSET xLineID      = 1>
<CFSET xItemID      = 2>
<CFSET xSKU         = 3>
<CFSET xQuantity    = 4>
<CFSET xPrice       = 5>
<CFSET xH1          = 6>
<CFSET xH2          = 7>
<CFSET xLineTotal   = 8>

<!--- Tax --->
<!--- enter 2 letter State abbr. as comma delimited for any state requiring a tax to be calculated --->
<CFSET listStateSalesTax = "MA">
<!--- end cart.ini -------------------------------------------------------- --->