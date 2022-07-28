<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF IsDefined("FORM.")>
    <CFQUERY>
        SELECT *
        FROM tb_specialOrderListings, tb_orderDetails
        WHERE 1 = 1
        AND ch_upsTrackingN LIKE '%1Z%'
        AND ch_orderNumber LIKE '%F%'
        AND (vc_aceInvoiceNumber LIKE '%LKE%' OR vc_aceInvoiceNumber LIKE '%LJE%' OR vc_aceInvoiceNumber LIKE '%LLE%')
        AND vc_stockNumber = '88562'
        AND vc_shippingPickupInfo LIKE '%THERESA CHOW%'
        AND vc_customerPON = '6105894'
        AND vc_commentsStorePON LIKE '%058-8410343-3589119%'
        AND dt_extractDate > '2005-10-01 00:00:00.000'
        AND dt_extractDate < '2005-12-15 00:00:00.000'
        AND ch_rsc = 'E'
        AND sm_totalCost = 24.00
        AND ch_upsTrackingN = ''
        AND b_checkStatement = 1
        AND vc_orderNumber LIKE 'vc_commentsStorePON%'
        AND vc_notes <> ''
        ORDER BY dt_extractDate DESC
    </CFQUERY>
</CFIF>
<FORM>
<TABLE>
<TR>
	<TD>date</TD>
	<TD><INPUT TYPE="Text" NAME="text_date" VALUE=""</TD>
</TR>
</TABLE>


</FORM>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
        <TR>
        <TD>Customer P.O.#</TD>
        <TD>Stock Number</TD>
        <TD>RSC</TD>
        <TD>Ord Qty</TD>
        <TD>Create Date</TD>
        <TD>Extract Date</TD>
        <TD>Shipping Method</TD>
        <TD>UPS Code</TD>
        <TD>UPS Tracking #</TD>
        <TD>Total Cost</TD>
        <TD>Shipping/Pickup Info</TD>
        <TD>Order Num</TD>
        <TD>Comments/Store P.O.#</TD>
        <TD>Logon ID</TD>
        <TD>Ace Invoice #</TD>
        </TR>
    <CFOUTPUT QUERY="q_getAllInfo">
        
        <TR>
        <TD>#vc_customerPON#</TD>
        <TD>#vc_stockNumber#</TD>
        <TD>#ch_rsc#</TD>
        <TD>#in_ordQty#</TD>
        <TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD>
        <TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD>
        <TD>#vc_shippingMethod#</TD>
        <TD>#ch_upsCode#</TD>
        <TD> <A HREF="http://wwwapps.ups.com/etracking/tracking.cgi?UPS_HTML_License=1B77E906C047B1A2&UPS_HTML_Version=3.0&TypeOfInquiryNumber=T&IATA=us&Lang=eng&nonUPS_title=UPS+Tracking&InquiryNumber1=#ch_upsTrackingN#" TARGET="_blank">#ch_upsTrackingN#</A></TD>
        <TD>#cleanFormat(sm_totalCost)#</TD>
        <TD>#vc_shippingPickupInfo#</TD>
        <TD>#ch_orderNumber#</TD>
        <TD>#vc_commentsStorePON#</TD>
        <TD>#vc_logonID#</TD>
        <TD>#vc_aceInvoiceNumber#</TD>
        </TR>

    </CFOUTPUT>
</TABLE>