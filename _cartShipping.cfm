<!--- ==================================================================================

                                *** _cartShipping.CFM ***

Template:       _cartShipping.cfm
Description:    Calculate shipping based on cart contents.
                Insert shipping method into database.
Author:         Brian Willy (bwilly)
Date:           9/19/99

Syntax:         <CF__cartShipping
                    pAction     = "[apply|extract]"
                    pCarrier    = "[UPS|fedEx|priorityMail]"
                    pMethod     = "[standard|secondDay|nextDay]"
                    pFormula    = "[]"
                    rShipTotal  = "[integer]">

*** NOTES:      Shipping carrier not yet working, therefore no apply statement yet.

						MODIFIED BY TONY:
						LINES 36-46 WERE ADDED IN ORDER TO APPLY A 
						TABULAR PRICING SCHEME FOR SHIPPING FOR NP			
						--Tony

==================================================================================== --->

<CFINCLUDE Template="cartINI.cfm">

<CF__cartView   rArrayCart  = "[array]"
                rRowCount   = "[integer]"
                rSubTotal   = "[integer]"
                rSuccess    = "[true|false]">

<CFSET wgtTotal = 0>                
<CFLOOP INDEX="loopCount" FROM="1" TO="#rRowCount#">
    <CFQUERY NAME="q_wgt" DATASOURCE="#application.bhs_inventory1#">
        SELECT wgt
        FROM tb_detail
        WHERE stk_num = '#rArrayCart[loopCount][xSKU]#'    
    </CFQUERY>
    <CFIF q_wgt.RecordCount GT 0.1>
        <CFSET wgtTotal = wgtTotal + (q_wgt.wgt * rArrayCart[loopCount][xQuantity])>
    <CFELSE>
        <CFMAIL TO="service@BuyHardwareSupplies.com" FROM="BHS Server<tbilbao@rpcpackaging.com>" SUBJECT="ERROR!: bhs user view/adding item w/no shipping!" BCC="tbilbao@BuyHardwareSupplies.com">
            The customer below has an item with zero weight in his cart.  Fraud?
            SKU: #rArrayCart[loopCount][xSKU]#
            custID: 
            <CFIF IsDefined("SESSION.email")>#session.custID# #chr(13)##chr(10)# 
            #session.referer#
            <CFELSE>
            0
            </CFIF>       
            Find order by custID and associate.
            
            If customer ever completes order, confirm shipping amount, items amount, etc.
        </CFMAIL>
    </CFIF> 
</CFLOOP>

<CFIF SESSION.shippingSpeed IS "standard" AND SESSION.s_state NEQ "AK" AND SESSION.s_state NEQ "HI">
    <CFSET flat = application.shippingStandard_flat>
    <CFSET lb   = application.shippingStandard_lb>
<CFELSEIF SESSION.shippingSpeed IS "expedited" AND SESSION.s_state NEQ "AK" AND SESSION.s_state NEQ "HI">
    <CFSET flat = application.shippingExpedited_flat>
    <CFSET lb   = application.shippingExpedited_lb>
<CFELSE>
    <CFSET flat = application.shippingAKHI_flat>    
    <CFSET lb   = application.shippingAKHI_lb>
</CFIF>
<CFSET shipTotal_standard   = application.shippingStandard_flat  + (wgtTotal * application.shippingStandard_lb)>
<CFSET shipTotal_expedited  = application.shippingExpedited_flat + (wgtTotal * application.shippingExpedited_lb)>
<CFSET shipTotal_AKHI       = application.shippingAKHI_flat      + (wgtTotal * application.shippingAKHI_lb)>
<CFSET shipTotal_this       = flat + (wgtTotal * lb)>

<CFSET caller.rShipTotal_standard   = shipTotal_standard>
<CFSET caller.rShipTotal_expedited  = shipTotal_expedited>
<CFSET caller.rshipTotal_AKHI       = shipTotal_AKHI>
<CFSET caller.rShipTotal            = shipTotal_this>


