<!--- ==========================================================================

Template:           cfmail_cybercashError.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               5/1/2004

Description:        include in thankYou.cfm;
                    an email to myself when a cybercash error occurs

Notes:              copied over from NP 9/04
                        
=========================================================================== --->

<CFMAIL TO="service@buyhardwaresupplies.com" FROM="BHS Server<tbilbao@rpcpackaging.com>" SUBJECT="authorize.net error - order #this_invoiceNumber#">
order #this_invoiceNumber#
status: (((#this_status#)))
error_code: (((#this_error_code#)))
error_message: (((#this_error_messageLONG#)))

Associate with order and close.

Thanks,
BHS Server
</CFMAIL>