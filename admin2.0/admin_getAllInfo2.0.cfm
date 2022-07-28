<!--- ==========================================================================

Template:           admin_getAllInfo.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/7/2005  

Description:        

Notes:              tags UPS, tracking, order info, 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFINCLUDE TEMPLATE="/udf_cleanFormat.cfm">
<!---if coming from statements--->
<CFIF IsDefined("URL.customerPON")>
    <CFSET FORM.text_customerPON = URL.customerPON>
    <CFSET FORM.text_aceInvoiceNumber = "">
</CFIF>
<CFIF IsDefined("URL.aceInvoiceNumber")>
    <CFSET FORM.text_aceInvoiceNumber = URL.aceInvoiceNumber>
    <CFSET FORM.text_customerPON = "">
</CFIF>

<HEAD>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
</HEAD>
<BODY>

<FORM METHOD="post">
    customer po#<BR>
    <INPUT TYPE="Text" NAME="text_customerPON" VALUE=""><BR>
    ace invoice number OR ch_orderNumber<BR>
    <INPUT TYPE="Text" NAME="text_aceInvoiceNumber" VALUE=""><BR>
    
    <INPUT TYPE="Submit">


</FORM>

<CFIF IsDefined("FORM.text_customerPON") OR IsDefined("FORM.text_aceInvoiceNumber") >
    <CFQUERY NAME="q_getAllInfo" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_specialOrderListings
        <CFIF FORM.text_customerPON NEQ "">
            -- WHERE vc_customerPON LIKE '%#FORM.text_customerPON#%'
            WHERE vc_customerPON = '#FORM.text_customerPON#'
        <CFELSEIF FORM.text_aceInvoiceNumber NEQ "">
            WHERE vc_aceInvoiceNumber_generated LIKE '%#FORM.text_aceInvoiceNumber#%'
            OR ch_orderNumber LIKE '%#FORM.text_aceInvoiceNumber#%'
        <CFELSE>
            error
        </CFIF>
    </CFQUERY>
    <CFOUTPUT QUERY="q_getAllInfo">

        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
            <TR><TD>ORDER##:</TD><TD>#ch_orderNumber#
            <TR><TD>PO##:</TD><TD>#vc_customerPON#</TD></TR>
            <TR><TD>SKU</TD><TD>#vc_stockNumber#</TD></TR>
            <TR><TD>RSC</TD><TD>#ch_rsc#</TD></TR>
            <TR><TD>QTY</TD><TD>#in_ordQty#</TD></TR>
            <TR><TD>Create Date</TD><TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD></TR>
            <TR><TD>Extract Date</TD><TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD></TR>
            <TR><TD>Shipping Method&nbsp;&nbsp;</TD><TD>#vc_shippingMethod#</TD></TR>
            <TR><TD>UPS Tracking ##</TD><TD><A HREF="http://wwwapps.ups.com/etracking/tracking.cgi?UPS_HTML_License=1B77E906C047B1A2&UPS_HTML_Version=3.0&TypeOfInquiryNumber=T&IATA=us&Lang=eng&nonUPS_title=UPS+Tracking&InquiryNumber1=#ch_upsTrackingN#">#ch_upsTrackingN#</A></TD></TR>
            <TR><TD>Ship to</TD><TD>#vc_shippingPickupInfo#</TD></TR>
      <!---       <TR><TD>Order Number</TD><TD>#ch_orderNumber#</TD></TR>
                  <TR><TD>Comments/Store P.O.##</TD><TD><A HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#vc_commentsStorePON#&dontLoad" TARGET="frame_admin">#vc_commentsStorePON#</A></TD></TR>
                  <TR><TD>Logon ID</TD><TD>#vc_logonID#</TD></TR>
                  <TR><TD>Ace Invoice ##</TD><TD>#vc_aceInvoiceNumber_generated#</TD> ---></TR>
        </TABLE>
Thanks!<BR>
--Tony<BR>
<BR>
store 9053F<BR>
480-818-6691<HR><BR>#vc_commentsStorePON#

    </CFOUTPUT>
    <CFIF q_getAllInfo.RecordCount IS 0 AND FORM.text_aceInvoiceNumber NEQ "">
                <CFSET choppedNumber = "aChoppedNumber">
        <CFOUTPUT>
            <CFIF Left(FORM.text_aceInvoiceNumber,4) IS "0905">
                <CFSET choppedNumber = Left(FORM.text_aceInvoiceNumber,8)>8<BR>
            </CFIF>
            <CFIF Left(FORM.text_aceInvoiceNumber,4) IS "9053">
                <CFSET choppedNumber = Left(FORM.text_aceInvoiceNumber,7)>7<BR>
            </CFIF>
        not found, try <A HREF="admin_getAllInfo.cfm?aceInvoiceNumber=#choppedNumber#">#choppedNumber#</A>
        </CFOUTPUT>
    </CFIF>
</CFIF>
</BODY>
