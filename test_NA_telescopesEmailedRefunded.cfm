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

<LI><B>telescope orders that bulk email was sent to and need to be canceled/refunded, Ticket ID: 1852</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID, in_Quantity, ch_ORderDate, vc_BuyerEmailAddress
    FROM tb_sellerCentralOrders,  tb_sellerCentralOrderLines
    WHERE ch_AmazonOrderID IN (
    '104-2729962-6388233','105-0252011-6067403','002-7273770-0346650','104-1900600-9854657','102-5226087-8774652','105-8031042-3416217','105-0696838-2381842','103-6955333-8249867','002-2736127-7347469','102-7563609-9185853','104-5893622-7213802','104-5949610-9877825','105-5888048-9610636','105-5480071-6765863','105-5420738-8870658','002-0255567-8908229','105-7063321-0287465','102-6152922-6199465','103-2974407-8983404','104-0024162-8794640','102-7384642-4076266','102-3273674-9877802','104-0826671-7085811','104-1397867-4525018','103-5384878-0908210'
    )
    AND tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID
    ORDER BY ch_OrderDate DESC
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>
    <CFIF in_Quantity GT 1><B STYLE="font-weight:bold;color:blue"></CFIF>#in_Quantity#</B>
    <A ONCLICK="this.style.color='red'" HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#ch_AmazonOrderID#" 
    TARGET="frame_admin"<CFIF in_Quantity GT 1> STYLE="color:blue"</CFIF>>#ch_AmazonOrderID#</A>
#Left(ch_ORderDate,"10")#, #vc_BuyerEmailAddress#</CFOUTPUT></OL>

