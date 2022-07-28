<!--- ==========================================================================

Template:           cfmail_toUser.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               5/1/2004

Description:        include in thankYou.cfm;
                    a confirmation to the user after a successful transaction

Notes:              copied over from NP 9/04
                        
=========================================================================== --->
<!---commas mess up "To:" in CFMAIL--->
<CFSET fixed_firstName = REReplaceNoCase(this_firstName, "[^[:alnum:]]", " ", "ALL")>
<CFSET fixed_lastName = REReplaceNoCase(this_lastName, "[^[:alnum:]]", " ", "ALL")>
<CFMAIL 
	TO="#fixed_firstName# #fixed_lastName# <#this_email#>"
	FROM="BuyHardwareSupplies.com<tbilbao@buyHardwareSupplies.com>"
    BCC="tbilbao@buyHardwareSupplies.com"
	subject="Thank you for your order! (#this_invoiceNumber#)">		
Dear #makeTitleCase(fixed_firstName)# #makeTitleCase(fixed_lastName)#,

This email confirms your order at BuyHardwareSupplies.com.

Order number:  #this_invoiceNumber#

Item(s):  
<CFLOOP QUERY="q_lineItems"> 
#in_quantity#) #vc_header1#, #vc_header2# #chr(13)##chr(10)# 
</CFLOOP>

Total amount:  #DollarFormat(this_total)#

This amount has been charged to your credit card
ending with digits #right(this_ccnumberVisible, 4)#.

Thank you for shopping at BuyHardwareSupplies.com,

BuyHardwareSupplies.com Staff
service@buyhardwaresupplies.com
http://BuyHardwareSupplies.com
</CFMAIL>	