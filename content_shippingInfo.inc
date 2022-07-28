<!--- ==========================================================================

Template:           content_shippingInfo.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/11/2006  

Description:        

Notes:              
                        
=========================================================================== --->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="border:1px solid #999999" WIDTH="1">
    <TR>
    	<TD CLASS="t5_shipping_headerTop" COLSPAN="4">
            shipping info</TD>
    </TR>
    <TR>
    	<TD CLASS="t5_details_line">
            <IMG SRC="images/blank.gif" WIDTH="100" HEIGHT="1" ALT="" BORDER="0"></TD>
    	<TD CLASS="t5_details_line">
            <IMG SRC="images/blank.gif" WIDTH="200" HEIGHT="1" ALT="" BORDER="0"></TD>
    	<TD CLASS="t5_details_line">
            <IMG SRC="images/blank.gif" WIDTH="130" HEIGHT="1" ALT="" BORDER="0"></TD>
    	<TD CLASS="t5_details_line">
            <IMG SRC="images/blank.gif" WIDTH="130" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
    	<TD COLSPAN="4" CLASS="contentSmall" STYLE="padding:5"><SPAN CLASS="t5_shipping_leadIns">All items ship within two business days of receiving your order.</SPAN> Because we ship from various warehouses throughout the country, transit time takes anywhere from 1 to 7 business days, also depending on the shipping speed you select. Please <A HREF="mailto:service@buyhardwaresupplies.com" STYLE="font-size:10px;font-family:verdana">email us</A> if you don't receive your order within this timeframe. Please see our shipping rates and estimated time of arrival (ETA) after shipping below:<BR><BR>
            <TABLE cellSpacing=1 cellPadding=4 align=center bgColor=#dddddd BORDER="0" WIDTH="95%">
                <TR height=22>
                    <TD bgColor=#ffffff colSpan=2>
                        &nbsp;</TD>
                    <TD class=t5_shipping_header bgColor=#ffffff>
                        Standard</TD>
                    <TD class=t5_shipping_header_expedited bgColor=#ffffff>
                        Expedited</TD></TR>
                <TR bgColor=#f8f8f8 height=22>
                    <TD class=t5_shipping_header ROWSPAN="3" VALIGN="top">
                        48 States<BR>
                        <SPAN STYLE="font-weight:normal">(Sorry, no PO BOXs, APOs nor FPOs)</SPAN></TD>
                    <TD class=t5_shipping_content noWrap>ETA</TD>
                    <TD class=t5_shipping_content align=right>3 - 7 days</TD>
                    <TD class=t5_shipping_content_expedited align=right>1 - 3 days</TD></TR>
                <TR bgColor=#f8f8f8 height=22>
                    <TD class=t5_shipping_content noWrap>per Shipment</TD>
                    <TD class=t5_shipping_content align=right>$<CFOUTPUT>#application.shippingStandard_flat#</CFOUTPUT></TD>
                    <TD class=t5_shipping_content_expedited align=right>$<CFOUTPUT>#application.shippingExpedited_flat#</CFOUTPUT></TD></TR>
                <TR bgColor=#f8f8f8 height=22>
                    <TD class=t5_shipping_content noWrap>+ per lb.</TD>
                    <TD class=t5_shipping_content align=right>$<CFOUTPUT>#application.shippingStandard_lb#</CFOUTPUT></TD>
                    <TD class=t5_shipping_content_expedited align=right>$<CFOUTPUT>#application.shippingExpedited_lb#</CFOUTPUT></TD></TR>
                    
                    
                <TR bgColor=#f4f4f4 height=22>
                    <TD class=t5_shipping_header noWrap ROWSPAN="3" VALIGN="top">
                        Alaska & Hawaii<BR>
                        <SPAN STYLE="font-weight:normal">(Sorry, no PO BOXs, APOs nor FPOs)</SPAN></TD>
                    <TD class=t5_shipping_content noWrap>ETA</TD>
                    <TD class=t5_shipping_content align=right>n/a</TD>
                    <TD class=t5_shipping_content_expedited align=right>1 - 3 days</TD></TR>
                <TR bgColor=#f4f4f4 height=22>
                    <TD class=t5_shipping_content noWrap>per Shipment</TD>
                    <TD class=t5_shipping_content align=right>n/a</TD>
                    <TD class=t5_shipping_content_expedited align=right>$<CFOUTPUT>#application.shippingAKHI_flat#</CFOUTPUT></TD></TR>
                <TR bgColor=#f4f4f4 height=22>
                    <TD class=t5_shipping_content noWrap>+ per lb.</TD>
                    <TD class=t5_shipping_content align=right>n/a</TD>
                    <TD class=t5_shipping_content_expedited align=right>$<CFOUTPUT>#application.shippingAKHI_lb#</CFOUTPUT></TD></TR>
            </TABLE><BR></TD>
    </TR>
</TABLE>