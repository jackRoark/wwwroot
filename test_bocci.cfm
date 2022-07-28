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
bocce, just #1 - #13:
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '82279' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI><CFIF in_Quantity GT 1><B STYLE="font-weight:bold;color:blue"></CFIF>#in_Quantity#</B>
     <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>
<HR>
dartboard, just #1 - #9
<BR>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '8066771' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI><CFIF in_Quantity GT 1><B STYLE="font-weight:bold;color:blue"></CFIF>#in_Quantity#</B>
    <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#,#vc_BuyerEmailAddress#</CFOUTPUT></OL>

<br /><br />
<cfdump var="#APPLICATION#">