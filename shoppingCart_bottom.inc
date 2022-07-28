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
                
                <!--- use SKU above to get OM, cost, retail to use in udf_fixPrice.inc to get minUnits to validate qty box (this is retahded!' --->
                <CFQUERY NAME="q_3details" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT dom_qty, each_cost, ace_retail
                    FROM tb_detail
                    WHERE stk_num = #rArrayCart[loopCount][xSKU]#
                </CFQUERY>
            <!--- price --->
            <CFSET this_priceMinUnits = fixPrice(q_3details.dom_qty, q_3details.each_cost, q_3details.ace_retail)>
            <CFSET this_minUnits = this_priceMinUnits.minUnits>
                
                
            <TD>
                <A HREF="hardware_supplies.cfm?t=5&itemNumber=#rArrayCart[loopCount][xSKU]#" CLASS="sc_description1">#rArrayCart[loopCount][xH1]#</A><BR>
                <SPAN CLASS="sc_description2">#rArrayCart[loopCount][xH2]#</SPAN></TD>
            <TD CLASS="sc_unitPrice">
                <!--- dollar sign on top row only --->
                <CFIF loopCount EQ 1>
                    $                                        
                </CFIF>
                    #DecimalFormat(rArrayCart[loopCount][xPrice])#</TD>
            <TD CLASS="sc_qty">
                <CFIF step EQ "cart">
                    <INPUT TYPE="hidden" NAME="LineID" VALUE="#rArrayCart[loopCount][xLineID]#">
                    
                    <INPUT TYPE="text"   NAME="qty"    VALUE="#rArrayCart[loopCount][xQuantity]#" MAXLENGTH="4" CLASS="sc_formQty" ONBLUR="forceNumericCart(this,#this_minUnits#,#rArrayCart[loopCount][xSKU]#)">
                    <INPUT TYPE="hidden" NAME="hidden_sku"  VALUE="#rArrayCart[loopCount][xSKU]#">
                    <INPUT TYPE="hidden" NAME="hidden_"  VALUE="#this_minUnits#">
                    
                    <INPUT TYPE="hidden" NAME="qtyOld" VALUE="#rArrayCart[loopCount][xQuantity]#">
                    <INPUT TYPE="hidden" NAME="price"  VALUE="#rArrayCart[loopCount][xPrice]#">
                    <INPUT TYPE="hidden" NAME="hidden_minUnits_#rArrayCart[loopCount][xSKU]#"  VALUE="#this_minUnits#">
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
        <TD CLASS="sc_subtotals">$
            #DecimalFormat(rSubTotal)#</TD>
    </TR>
    <TR>
        <TD CLASS="sc_lineLite" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <TD COLSPAN="4" CLASS="sc_subtotalHeaders" STYLE="padding-right:0;background-color:f8f8f8">
                 <!--- <A HREF="##" CLASS="co3_linkEdit">see   rates</A> <BR>--->
                
            <CF__cartShipping
                pAction     = "[apply|extract]"
                pCarrier    = "[UPS|fedEx|priorityMail]"
                pMethod     = "[standard|secondDay|nextDay]"
                pFormula    = "[]"
                rShipTotal  = "[integer]">
            <CFIF rSubTotal EQ 0>
                <CFSET rShipTotal = 0.00>
            </CFIF>
                
            <STYLE>.shippingHeader{font-family:verdana;font-size:10px;text-align:left}
                   .shippingRate  {font-family:verdana;font-size:10px;text-align:right;padding-right:10}</STYLE>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" BORDERCOLORDARK="eeeeee" BORDERCOLORLIGHT="cccccc" ALIGN="right">
                <TR>
                    <CFIF SESSION.isLoggedIn AND step IS "checkout3">
                    <CFELSE>
                        <TD ROWSPAN="3" VALIGN="middle" STYLE="padding-right:10;">
                            Shipping  <A HREF="/?t=content_shippingInfo" CLASS="co3_linkEdit">(see rates)</A></TD>
                    </CFIF>
                    <CFIF SESSION.isLoggedIn IS "true" AND step IS "checkout3">
                        <CFELSE>
                    <TD ROWSPAN="3" BGCOLOR="cccccc">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                    </CFIF>
                    <TD CLASS="shippingRate" ROWSPAN="3" STYLE="text-align:center;padding-top:5;padding-bottom:5;padding-left:10">
                        <script language="JavaScript" type="text/javascript" src="numberFormat154.js"></script>
                        <SCRIPT>
                            function formatNumber(theNumber){
                                //var obj = document.getElementById('txtExample');
                                var num = new NumberFormat(theNumber);
                                num.setInputDecimal('.');
                                //num.setNumber(theNumber); // obj.value is '-1000.247'
                                num.setPlaces('2', false);
                                num.setCurrencyValue('$');
                                num.setCurrency(true);
                                num.setCurrencyPosition(num.LEFT_OUTSIDE);
                                num.setNegativeFormat(num.LEFT_DASH);
                                num.setSeparators(false, ',', ',');
                                theNumberFormated = num.toFormatted();
                                return theNumberFormated;
                            }
                            var subTotal = #DecimalFormat(rSubTotal)#;
                            
                            function changeShippingRates(theState){
                                if(theState == 'AK' || theState == 'HI'){
                                    document.getElementById('dispayText_standard').innerHTML = "n/a";
                                    document.getElementById('radio_standard').disabled = true;           
                                    document.getElementById('radio_expedited').checked = true;  
                                    //document.getElementById('radio_expedited').disabled = true;                                          
                                    document.getElementById('dispayText_expedited').innerHTML = formatNumber(#DecimalFormat(rshipTotal_AKHI)#);
                                    //totals
                                    document.getElementById('dispayText_shipping').innerHTML = formatNumber(#DecimalFormat(rshipTotal_AKHI)#);
                                    newTotal = subTotal + #DecimalFormat(rshipTotal_AKHI)#;
                                    document.getElementById('dispayText_total').innerHTML = formatNumber(newTotal);
                                }else{
                                    document.getElementById('dispayText_standard').innerHTML = formatNumber(#DecimalFormat(rShipTotal_standard)#);
                                    document.getElementById('dispayText_expedited').innerHTML = formatNumber(#DecimalFormat(rShipTotal_expedited)#);
                                    document.getElementById('radio_standard').disabled = false;           
                                    document.getElementById('radio_expedited').disabled = false;          
                                    //totals
                                    if(document.getElementById('radio_standard').checked == true){
                                        document.getElementById('dispayText_shipping').innerHTML = formatNumber(#DecimalFormat(rShipTotal_standard)#);
                                        newTotal = subTotal + #DecimalFormat(rShipTotal_standard)#;
                                    }else{
                                        document.getElementById('dispayText_shipping').innerHTML = formatNumber(#DecimalFormat(rShipTotal_expedited)#);
                                        newTotal = subTotal + #DecimalFormat(rShipTotal_expedited)#;
                                    }
                                    document.getElementById('dispayText_total').innerHTML = formatNumber(newTotal); 
                                }
                            }
                            function updateShippingTotals(theSpeed){
                                if(theSpeed == "standard"){
                                    newTotal = subTotal + #DecimalFormat(rShipTotal_standard)#;
                                    document.getElementById('dispayText_shipping').innerHTML = formatNumber(#DecimalFormat(rShipTotal_standard)#);
                                }else{
                                    newTotal = subTotal + #DecimalFormat(rShipTotal_expedited)#;
                                    document.getElementById('dispayText_shipping').innerHTML = formatNumber(#DecimalFormat(rShipTotal_expedited)#);
                                }
                                document.getElementById('dispayText_total').innerHTML = formatNumber(newTotal);
                            }
                        </SCRIPT>
                        <CFIF NOT SESSION.isLoggedIn>
                            Select<BR>state<BR><IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="2" ALT="" BORDER="0"><BR>
                            <SELECT name="select_shippingState" size="1" CLASS="smallerFormElements" ONCHANGE="changeShippingRates(this.value)">
                                <!--- <option value="0"></option>       --->                 <option value="AL">AL</option>
                                <option value="AK">AK</option>                       <option value="AZ">AZ</option>
                                <option value="AR">AR</option>                       <option value="CA">CA</option>
                                <option value="CO">CO</option>                       <option value="CT">CT</option>
                                <option value="DC">DC</option>                       <option value="DE">DE</option>
                                <option value="FL">FL</option>                       <option value="GA">GA</option>
                                <option value="HI">HI</option>                       <option value="ID">ID</option>
                                <option value="IL">IL</option>                       <option value="IN">IN</option>
                                <option value="IA">IA</option>                       <option value="KS">KS</option>
                                <option value="KY">KY</option>                       <option value="LA">LA</option>
                                <option value="ME">ME</option>                       <option value="MD">MD</option>
                                <option value="MA">MA</option>                       <option value="MI">MI</option>
                                <option value="MN">MN</option>                       <option value="MS">MS</option>
                                <option value="MO">MO</option>                       <option value="MT">MT</option>
                                <option value="NE">NE</option>                       <option value="NV">NV</option>
                                <option value="NH">NH</option>                       <option value="NJ">NJ</option>
                                <option value="NM">NM</option>                       <option value="NY">NY</option>
                                <option value="NC">NC</option>                       <option value="ND">ND</option>
                                <option value="OH">OH</option>                       <option value="OK">OK</option>
                                <option value="OR">OR</option>                       <option value="PA">PA</option>
                                <option value="RI">RI</option>                       <option value="SC">SC</option>
                                <option value="SD">SD</option>                       <option value="TN">TN</option>
                                <option value="TX">TX</option>                       <option value="UT">UT</option>
                                <option value="VT">VT</option>                       <option value="VA">VA</option>
                                <option value="WA">WA</option>                       <option value="WV">WV</option>
                                <option value="WI">WI</option>                       <option value="WY">WY</option>
                            </SELECT></TD>
                             <TD ROWSPAN="3" BGCOLOR="cccccc"><IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                    <TD>
                            <CFIF SESSION.s_state IS "AK" OR SESSION.s_state IS "HI">
                                 <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_standard" VALUE="standard" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed" DISABLED></TD>
                                    	<TD  CLASS="shippingHeader"STYLE="padding-top:3;color:gray">Standard</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_standard" STYLE=";color:gray">n/a</DIV></TD>
                                    </TR>
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_expedited" VALUE="expedited" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed" CHECKED></TD>
                                    	<TD CLASS="shippingHeader" STYLE="padding-right:5">Expedited</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_expedited">#DollarFormat(rShipTotal_AKHI)#</TD>
                                    </TR>
                                </TABLE>  
                            <CFELSE>                        
                                 <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_standard" VALUE="standard" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed"<CFIF SESSION.shippingSpeed IS "standard"> CHECKED</CFIF>></TD>
                                    	<TD  CLASS="shippingHeader"STYLE="padding-top:3">Standard</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_standard">#DollarFormat(rShipTotal_standard)#</DIV></TD>
                                    </TR>
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_expedited" VALUE="expedited" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed"<CFIF SESSION.shippingSpeed IS "expedited"> CHECKED</CFIF>></TD>
                                    	<TD CLASS="shippingHeader" STYLE="padding-right:5">Expedited</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_expedited">#DollarFormat(rShipTotal_expedited)#</TD>
                                    </TR>
                                </TABLE> </TD>
                    <TD ROWSPAN="3" BGCOLOR="cccccc"><IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                    <TD> 
                            </CFIF>
                        <CFELSEIF SESSION.isLoggedIn IS "true" AND step IS "cart">    
                            Ship to:<BR><IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"><BR><B STYLE="font-size:11px"><CFOUTPUT>#SESSION.s_state#</CFOUTPUT></B><BR>
                            <A HREF="https://www.buyhardwaresupplies.com/template_yourAccount.cfm?page=yourAccountHome&change=addressPayment&referer=change" CLASS="co3_linkEdit">(change)</A></TD>
                    <TD ROWSPAN="3" BGCOLOR="cccccc"><IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                    <TD>
                            <CFIF SESSION.s_state IS "AK" OR SESSION.s_state IS "HI">
                                 <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_standard" VALUE="standard" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed" DISABLED></TD>
                                    	<TD  CLASS="shippingHeader"STYLE="padding-top:3;color:gray">Standard</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_standard" STYLE=";color:gray">n/a</DIV></TD>
                                    </TR>
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_expedited" VALUE="expedited" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed" CHECKED></TD>
                                    	<TD CLASS="shippingHeader" STYLE="padding-right:5">Expedited</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_expedited">#DollarFormat(rShipTotal_AKHI)#</TD>
                                    </TR>
                                </TABLE>  
                            <CFELSE>                        
                                 <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_standard" VALUE="standard" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed"<CFIF SESSION.shippingSpeed IS "standard"> CHECKED</CFIF>></TD>
                                    	<TD  CLASS="shippingHeader"STYLE="padding-top:3">Standard</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_standard">#DollarFormat(rShipTotal_standard)#</DIV></TD>
                                    </TR>
                                    <TR>
                                        <TD STYLE="padding-left:3"><INPUT ID="radio_expedited" VALUE="expedited" ONCLICK="updateShippingTotals(this.value)" TYPE="radio" NAME="radio_shippingSpeed"<CFIF SESSION.shippingSpeed IS "expedited"> CHECKED</CFIF>></TD>
                                    	<TD CLASS="shippingHeader" STYLE="padding-right:5">Expedited</TD>
                                    	<TD CLASS="shippingRate"><DIV ID="dispayText_expedited">#DollarFormat(rShipTotal_expedited)#</TD>
                                    </TR>
                                </TABLE>  
                            </CFIF>
                        <CFELSE><!--- logged in AND step is checkout3 --->    
                            </TD>
                    <TD>
                            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                                <CFIF Left(SESSION.shippingSpeed,1) IS "s">
                                    <TR>
                                        <TD  CLASS="sc_subtotalHeaders" STYLE="background-color:f8f8f8">Standard Shipping</TD>
                                    </TR>
                                <CFELSE>                                    
                                    <TR>
                                        <TD CLASS="sc_subtotalHeaders" STYLE="background-color:f8f8f8">Expedited Shipping</TD>
                                    </TR>
                                </CFIF>
                            </TABLE>
                        </CFIF>            
                    </TD>

            </TABLE></TD>
        <TD CLASS="sc_subtotals">
            <DIV ID="dispayText_shipping">#DollarFormat(rShipTotal)#</DIV></TD>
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
        <TD CLASS="sc_total" STYLE="font-weight:bold">
            <DIV ID="dispayText_total">#DollarFormat(rSubTotal+rShipTotal+rTax)#</DIV></TD>
    </TR>
    <TR>
        <TD CLASS="sc_lineDark" COLSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
</CFOUTPUT>
</TABLE>