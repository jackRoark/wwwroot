<!--- ==========================================================================

Template:           thankYou_content.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyhardwaresupplies.com
Date:               5/3/2004

Description:        the content of the thankyou page and well as the order email
                    self

Notes:              copied over from NP 
                    when in email, this_protocol = http
                    when on site, this_protocol = https
                        
=========================================================================== --->
<CFOUTPUT>
<DIV ALIGN="center">
<TABLE BORDER="0" CELLSPACING="1" CELLPADDING="10" BGCOLOR="gray" WIDTH="600">
    <TR>
        <TD COLSPAN="5" BGCOLOR="White">
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="100%" BGCOLOR="White">
                <TR>
                    <TD BGCOLOR="White">
                         <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/logo_buyHardwareSuppliesCom_amz.gif" WIDTH="152" HEIGHT="60" ALT="Buy Hardware Supplies at BuyHardwareSupplies.com" BORDER="0"><BR><BR>
                         http://BuyHardwareSupplies.com<BR>
                         service@BuyHardwareSupplies.com</TD>
                    <TD ALIGN="right" STYLE="font-size:13px;font-weight:bold"  BGCOLOR="White">
                        Invoice ##: #this_invoiceNumber#<BR>
                        #DateFormat(this_dateOrder, "mmmm d, yyyy")#<BR>
                        #TimeFormat(this_dateOrder)# EST<BR></SPAN></TD>    
                </TR>
            </TABLE></TD>
    </TR>    
    <TR>
        <TD COLSPAN="5" BGCOLOR="White">
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" BGCOLOR="White">
                <TR>
                    <TD VALIGN="top" BGCOLOR="White">
                        ship to:<BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blankGray.gif" WIDTH="325" HEIGHT="1" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <B STYLE="font-size:11px;font-weight:bold">#UCase(this_s_nameFirst)#&nbsp;#UCase(this_s_nameLast)#<BR>
                        <CFIF #this_s_company# NEQ "">
                        #UCase(this_s_company)#<BR>
                        </CFIF>
                        #UCase(this_s_address1)#<BR>
                        <CFIF #this_s_address2# NEQ "">
                        #UCase(this_s_address2)#<BR>
                        </CFIF>
                        #UCase(this_s_city)#, #this_s_state#&nbsp;&nbsp;&nbsp;#this_s_zipCode#</B></TD>
                    <TD>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="30" HEIGHT="1" ALT="" BORDER="0"></TD>
                    <TD VALIGN="top">
                        bill to:<BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blankGray.gif" WIDTH="240" HEIGHT="1" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        #UCase(this_b_nameFirst)#&nbsp;#UCase(this_b_nameLast)#<BR>
                        <CFIF #this_b_company# NEQ "">
                        #UCase(this_b_company)#<BR>
                        </CFIF>
                        #UCase(this_b_address1)#<BR>
                        <CFIF #this_b_address2# NEQ "">
                        #UCase(this_b_address2)#<BR>
                        </CFIF>
                        #UCase(this_b_city)#, #this_b_state#&nbsp;&nbsp;&nbsp;#this_b_zipcode#<BR><BR>
                        contact info:<BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blankGray.gif" WIDTH="240" HEIGHT="1" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        #makeTitleCase(this_firstName)# #makeTitleCase(this_lastName)#<br>
                        #LCase(this_email)#<BR>
                        #this_phone#<BR><!--- 
                        <CFIF this_fax NEQ "">
                        #this_fax# (fax)<BR>
                        </CFIF> ---></TD>
                </TR>
            </TABLE></TD>
    </TR>      
    <TR>
        <TD COLSPAN="5" BGCOLOR="White">
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" BGCOLOR="White">
                <TR>
                    <TD>
                        special instructions/comments:<BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blankGray.gif" WIDTH="325" HEIGHT="1" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <CFIF Trim(this_specialInstructions) NEQ "">
                            #this_specialInstructions#
                        <CFELSE>
                            <SPAN CLASS="none">(none)</SPAN>
                        </CFIF></TD>
                    <TD>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="30" HEIGHT="1" ALT="" BORDER="0"></TD>
                    <TD VALIGN="top">
                        payment info:<BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blankGray.gif" WIDTH="240" HEIGHT="1" ALT="" BORDER="0"><BR>
                        <IMG SRC="<CFOUTPUT>#this_protocol#</CFOUTPUT>://www.buyhardwaresupplies.com/images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                        <CFIF this_poNumber NEQ "">
                            #this_poNumber#
                        <CFELSE>
                            Credit card ending in #right(this_ccnumberVisible, 4)#
                        </CFIF></TD>
                </TR>
            </TABLE></TD>
    </TR>    
    <TR>
        <TD CLASS="headers_email" ALIGN="center" WIDTH="50">
            qty</TD>
        <TD CLASS="headers_email" ALIGN="center" WIDTH="50">
            SKU</TD>
        <TD CLASS="headers_email" ALIGN="left" WIDTH="400">
            description</TD>
        <TD CLASS="headers_email" ALIGN="right" WIDTH="50">
            unit price</TD>
        <TD CLASS="headers_email" ALIGN="right" WIDTH="50">
            subtotal</TD>
    </TR>
    <CFLOOP QUERY="q_lineItems">            
    <TR>
        <TD ALIGN="CENTER" BGCOLOR="White">
            #in_quantity#</TD>
            
        <TD ALIGN="CENTER" BGCOLOR="White">
            #vc_sku#</TD>
            
        <TD BGCOLOR="White">
            <B>#vc_header1#</B><BR>
            #vc_header2#</TD>
            
        <TD ALIGN="right" NOWRAP BGCOLOR="White">
            <CFIF currentRow EQ 1>
                $                                       
            </CFIF>
            #cleanFormat(sm_price)#</TD>
        <TD ALIGN="RIGHT" NOWRAP BGCOLOR="White">
            <CFSET lineTotal = (in_quantity * sm_price)>
            <CFIF currentRow EQ 1>
                $                                       
            </CFIF>
            #cleanFormat(lineTotal)#</TD>
    </TR>
    </CFLOOP>
    
    <TR>
        <TD COLSPAN="4" ALIGN="RIGHT" BGCOLOR="White">
            SubTotal</TD>
            
        <TD ALIGN="RIGHT" BGCOLOR="White">
            #cleanFormat(this_subTotal)#</TD>
    </TR>
    <TR>
        <TD COLSPAN="4" ALIGN="right" BGCOLOR="White">
            Shipping</TD>
            
        <TD ALIGN="RIGHT" BGCOLOR="White">
            #cleanFormat(this_shipping)#</TD>
    </TR>
    
    <TR>
        <TD COLSPAN="4" ALIGN="right" BGCOLOR="White">
            Tax</TD>
            
        <TD ALIGN="RIGHT" BGCOLOR="White">
            #cleanFormat(this_tax)#</TD>
    </TR>
    
    <TR CLASS="headers_email">
        <TD COLSPAN="4" ALIGN="right" BGCOLOR="White">
            <B>TOTAL</B></TD>
        <TD ALIGN="RIGHT" BGCOLOR="White">
            <B>#cleanFormat(this_total)#</B></TD>
    </TR>
    
</TABLE>
</DIV><!--- 
<CFIF SESSION.marketing IS "9"><!---  AND include IS "thankYou.inc" --->
    <script type="text/javascript">
    <!--
        /* NexTag ROI Optimizer Data */
        var id = '3527696';
        var rev = '#Trim(cleanFormat(this_subTotal))#';
        var order = '#this_invoiceNumber#';
    //-->
    </script>
    <script type="text/javascript" src="https://imgsrv.nextag.com/imagefiles/includes/roitrack.js"></script>
</CFIF> --->



</CFOUTPUT>