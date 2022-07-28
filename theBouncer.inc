<!--- ==========================================================================

Template:           theBouncer.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com 
Date:               5/18/2004 

Description:        keeps user that checked out already out of checkout pages 

Notes:              
                        
=========================================================================== --->
<!--- if user IS NOT customer, take him back so he can see his cart is empty--->
<CF__CARTISCUSTOMER
    RISCUSTOMER = "[true|false]"
    RID = "[integer]">
<CFIF RISCUSTOMER IS "false">
    <CFLOCATION url="template_checkout.cfm?step=cart&notIsCustomer" ADDTOKEN="No">
<!--- if user IS customer, but his cart is empty, take him back...--------- --->    
<CFELSE>
    <CF__CARTVIEW
        RSUCCESS="[true|false]"
        RSUBTOTAL="[integer]"
        RROWCOUNT="[integer]"
        RARRAYCART="[array]">
    <CFIF RSUBTOTAL IS 0>
        <CFLOCATION url="template_checkout.cfm?step=cart&action=cartIsEmpty" ADDTOKEN="No">
    </CFIF>
</CFIF>