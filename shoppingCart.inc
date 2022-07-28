<!--- ==========================================================================

Template:           shoppingCart.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               2/13/2004

Description:        includes shoppingCart_top.inc, shoppingCart_bottom.inc and
                    buttons

Notes:              taken from shoppingCart.cfm 

                    this is the complete shopping cart that works for all 
                    possible states of the user.  
                    
                    for checkout purposes, use the includes 
                    shoppingCart_top.inc and shoppingCart_bottom.inc only
                    
                    hidden_action comes from drillDown5 and  formValidation.js

=========================================================================== ---> 
<CFPARAM NAME="hidden_action" DEFAULT="none">

<CFSWITCH EXPRESSION="#hidden_action#">
    <CFCASE VALUE="addItem">
            <!---catch trying to add from cached page--->
            <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
                SELECT *
                FROM tb_detail
                WHERE stk_num = <CFQUERYPARAM VALUE="#Trim(Left(FORM.itemNumber,7))#" CFSQLTYPE="CF_SQL_INT" MAXLENGTH="7">
            </CFQUERY>
            <CFIF q_detail.RecordCount IS 0>
               <CFLOCATION URL="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#FORM.itemNumber#" ADDTOKEN="No"> 
            </CFIF>
            <CF__CARTADDITEM
                PITEMID        = "#itemID#"
                PITEMSKU      = "#itemNumber#"
                PQUANTITY       = "#qty#"
                PITEMPRICE     = "#price#"
                PHEADER1       = "#className#"
                PHEADER2       = "#itemDesc#"
                RSUCCESS        = "[true|false]"
                RWARNING        = "[string]">
    </CFCASE>
    <CFCASE VALUE="update,checkout" DELIMITERS=",">
            <!--- UPDATE CART  (whether updating or checking out ---------------------- --->
            <!--- LineID and qty are coming in as lists, because of hte same variable 
            names from hidden fields because of loop.  (CF outputs the values comma 
            delimited if the same variable name was used more than once)--->
            <CFIF ISDEFINED('LINEID')>
                <CF__CARTQUANTITYCHANGE
                    PLINEID      = "#LineID#"
                    PquantityOld = "#qtyOld#"
                    PquantityNew = "#qty#"
                    pPrice       = "#price#"
                    RSUCCESS     = "[true|false]">
            </CFIF>
            <!--- update shippingState and shippingSpeed selected by user in cart  --->
            <CFIF NOT SESSION.isLoggedIn>
                <CFSET SESSION.s_state = "#Left(FORM.select_shippingState,2)#">
            </CFIF>
            <CFIF Left(FORM.radio_shippingSpeed,1) IS "s">
                <CFSET SESSION.shippingSpeed    = "standard">
            <CFELSE>
                <CFSET SESSION.shippingSpeed    = "expedited">
            </CFIF>
            
            <CFIF hidden_action IS "checkout">
                <CFLOCATION url="template_checkout.cfm?step=checkOut3" ADDTOKEN="No">
            </CFIF>
    </CFCASE>
    <CFCASE VALUE="emptyCart">
            <CF__CARTDELETE  RSUCCESS   = "[true|false]">
            <CFLOCATION url="template_checkout.cfm?step=cart" ADDTOKEN="No">
    </CFCASE>
    <CFCASE VALUE="continueShopping">
            <CFLOCATION url = "hardware_supplies.cfm" ADDTOKEN="No">
    </CFCASE>
    <CFDEFAULTCASE><!---
            see cfswitch hidden_action: <CFOUTPUT>#hidden_action#</CFOUTPUT>--->
    </CFDEFAULTCASE>
</CFSWITCH>


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center">
    <TR>
    	<TD VALIGN="top">
<SCRIPT>
    function populateState(theState){
        for(i=0;i<document.form_cart.select_shippingState.options.length;i++){
           if(document.form_cart.select_shippingState.options[i].value == theState){
               document.form_cart.select_shippingState.options[i].selected = true;
           }
        } 
    }    
</SCRIPT>
<!--- START FORM----(shopping cart)---------------------------------------  --->
<FORM NAME="form_cart" ACTION="template_checkout.cfm?step=cart&setPlanet" METHOD="post">

    <CFINCLUDE TEMPLATE="shoppingCart_top.inc">

    <CF__CARTISCUSTOMER
        RISCUSTOMER = "[true|false]"
        RID = "[integer]">

    <CFIF RISCUSTOMER IS "true">    
        <CFINCLUDE TEMPLATE="shoppingCart_bottom.inc">  
        <CFIF RSUBTOTAL GT 0>
            <TR>
                <TD>        
                    <!---if shopping cart isn't empty, show buttons--->
                    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="10" ALT="" BORDER="0">
                    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="650" ALIGN="center">
                        <TR>
                            <TD VALIGN="top" WIDTH="33%">
                                <!---replace this with "last item looked at" from cookie, else "back"--->
                                <INPUT TYPE="button" NAME="button_continueShopping" VALUE="<<--- Continue Shopping"     
                                    ONCLICK="submitFormCart('continueShopping')"    STYLE="width:175"
                                    CLASS="buttons"></TD>
                                    
                            <TD ALIGN="center" WIDTH="33%">
                                <SPAN ID="span_submit_update1" STYLE="visibility:hidden"><IMG SRC="images/blank.gif" WIDTH="5" HEIGHT="5" ALT="" BORDER="0"></SPAN>
                                <INPUT TYPE="button" NAME="button_update"           VALUE="Update"                      
                                    ONCLICK="submitFormCart('update')"              STYLE="font-family: Verdana; font-size:10px;width:74"
                                    CLASS="buttons">
                                <SPAN ID="span_submit_update2" STYLE="visibility:hidden"><IMG SRC="images/blank.gif" WIDTH="5" HEIGHT="5" ALT="" BORDER="0"></SPAN><BR>
                                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="6" ALT="" BORDER="0"><BR>
                                <IMG SRC="images/blank.gif" WIDTH="5" HEIGHT="5" ALT="" BORDER="0"> 
                    			<INPUT TYPE="button" NAME="button_emptyCart"        VALUE="Empty Cart"                  
                                    ONCLICK="submitFormCart('emptyCart')"           STYLE="font-family: Verdana; font-size:10px;width:74"
                                    CLASS="buttons">
                                <IMG SRC="images/blank.gif" WIDTH="5" HEIGHT="5" ALT="" BORDER="0"> </TD>
                                
                            <TD ALIGN="right" VALIGN="top" WIDTH="33%">
                                <INPUT TYPE="button" NAME="button_checkout"         VALUE="&nbsp;&nbsp;Checkout --->>"  
                                    ONCLICK="submitFormCart('checkout')"            STYLE="width:160"
                                    CLASS="buttons" ID="id_button_checkout"><BR>
                                <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
                                <INPUT TYPE="Hidden" NAME="hidden_action"           VALUE="">
                            </TD>
                        </TR>
                    </TABLE></TD>	
            </TR>
        </CFIF>
    <CFELSE>
        <!--- if user is NOT CUSTOMER, show an EMPTY CART and say so ------ --->
        <TR>
            <TD CLASS="sc_lineDark" COLSPAN="5">
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
        </TR>
        <TR>
            <TD COLSPAN="5" CLASS="sc_emptyCart">
                (Your shopping cart is empty.)</TD>
        </TR>
        <TR>
            <TD CLASS="sc_lineDark" COLSPAN="5">
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
        </TR>
        <TR>
            <TD COLSPAN="4" CLASS="sc_subtotalHeaders">
                Subtotal</B></TD>
            <TD CLASS="sc_subtotals">
                $0.00</TD>
        </TR>
        <TR>
            <TD CLASS="sc_lineDark" COLSPAN="5">
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
            </TR>
    </CFIF>
</TABLE>
    
    
</FORM>
<CFIF NOT SESSION.isLoggedIn>
    <SCRIPT>
           populateState("<CFOUTPUT>#SESSION.s_state#</CFOUTPUT>");
           changeShippingRates("<CFOUTPUT>#SESSION.s_state#</CFOUTPUT>");
    </SCRIPT>
</CFIF>
<BR><BR><BR>
