<!--- ==========================================================================

Template:           admin_checkIfOrderAlreadyPlaced_message.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/28/2008  

Description:        

Notes:              
                        
=========================================================================== --->
<BODY BGCOLOR="Red" TEXT="Black">
<CFOUTPUT>
<H1>Wasn't order #URL.orderNumber# already placed?!?</H1><BR><BR>
<H2>This isn't the first time someone has clicked on the Customer Name with the most likely intention of PLACING THE ORDER!</H2>
<H3>Check ##1:<BR>
Acenet, Ordering/Invoicing, Ordering, Special Ordering, Special Order Listing, and "Filter" by "Comments/Store P.O." = #URL.orderNumber#<BR><BR>
Check ##2:<BR>
Admin, show links, orders processed on acenet (SOAs), stockNumber = this SKU
</H3>
</CFOUTPUT>
</BODY>