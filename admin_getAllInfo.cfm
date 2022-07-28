<!--- ==========================================================================

Template:           admin_getAllInfo.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/7/2005  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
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

<CFIF IsDefined("FORM.text_customerPON") OR IsDefined("FORM.text_aceInvoiceNumber") >
    <CFQUERY NAME="q_getAllInfo" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_specialOrderListings
        <CFIF FORM.text_customerPON NEQ "">
            WHERE RIGHT(vc_customerPON,9)      = '#RIGHT(FORM.text_customerPON,9)#'
               OR RIGHT(vc_commentsStorePON,9) = '#RIGHT(FORM.text_customerPON,9)#'
        <CFELSEIF FORM.text_aceInvoiceNumber NEQ "">
            WHERE vc_aceInvoiceNumber_generated LIKE '%#FORM.text_aceInvoiceNumber#%'
        <CFELSE>
            error
        </CFIF>
    </CFQUERY>
    <CFOUTPUT QUERY="q_getAllInfo">
            <CFIF RecordCount EQ 0 OR RecordCount GT 1>
                <H3>RecordCount NEQ 1!</H3>
            </CFIF>    
<!--- 
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
            <TR><TD>Customer P.O.##</TD><TD><A HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#vc_customerPON#&dontLoad" TARGET="frame_admin">#vc_customerPON#</A><!---  5000 only ---></TD></TR>
            <TR><TD>Stock Number</TD><TD><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_stockNumber#">#vc_stockNumber#</A></TD></TR>
            <TR><TD>RSC</TD><TD>#ch_rsc#</TD></TR>
            <TR><TD>Ord Qty</TD><TD>#in_ordQty#</TD></TR>
            <TR><TD>Create Date</TD><TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD></TR>
            <TR><TD>Extract Date</TD><TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD></TR>
            <TR><TD>Shipping Method</TD><TD>#vc_shippingMethod#</TD></TR>
            <TR><TD>UPS Code</TD><TD>#ch_upsCode#</TD></TR>
            <TR><TD>UPS Tracking ##</TD><TD><A HREF="http://wwwapps.ups.com/etracking/tracking.cgi?UPS_HTML_License=1B77E906C047B1A2&UPS_HTML_Version=3.0&TypeOfInquiryNumber=T&IATA=us&Lang=eng&nonUPS_title=UPS+Tracking&InquiryNumber1=#ch_upsTrackingN#">#ch_upsTrackingN#</A></TD></TR>
            <TR><TD>Total Cost</TD><TD>#cleanFormat(sm_totalCost)#</TD></TR>
            <TR><TD>Shipping/Pickup Info</TD><TD>#vc_shippingPickupInfo#</TD></TR>
            <TR><TD>Order Num</TD><TD>#ch_orderNumber#</TD></TR>
            <TR><TD>Comments/Store P.O.##</TD><TD><A HREF="http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=#vc_commentsStorePON#&dontLoad" TARGET="frame_admin">#vc_commentsStorePON#</A></TD></TR>
            <TR><TD>Logon ID</TD><TD>#vc_logonID#</TD></TR>
            <TR><TD>Ace Invoice ##</TD><TD>#vc_aceInvoiceNumber_generated#</TD></TR>
        </TABLE><HR> --->

        <!--- for copy-paste: ---><BR>
        Thanks, <BR>
        --Tony<BR>
        ______________________________________<BR>
        Tony Bilbao<BR>
        Store 9053F<BR>
        orders@ace9053F.com<BR>
        <BR>
        *********************************************<BR>
        Order ##: #ch_orderNumber#<BR>
        PO##: #vc_customerPON#<BR>
        Invoice ##: #vc_aceInvoiceNumber_acenet#<BR>
        SKU: #vc_stockNumber#<BR>
        QTY: #in_ordQty#<BR>
        UPS to Customer from RSC: #ch_rsc#<BR>
        Ship to: #vc_shippingPickupInfo#<BR>
        Create Date: #DateFormat(dt_createDate,"mm/dd/yy")#<BR>
        Extract Date: #DateFormat(dt_ExtractDate,"mm/dd/yy")#<BR>
        Tracking ##: #ch_upsTrackingN#<BR>
        *********************************************<BR>
    </CFOUTPUT>
    <CFIF q_getAllInfo.RecordCount IS 0 AND FORM.text_aceInvoiceNumber NEQ "">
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

<FORM ACTION="admin_getAllInfo.cfm" METHOD="post">
    customer po#<BR>
    <INPUT TYPE="Text" NAME="text_customerPON" VALUE=""><BR>
    ace invoice number<BR>
    <INPUT TYPE="Text" NAME="text_aceInvoiceNumber" VALUE=""><BR>
    
    <INPUT TYPE="Submit">


</FORM>
</BODY>
