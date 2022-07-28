<!--- ==========================================================================

Template:           admin_searchOrdersEBAY.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/9/2008  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF Len(URL.ebayBuyerEmail) GT 0>
    <CFQUERY NAME="q_allEbay" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_ebayOrders
        WHERE vc_BuyerEmail = '#Trim(URL.ebayBuyerEmail)#' 
        OR vc_UserId = '#Trim(URL.ebayBuyerEmail)#'
        OR vc_BuyerPhoneNumber LIKE '%#Trim(URL.ebayBuyerEmail)#%'
        OR vc_ItemNumber = '#Trim(URL.ebayBuyerEmail)#'
        OR vc_PayPalTransactionID = '#Trim(URL.ebayBuyerEmail)#'
    </CFQUERY>    
    
    The ebay order number(s) for <B><CFOUTPUT>#URL.ebayBuyerEmail#</CFOUTPUT></B> is/are:<BR><BR>
    <CFOUTPUT QUERY="q_allEbay">
        <A HREF="admin_orders.cfm?thisInvoiceNumber=#vc_TransactionID#" TARGET="frame_admin">#vc_TransactionID#</A> (click to open in admin)<BR><BR>
    </CFOUTPUT><BR><BR><BR><BR><BR>
<CFELSE>    
append the ebay buyer's email to the url above (after the "="), then hit Enter to return the ebay order # <BR><BR>
...OR the last 4 of their phone number! <IMG SRC="http://www.fish.state.pa.us/images/new.gif" ALT="" BORDER="0" STYLE="position:relative;top:1"><BR><BR>
...OR their eBay userID! <IMG SRC="http://www.fish.state.pa.us/images/new.gif" ALT="" BORDER="0" STYLE="position:relative;top:1"><BR><BR>
...OR the Item # (ebay's item number, ex: 130204975902) <IMG SRC="http://www.fish.state.pa.us/images/new.gif" ALT="" BORDER="0" STYLE="position:relative;top:1"><BR><BR>
...OR PayPal Transaction ID  (Unique Transaction ID ex: 45W98903VD1723800)
 <IMG SRC="http://www.fish.state.pa.us/images/new.gif" ALT="" BORDER="0" STYLE="position:relative;top:1">
</CFIF>