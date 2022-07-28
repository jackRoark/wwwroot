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

<LI><B>levels, Ticket ID: 1857</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '2191724' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI><CFIF in_Quantity GT 1><B STYLE="font-weight:bold;color:blue"></CFIF>#in_Quantity#</B> <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin"<CFIF in_Quantity GT 1> STYLE="color:blue"</CFIF>>#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>





<LI><B>telescopes, Ticket ID: 1852 </B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '8209777' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>




<LI><B>pasta roller</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '6095632' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>





<LI><B>Sponge</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '1233683' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>






<LI><B>pizzaz</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '6067094' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>






<LI><B>shaver</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '6137392' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>






<LI><B>zylis</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '6130090' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>




<LI><B>heater</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '34844' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>




<LI><B>piano lamp</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '3026168' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>




<LI><B>corel</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE vc_SKU = '60403' 
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>#in_Quantity# <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" TARGET="frame_admin">#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>
