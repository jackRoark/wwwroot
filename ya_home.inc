<!--- ==========================================================================

Template:           ya_home.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               8/30/2004

Description:        Your Account home 

Notes:              
                        
=========================================================================== --->
<CFIF IsDefined("FORM.button_billing")>
    <CFQUERY NAME="q_updateIDs" DATASOURCE="#dsnCart#">
            UPDATE tb_customers
            SET in_address_bill_id  = #FORM.button_billing#,
                in_address_ship_id  = #FORM.button_shipping#,
                in_payment_id       = #FORM.button_payment#
            WHERE pk_customer_id = #SESSION.custID#
    </CFQUERY><!---
    will need this new paymentID if checkout4 is used to update a payment--->
    <CF__cartCustomerInfo
        Type        = "billing"
        Method      = "extract">
        <CFSCRIPT>
    		SESSION.b_nameFirst     = nameFirst;
    		SESSION.b_namelast      = nameLast;
    		SESSION.b_company       = country;
    		SESSION.b_address1      = address1;
    		SESSION.b_address2      = address2;
    		SESSION.b_city          = city;
    		SESSION.b_state         = state;
    		SESSION.b_zipcode       = zipCode;
        </CFSCRIPT>
    <CF__cartCustomerInfo
        Type        = "shipping"
        Method      = "extract">
        <CFSCRIPT>
    		SESSION.s_nameFirst     = nameFirst;
    		SESSION.s_namelast      = nameLast;
    		SESSION.s_company       = country;
    		SESSION.s_address1      = address1;
    		SESSION.s_address2      = address2;
    		SESSION.s_city          = city;
    		SESSION.s_state         = state;
    		SESSION.s_zipcode       = zipCode;
        </CFSCRIPT>
    <CF__cartPaymentInfo
        Method          = 'extract'    
        CardNumber      = "[string]"
        ExpirationMonth = "[integer]"
        ExpirationYear  = "[integer]">
        <CFSCRIPT>
    		SESSION.ccnumber        = CardNumber;
    		SESSION.ccmonth         = ExpirationMonth;
    		SESSION.ccyear          = ExpirationYear;
        </CFSCRIPT>
    <!---go back from whence they came--->
    <CFLOCATION URL="#SESSION.planet#?step=checkOut3" ADDTOKEN="No">
</CFIF>


<CFQUERY NAME="q_selections" DATASOURCE="#dsnCart#">
    SELECT in_address_bill_id, in_address_ship_id, in_payment_id
    FROM tb_customers
    WHERE pk_customer_id = #SESSION.custID#
</CFQUERY>

<SPAN CLASS="content">
<CFOUTPUT>#content#</CFOUTPUT>
</SPAN>
<BR><BR><BR><BR>

<CFIF addressPayment>
    <FORM NAME="form_addressPayment" ACTION="" METHOD="post" ONSUBMIT="return validate_form_addressPayment(this)">
    <DIV ALIGN="center">
</CFIF>

<CFIF NOT addressPayment>
    <CFOUTPUT>
    <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" CLASS="ya_tables" WIDTH="250">
        <TR>
            <TD CLASS="ya_boxLabel">
                account/contact info</td>
        </TR>
        <TR>
            <TD CLASS="ya_boxes" VALIGN="top">        
                <TABLE CELLPADDING="2" CELLSPACING="0" BORDER="0">
                <TR>
                    <TD CLASS="ya_boxesAccountInfo">login/email:&nbsp;&nbsp;&nbsp;</TD>
                    <TD CLASS="ya_boxesAccountInfo">#SESSION.email#</TD>	
                </TR>
                <TR>
                    <TD CLASS="ya_boxesAccountInfo">password:</TD>
                    <TD CLASS="ya_boxesAccountInfo">************</TD>	
                </TR>
                <TR>
                    <TD CLASS="ya_boxesAccountInfo">&nbsp; </TD>
                    <TD CLASS="ya_boxesAccountInfo">&nbsp;</TD>	
                </TR>
                <TR>
                    <TD CLASS="ya_boxesAccountInfo">name:</TD>
                    <TD CLASS="ya_boxesAccountInfo">#titleCase(SESSION.firstName)# #makeTitleCase(SESSION.lastName)#</TD>	
                </TR>
                <TR>
                    <TD CLASS="ya_boxesAccountInfo">phone:</TD>
                    <TD CLASS="ya_boxesAccountInfo">#SESSION.phone#</TD>	
                </TR><!--- 
                <TR>
                    <TD CLASS="ya_boxesAccountInfo">fax:</TD>
                    <TD CLASS="ya_boxesAccountInfo"><CFIF SESSION.fax NEQ "">#SESSION.fax#<CFELSE>(none)</CFIF></TD>	
                </TR> --->
                </TABLE><BR>
                <A HREF="?page=editAccountInfo&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">edit</A></TD>
        </TR>
    </TABLE>
    </CFOUTPUT>
    <BR><BR>
</CFIF>


<CFQUERY NAME="q_addresses" DATASOURCE="#application.np2003cart1#">
    SELECT *
    FROM tb_address
    WHERE pk_address_id IN (
                            SELECT in_address_id
                            FROM tb_custIDaddresses
                            WHERE in_customer_ID = #SESSION.custID#
                            )
</CFQUERY>
<TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" CLASS="ya_tables">
    <TR>
        <TD COLSPAN="8" CLASS="ya_boxLabel">
            address book</td>
    </TR>
     <TR>
        <CFOUTPUT QUERY="q_addresses">
            <TD CLASS="ya_boxes" VALIGN="top">        
                #UCase(vc_name_first)#&nbsp;#UCase(vc_name_last)#<BR>
                <CFIF #vc_country# NEQ "">
                #UCase(vc_country)#<br>
                </CFIF>
                #UCase(vc_address1)#<br>
                <CFIF vc_address2 NEQ "">
                #(vc_address2)#<br>
                </CFIF>
                #UCase(vc_city)#, #vc_state#&nbsp;&nbsp;&nbsp;#vc_zip#<BR>
                <BR><CFIF vc_country EQ ""><BR></CFIF><CFIF vc_address2 EQ ""><BR></CFIF>
                <A HREF="?page=editAddress&addressID=#pk_address_id#&editAdd=edit&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">edit</A><CFIF q_addresses.RecordCount GT 1>&nbsp;
                <A HREF="?page=editAddress&addressID=#pk_address_id#&editAdd=delete&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">delete</A></CFIF>
                <CFIF addressPayment>
                    <BR><BR>
                    <INPUT TYPE="radio" NAME="button_billing" VALUE="#q_addresses.pk_address_id#" <CFIF (q_selections.in_address_bill_id IS q_addresses.pk_address_id) OR (q_addresses.RecordCount IS 1)> CHECKED</CFIF>>Use for billing.<BR>
                    <INPUT TYPE="radio" NAME="button_shipping" VALUE="#q_addresses.pk_address_id#" <CFIF q_selections.in_address_ship_id IS q_addresses.pk_address_id OR (q_addresses.RecordCount IS 1)> CHECKED</CFIF>>Use for shipping.</TD>
                </CFIF>
            <CFIF CurrentRow Mod 3>
                <TD WIDTH="25" VALIGN="middle" ALIGN="center">
                   <IMG SRC="images/blankGray.gif" WIDTH="1" HEIGHT="<CFIF addressPayment>120<CFELSE>70</CFIF>" ALT="" BORDER="0"></TD>
            <CFELSE>
                <TD WIDTH="25" VALIGN="middle" ALIGN="center">
                   </TD>
            </CFIF>
            <CFIF NOT CurrentRow Mod 3>
                </TR>
                <TR>
                    <TD COLSPAN="8">
                        <HR NOSHADE SIZE="1" COLOR="##CCCCCC" WIDTH="98%"></TD>	
                </TR>
                <TR>
            </CFIF>
        </CFOUTPUT>
        
        <!---add new --->
        <TD CLASS="ya_boxes" VALIGN="bottom" HEIGHT="100">   
            <A HREF="?page=editAddress&editAdd=add&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">add a new address</A></TD>
        <TD WIDTH="20">
            </TD>
    </TR>          
</TABLE>
<BR><BR>


<CFQUERY NAME="q_paymentInfo" DATASOURCE="#application.np2003cart1#">
    SELECT *
    FROM tb_payments
    WHERE in_customer_id = #SESSION.custID#
    ORDER BY pk_payment_id
</CFQUERY>
<TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" CLASS="ya_tables">
    <TR>
        <TD CLASS="ya_boxLabel" COLSPAN="8">
            payment info</td>
    </TR>
    <TR>
        <CFOUTPUT QUERY="q_paymentInfo">
        <TD CLASS="ya_boxes" VALIGN="top">
            <CFSCRIPT>
                switch(Left(vc_card_number, 1)){
                    case "4" :
                        this_cctypeLong = "Visa";
                        this_ccnumberMasked     = "************" & right(vc_card_number, 4);
                        break;
                    case "5" :
                        this_cctypeLong = "MasterCard";
                        this_ccnumberMasked     = "************" & right(vc_card_number, 4);
                        break;
                    case "6" :
                        this_cctypeLong = "Discover";
                        this_ccnumberMasked     = "************" & right(vc_card_number, 4);
                        break;
                    case "3" :
                        this_cctypeLong = "American Express";
                        this_ccnumberMasked     = "************" & right(vc_card_number, 3);
                        break;
                    default : 
                        this_cctypeLong = "(not on file)";
                        this_ccnumberMasked     = "****************";
                }
            </CFSCRIPT>
            #this_cctypeLong#<BR>
            #this_ccnumberMasked#<BR>
            <CFIF Len(in_exp_month) EQ 1>0</CFIF>#in_exp_month#/#in_exp_year#<BR>
            <BR>
            <A HREF="?page=editPayment&editAdd=edit&paymentID=#pk_payment_id#&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">edit</A><CFIF q_paymentInfo.RecordCount GT 1>&nbsp;
            <A HREF="?page=editPayment&editAdd=delete&paymentID=#pk_payment_id#&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">delete</A></CFIF>
            <CFIF addressPayment>
                <BR><BR>
                <INPUT TYPE="radio" NAME="button_payment" VALUE="#q_paymentInfo.pk_payment_id#" <CFIF (q_selections.in_payment_id IS q_paymentInfo.pk_payment_id) OR (q_paymentInfo.RecordCount IS 1)> CHECKED</CFIF>>Use this payment info.</TD>
            </CFIF>
        <CFIF CurrentRow Mod 3>
            <TD WIDTH="25" VALIGN="middle" ALIGN="center">
               <IMG SRC="images/blankGray.gif" WIDTH="1" HEIGHT="<CFIF addressPayment>90<CFELSE>70</CFIF>" ALT="" BORDER="0"></TD>
        <CFELSE>
                <TD WIDTH="25" VALIGN="middle" ALIGN="center">
                   </TD>
            </CFIF>
            <CFIF NOT CurrentRow Mod 3>
                </TR>
                <TR>
                    <TD COLSPAN="8">
                        <HR NOSHADE SIZE="1" COLOR="##CCCCCC" WIDTH="98%"></TD>	
                </TR>
                <TR>
            </CFIF>
        </CFOUTPUT>
        <TD CLASS="ya_boxes" VALIGN="bottom">
            <A HREF="?page=editPayment&editAdd=add&referer=<CFIF addressPayment>change<CFELSE>yourAccount</CFIF>" CLASS="ya_linkEdit">add new payment info</A></TD>
        <TD WIDTH="20">
            </TD>
    </TR>
</TABLE>
<BR><BR>

<CFIF NOT addressPayment>
    <CFQUERY NAME="q_invoices" DATASOURCE="#application.np2003cart1#">
        SELECT *
        FROM tb_invoices
        WHERE in_customer_id = #SESSION.custID#
        AND pk_invoice_id IN    (
                                    SELECT in_invoice_id
                                    FROM tb_orders
                                    WHERE in_customer_id = #SESSION.custID#
                                    AND in_status_id = 900
                                )
                                                                <!---
                                
                                 #SESSION.custID#
		AND tb_orders.in_customer_id = #SESSION.custID#
		AND tb_orders.in_status_id = 900--->
        ORDER BY dt_order DESC
    </CFQUERY>
    <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" CLASS="ya_tables">
        <TR>
            <TD CLASS="ya_boxLabel">
                order history</td>
        </TR>
        <TR>
            <TD CLASS="ya_boxes" VALIGN="top">        
                <TABLE CELLPADDING="2" CELLSPACING="0" BORDER="0">
                <TR>
                    <TD WIDTH="100" CLASS="ya_orderHistoryHeaders" ALIGN="center">date</TD>
                    <TD WIDTH="100" CLASS="ya_orderHistoryHeaders" ALIGN="center">   &nbsp;order #</TD>	
                    <TD WIDTH="75" CLASS="ya_orderHistoryHeaders" ALIGN="right" STYLE="padding-right:25">total</TD>	
                </TR>
                <TR>
                    <TD COLSPAN="3">
                    </TD>	
                </TR>
                <CFIF q_invoices.RecordCount GT 0>
                    <CFOUTPUT QUERY="q_invoices">
                        <TR>
                            <TD ALIGN="center" STYLE="font-family:verdana;font-size:10px;">#DateFormat(dt_order, "mm/dd/yy")#</TD>
                            <TD ALIGN="center"><A HREF="?page=orderHistory&invoiceNumber=#pk_invoice_id#" CLASS="ya_linkEdit">#pk_invoice_id#</A></TD>	
                            <TD ALIGN="right" STYLE="font-family:verdana;font-size:10px;padding-right:20">#DollarFormat(re_amount_total)#</TD>
                        </TR>
                    </CFOUTPUT>
                <CFELSE>
                        <TR>
                            <TD ALIGN="center" COLSPAN="3" STYLE="font-family:verdana;font-size:10px;color:GRAY;padding-top:5">
                                (no orders have been placed yet)<BR></TD>
                        </TR>
                </CFIF>
                </TABLE></TD>
        </TR>
    </TABLE>
</CFIF>


<CFIF addressPayment>
    <BR><!---
    <INPUT TYPE="Hidden" NAME="<CFOUTPUT>#this_hiddenValue#</CFOUTPUT>">--->
    <INPUT TYPE="submit" NAME="submit_generic" VALUE="Save Changes" CLASS="smallerFormElements"><BR><BR>
    <INPUT TYPE="button" NAME="button_generic" VALUE="Cancel" CLASS="smallerFormElements"  ONCLICK="location.href='template_checkout.cfm?step=checkOut3'"><BR>
    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
    </DIV>
    </FORM>
</CFIF>



<DIV ALIGN="center" STYLE="padding:100"></DIV>

<SCRIPT>
    function validate_form_addressPayment(formObject){
        <CFIF q_addresses.RecordCount NEQ 1>
            if(!_CF_hasValue(formObject.button_billing, "RADIO")){
                    alert("<CFIF debug>1 </CFIF>Please select a billing address.");
                    return false;
            }
            if(!_CF_hasValue(formObject.button_shipping, "RADIO")){
                alert("<CFIF debug>2 </CFIF>Please select a shipping address.");
                return false;
            }
        //this one's not used anymore because when number of addresses EQ 1, the button is checked 
        <CFELSE>
            if(!_CF_hasValue(formObject.button_billing, "SINGLE_VALUE_RADIO")){
                alert("<CFIF debug>3 </CFIF>Please select a billing address.");
                return false;
            }
            if(!_CF_hasValue(formObject.button_shipping, "SINGLE_VALUE_RADIO")){
                alert("<CFIF debug>4 </CFIF>Please select a shipping address.");
                return false;
            }
        </CFIF>
        <CFIF q_paymentInfo.RecordCount NEQ 1>
            if(!_CF_hasValue(formObject.button_payment, "RADIO")){
                    alert("5 Please select a payment info.");
                    return false;
            }
        //this one's not used anymore because when number of payements EQ 1, the button is checked 
        <CFELSE>
            if(!_CF_hasValue(formObject.button_payment, "SINGLE_VALUE_RADIO")){
                alert("6 Please select a billing address.");
                return false;
            }
        </CFIF>
        formObject.submit_generic.disabled = true;
        formObject.submit_generic.value = 'Please wait...';
        document.nameImage.src = 'images/pleaseWait.gif';
        return true;
    }
</SCRIPT>