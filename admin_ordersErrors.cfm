<!--- ==========================================================================

Template:           admin_ordersErrors.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/3/2006  

Description:        displays errors

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<DIV ALIGN="center"><BR><BR><SPAN STYLE="color:red">
Order number "<B STYLE="color:black"><CFOUTPUT>#URL.thisInvoiceNumber#</CFOUTPUT></B>" was not found.</SPAN><BR><BR>
<A HREF="javascript:history.back(1)">back</A></DIV>