<!--- ==========================================================================

Template:           shoppingCart_bottom.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               2/23/2004

Description:        the top part only of the shopping cart (headers)

Notes:              shoppingCart_top.inc and shoppingCart_bottoms.inc are 
                    includes in shoppingCart.inc 

============================================================================--->
<CF__CARTVIEW
    RSUCCESS="[true|false]"
    RSUBTOTAL="[integer]"
    RROWCOUNT="[integer]"
    RARRAYCART="[array]">

<!---if user is customer but cart is empty, show an empty line in cart (for shoppingCart.inc)--->
<CFIF RSUBTOTAL IS 0>
    <TR>
        <TD COLSPAN="5" CLASS="sc_emptyCart">
            (Your shopping cart is empty.)</TD>
    </TR>
</CFIF>
<CFOUTPUT>
    <!---items------------------------------------------------------------->
    <CFLOOP INDEX="loopCount" FROM="1" TO="#rRowCount#">
        <TR>
            <TD CLASS="sc_line<CFIF loopCount EQ 1>Medium<CFELSE>Lite</CFIF>" COLSPAN="5">
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
        </TR>
        <TR>
            <TD CLASS="sc_itemNumber">
                #rArrayCart[loopCount][xSKU]#</TD>
            <TD>
                <A HREF="hardware_supplies.cfm?t=5&itemNumber=#rArrayCart[loopCount][xSKU]#" CLASS="sc_description1">#rArrayCart[loopCount][xH1]#</A><BR>
                <SPAN CLASS="sc_description2">#rArrayCart[loopCount][xH2]#</SPAN></TD>
            <TD CLASS="sc_unitPrice">
                <!--- dollar sign on top row only --->
                <CFIF loopCount EQ 1>
                    $                                        
                </CFIF>
   <!---             <CFIF #rArrayCart[loopCount][xQuantity]# GT 4>
                    #DecimalFormat(95/100*(rArrayCart[loopCount][xPrice]))#
                <CFELSE>--->
                    #DecimalFormat(rArrayCart[loopCount][xPrice])#
         <!---       </CFIF>---></TD>
            <TD CLASS="sc_qty">
                <CFIF step EQ "cart">
                    <INPUT TYPE="hidden" NAME="LineID" VALUE="#rArrayCart[loopCount][xLineID]#">
                    <INPUT TYPE="text"   NAME="qty"    VALUE="#rArrayCart[loopCount][xQuantity]#" MAXLENGTH="3" CLASS="sc_formQty" onkeyup="compareValues(this)">
                    <INPUT TYPE="hidden" NAME="qtyOld" VALUE="#rArrayCart[loopCount][xQuantity]#">
                    <INPUT TYPE="hidden" NAME="price"  VALUE="#rArrayCart[loopCount][xPrice]#">
                <CFELSE>
                    #rArrayCart[loopCount][xQuantity]#
                </CFIF></TD>
            <TD CLASS="sc_lineTotal">
                <!--- dollar sign on top row only --->
                <CFIF loopCount EQ 1>
                    $                                        
                </CFIF>
                #DecimalFormat(rArrayCart[loopCount][xLineTotal])#</TD>
        </TR>
    </CFLOOP>
    <!--- subtotals---------------------------------------------------- --->
    <TR>
        <TD CLASS="sc_lineMedium" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <TD COLSPAN="4" CLASS="sc_subtotalHeaders">
            Subtotal</B></TD>
        <TD CLASS="sc_subtotals">
            #DollarFormat(rSubTotal)#</TD>
    </TR>
    <TR>
        <TD CLASS="sc_lineLite" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <TD COLSPAN="4" CLASS="sc_subtotalHeaders">
                 <!--- <A HREF="##" CLASS="co3_linkEdit">see   rates</A> <BR>--->
                
            <CFIF rSubTotal GT 0>
                <CF__cartShipping
                    pAction     = "[apply|extract]"
                    pCarrier    = "[UPS|fedEx|priorityMail]"
                    pMethod     = "[standard|secondDay|nextDay]"
                    pFormula    = "[]"
                    rShipTotal  = "[integer]">
            <CFELSE>
                <CFSET rShipTotal = 0.00>
            </CFIF>
                
            <STYLE>.shippingHeader{font-family:verdana;font-size:10px;text-align:left}
                   .shippingRate  {font-family:verdana;font-size:10px;text-align:right}</STYLE><!--- 
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="q">
                <TR>
                	<TD CLASS="shippingHeader"><INPUT TYPE="radio"<CFIF SESSION.shippingSpeed IS "standard"> CHECKED</CFIF>>Standard Shipping</TD>
                	<TD CLASS="shippingRate">#DollarFormat(rShipTotal)#</TD>
                </TR>
                <TR>
                	<TD CLASS="shippingHeader"><INPUT TYPE="radio"<CFIF SESSION.shippingSpeed IS "expedited"> CHECKED</CFIF>>Expedited Shipping</TD>
                	<TD CLASS="shippingRate">$22.56</TD>
                </TR>
            </TABLE> --->
                
                
                
                
                
                
                
                
                </TD>
        <TD CLASS="sc_subtotals">
            #DecimalFormat(rShipTotal)#</TD>
    </TR>
    <TR>
        <TD CLASS="sc_lineLite" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    <!--- tax---------------------------------------------------------- ---><!---
    <CF__cartTax rTax="[0.00]">--->
    <CFSET rTax = 0>
    <TR>
        <TD COLSPAN="4" CLASS="sc_subtotalHeaders">
            Tax</TD>
        <TD CLASS="sc_subtotals">
            #DecimalFormat(rTax)#</TD>
    </TR>
    <TR>
        <TD CLASS="sc_lineLite" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <TD COLSPAN="2" CLASS="sc_subtotalHeaders" STYLE="text-align:left;padding-left:20">
            <CFIF step IS "checkOut3"><A HREF="template_checkout.cfm?step=cart" CLASS="co3_linkEdit">change/edit</A></CFIF></TD>
        <TD COLSPAN="2" CLASS="sc_subtotalHeaders">
            <B>TOTAL</B></TD>
        <TD CLASS="sc_total">
            <b>#DollarFormat(rSubTotal+rShipTotal+rTax)#</b></TD>
    </TR>
    <TR>
        <TD CLASS="sc_lineDark" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
</CFOUTPUT>
</TABLE>