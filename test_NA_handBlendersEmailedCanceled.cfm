<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<STYLE>BODY{font-family:tahoma;font-size:10px;}A.visited:black</STYLE>
<BODY LINK="Black" VLINK="Black" ALINK="Red">
<OL>

<LI><B>SKU 6094809, Hand Blender, some below were emailed saying we canceled, and tony canceled all at once, <A HREF="http://10.1.10.18/helpdesk/index.php/display/NWI-68861-935/">Ticket ID: 3623</A>   </B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '6094809'
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    AND ch_OrderPostedDate > '2008-12-26'
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>
    <CFIF in_Quantity GT 1><B STYLE="font-weight:bold;color:blue"></CFIF>#in_Quantity#</B>
    <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" 
    TARGET="frame_admin"<CFIF in_Quantity GT 1> STYLE="color:blue"</CFIF>>#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>

