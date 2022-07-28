<!--- ==========================================================================

Template:           checkOut3.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               

Description:        confirm and charge credit card 

Notes:              COMING FROM CHECKOUT2 (later can come from checkout1--?) 

============================================================================--->
<CFSCRIPT>
/*first set variables to be used in this template that will be used for applying 
to custom tags as well as displaying on the page that need to be formatted first*/
this_b_nameFirst    = UCASE(SESSION.b_nameFirst);
this_b_nameLast     = UCASE(SESSION.b_namelast);
this_b_company      = UCASE(SESSION.b_company);
this_b_address1     = UCASE(SESSION.b_address1);
this_b_address2     = UCASE(SESSION.b_address2);
this_b_city         = UCASE(SESSION.b_city);
this_b_state        = SESSION.b_state;
this_b_zipcode      = SESSION.b_zipcode;

//contact info
this_firstName      = makeTitleCase(SESSION.firstName);
this_lastName       = makeTitleCase(SESSION.lastName);
this_email          = LCASE(SESSION.email);
this_phone          = SESSION.phone;
this_fax            = SESSION.fax;

//this is only if coming from checkout2 AND box was checked, not yourAccount, so now changes needed to for this page when coming from yourAccount?
shippingSameAsBilling = false;
if (IsDefined("checkbox_usebilling")){
    shippingSameAsBilling = true;    
}

if (shippingSameAsBilling){
    this_s_nameFirst    = this_b_nameFirst;
    this_s_nameLast     = this_b_nameLast;
    this_s_company      = this_b_company;
    this_s_address1     = this_b_address1;
    this_s_address2     = this_b_address2;
    this_s_city         = this_b_city;
    this_s_state        = this_b_state;
    this_s_zipcode      = this_b_zipcode;
}else{
    this_s_nameFirst    = UCASE(SESSION.s_nameFirst);
    this_s_nameLast     = UCASE(SESSION.s_nameLast);
    this_s_company      = UCASE(SESSION.s_company);
    this_s_address1     = UCASE(SESSION.s_address1);
    this_s_address2     = UCASE(SESSION.s_address2);
    this_s_city         = UCASE(SESSION.s_city);
    this_s_state        = SESSION.s_state;
    this_s_zipcode      = SESSION.s_zipcode;
}

this_poNumber               = HTMLEditFormat(SESSION.ponumber);
this_specialInstructions    = HTMLEditFormat(SESSION.specialInstructions);

this_ccnumberVisible    = SESSION.ccnumber;
this_ccmonth            = SESSION.ccmonth;
this_ccyear             = SESSION.ccyear;

switch(Left(this_ccnumberVisible, 1)){
    case "4" :
        this_cctypeLong = "Visa";
        this_ccnumberMasked     = "************" & right(this_ccnumberVisible, 4);
        break;
    case "5" :
        this_cctypeLong = "MasterCard";
        this_ccnumberMasked     = "************" & right(this_ccnumberVisible, 4);
        break;
    case "6" :
        this_cctypeLong = "Discover";
        this_ccnumberMasked     = "************" & right(this_ccnumberVisible, 4);
        break;
    case "3" :
        this_cctypeLong = "American Express";
        this_ccnumberMasked     = "***********" & right(this_ccnumberVisible, 3);
        break;
    default : 
        this_cctypeLong = "none";
        this_ccnumberMasked     = "0000000000000000";
}
</CFSCRIPT>

<!---only apply new info if coming from checkout2, otherwise, it's already in session from forceLogin under returning user--->
<CFIF IsDefined("text_b_nameFirst")>
                <!---customer info apply ------------------------------------------------ --->
                <CF__cartCustomerInfo
                    Type        = 'billing'
                    Method      = 'apply'
                    nameLast    = "#this_b_nameLast#"
                    nameFirst   = "#this_b_nameFirst#"
                    country     = "#this_b_company#"
                    address1    = "#this_b_address1#"
                    address2    = "#this_b_address2#"
                    city        = "#this_b_city#"
                    state       = "#this_b_state#"
                    zipCode		= "#this_b_zipcode#"
                    rSuccess    = "">
                    
                <!--- ...and shipping------------------------------------------------------ --->
                <CFIF (shippingSameAsBilling)>
                            <CF__cartCustomerInfo
                                Special     = 'copyBilltoShip'>
                <CFELSE>    
                            <CF__cartCustomerInfo
                                Type        = 'shipping'
                                Method      = 'apply'
                                nameLast    = "#this_s_nameLast#"
                                nameFirst   = "#this_s_nameFirst#"
                                address1    = "#this_s_address1#"
                                address2    = "#this_s_address2#"
                                city        = "#this_s_city#"
                                state       = "#this_s_state#"
                                zipCode     = "#this_s_zipcode#"
                                country     = "#this_s_company#"
                                phone1      = "none"
                                phone2      = "none"
                                fax         = "none"
                                email       = "none"	
                                rSuccess = "">
                </CFIF>    
                  
                <!--- cc apply ------------------------------------------------------------ --->
                <CF__cartPaymentInfo
                        Method          = 'apply'
                        CardNumber      = "#this_ccnumberVisible#"
                        ExpirationMonth = "#this_ccmonth#"
                        ExpirationYear  = "#this_ccyear#"
                        rWarning   = ""
                        rSuccess   = "">
</CFIF>

<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center">
    <TR>
    	<TD VALIGN="top">
<!---if using a test cc, go to test mode--->
<CFPARAM NAME="SESSION.testRequest" DEFAULT="FALSE">
<CFSET listOfTestCreditCards = "370000000000002,5424000000000015,6011000000000012,4007000000027,4222222222222">
<CFIF ListFind(listOfTestCreditCards,  this_ccnumberVisible)>
    <CFSET SESSION.testRequest = "TRUE">
    SESSION.testRequest #SESSION.testRequest#<BR>
    SESSION.ccnumber #SESSION.ccnumber#<BR>
</CFIF><!---
                        <!---if using a test cc, go to test mode--->
                        <CFSET testCreditCards_authnet = "
                            <!---American Express--->   370000000000002, 
                            <!---Discover--->           6011000000000012, 
                            <!---MasterCard--->         5424000000000015, 
                            <!---Visa--->               4007000000027, 
                            <!---to produce errors--->  4222222222222">
                        <CFIF Find(this_ccnumberVisible,testCreditCards_verisign) GT 0>
                            <CFSET SESSION.testRequest = "TRUE">
                            SESSION.testRequest #SESSION.testRequest#<BR>
                            SESSION.ccnumber #SESSION.ccnumber#<BR>
                        </CFIF>--->
                        <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co3_tables">
                            <tr>
                                <td colspan=2 CLASS="co_boxLabel">
                                    billing info</td>
                            </tr>
                            <TR>
                                <TD CLASS="co3_boxes" VALIGN="top" HEIGHT="80">
                                    #this_b_nameFirst#&nbsp;#this_b_nameLast#<BR>
                                    <CFIF #this_b_company# NEQ "">
                                    #this_b_company#<br>
                                    </CFIF>
                                    #this_b_address1#<br>
                                    <CFIF #this_b_address2# NEQ "">
                                    #this_b_address2#<br>
                                    </CFIF>
                                    #this_b_city#, #this_b_state#&nbsp;&nbsp;&nbsp;#this_b_zipcode#</TD>
                            </TR>
                            <TR>
                                <TD CLASS="co3_boxes" ALIGN="right">
                                    <A HREF="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment&referer=change" CLASS="co3_linkEdit">change/edit</A></TD>
                            </TR>
                        </TABLE>
                        <BR>
                        <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co3_tables">
                            <tr>
                                <td colspan=2 CLASS="co_boxLabel">
                                    payment info</td>
                            </tr>
                            <TR>
                                <TD CLASS="co3_boxes" VALIGN="top">
                                    #this_cctypeLong#<BR>
                                    #this_ccnumberMasked#<BR>
                                    #this_ccmonth#/#this_ccyear#</TD>
                            </TR>
                            <TR>
                                <TD CLASS="co3_boxes" ALIGN="right">
                                    <A HREF="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment&referer=change" CLASS="co3_linkEdit">change/edit</A></TD>
                            </TR>
                        </TABLE></TD>
    	<TD WIDTH="20"></TD>
    	<TD VALIGN="top">
                        <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co3_tables">
                            <TR>
                                <td colspan=2 CLASS="co_boxLabel">
                                    shipping info</td>
                            </TR>
                            <TR>
                                <TD CLASS="co3_boxes" VALIGN="top" HEIGHT="80">       
                                    #this_s_nameFirst#&nbsp;#this_s_nameLast#<BR>
                                    <CFIF #this_s_company# NEQ "">
                                    #this_s_company#<br>
                                    </CFIF>
                                    #this_s_address1#<br>
                                    <CFIF #this_s_address2# NEQ "">
                                    #this_s_address2#<br>
                                    </CFIF>
                                    #this_s_city#, #this_s_state#&nbsp;&nbsp;&nbsp;#this_s_zipcode#</TD>
                            </TR>
                            <TR>
                                <TD CLASS="co3_boxes" ALIGN="right">
                                    <A HREF="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment&referer=change" CLASS="co3_linkEdit">change/edit</A></TD>
                            </TR>
                        </TABLE>
                        <BR>
                        <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co3_tables">
                            <tr>
                                <td colspan=2 CLASS="co_boxLabel">
                                    contact info</td>
                            </tr>
                            <TR>
                                <TD CLASS="co3_boxes" VALIGN="top">
                                    #this_firstName# #this_lastName#<br>
                                    #this_email#<br>
                                    #this_phone#
                                    <CFIF this_fax NEQ "">
                                    <br>
                                    #this_fax# (fax)
                                    </CFIF></TD>
                            </TR>
                            <TR>
                                <TD CLASS="co3_boxes" ALIGN="right">
                                    <A HREF="template_yourAccount.cfm?page=editAccountInfo&referer=change" CLASS="co3_linkEdit">change/edit</A></TD>
                            </TR>
                        </TABLE></TD>
    	<TD WIDTH="20"></TD>
    	<TD VALIGN="top"><!---
                            <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co3_tables">
                                <tr>
                                    <td colspan=2 CLASS="co_boxLabel">
                                        optional info</td>
                                </tr>
                                <TR>
                                    <TD CLASS="co3_boxes" VALIGN="top" HEIGHT="200">
                                        PO##:
                                        <CFIF Len(this_poNumber) GT 0>
                                            #this_poNumber#
                                        <CFELSE>
                                            <SPAN STYLE="color:gray">(none)</SPAN>                                    
                                        </CFIF>
                                        <BR><BR><BR>
                                        Special Instructions/<BR>Comments:<BR>
                                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                                        <TEXTAREA NAME="textArea_specialInstructions" CLASS="formElements__textArea_specialInstructions_display" 
                                            WRAP="soft" READONLY><CFIF 
                                                Len(this_specialInstructions) GT 0>#this_specialInstructions#<CFELSE>(none)</CFIF></TEXTAREA></TD>
                                </TR>
                                <TR>
                                    <TD CLASS="co3_boxes" ALIGN="right">
                                    <A HREF="template_checkout.cfm?step=editOptionalInfo" CLASS="co3_linkEdit">change/edit</A></TD>
                                </TR>
                            </TABLE>---></TD>
    </TR>
</TABLE>
</CFOUTPUT>
<CFIF checkoutOrYourAccount IS "checkout">
    <BR><BR>
    <CFINCLUDE TEMPLATE="shoppingCart_top.inc">
    <CFINCLUDE TEMPLATE="shoppingCart_bottom.inc">
    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="10" ALT="" BORDER="0">
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="650" ALIGN="center">
        <FORM NAME="form_checkout3" ACTION="template_checkout.cfm?step=thankYou" METHOD="post">
            <TR>
                <TD><!---
                    <INPUT TYPE="button" NAME="button_editShoppingCart"     VALUE="<--Edit Shopping Cart"       ONCLICK="template_checkout.cfm?step=cart"   STYLE="width:150">---></TD>
        
                <TD ALIGN="right">
                    <!---used in forceLogin.inc to know when we're coming from here--->
                    <INPUT TYPE="Hidden" NAME="hidden_buttonCheckout3Clicked">
                    <INPUT TYPE="button" NAME="button_chargeCreditCard" VALUE="Charge Credit Card --->>" ONCLICK="pleaseWaitSubmit1(this, this.form)" CLASS="buttons" STYLE="width:175"><BR>
                    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV></TD>
            </TR>        
        </FORM>
    </TABLE>
<CFELSEIF checkoutOrYourAccount IS "yourAccount">
    <BR><BR><BR>
    <DIV ALIGN="center">
        <FORM NAME="form_checkout3" ACTION="template_yourAccount.cfm" METHOD="post">    
            <!---used in forceLogin.inc to know when we're coming from here--->
            <INPUT TYPE="Hidden" NAME="hidden_buttonCheckout3Clicked">
            <INPUT TYPE="button" NAME="button_saveInformation" VALUE="save information" ONCLICK="pleaseWaitSubmit1(this, this.form)" CLASS="buttons" STYLE="width:175"><BR>
            <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
        </FORM>
    </DIV>
<CFELSE>
    ERROR: checkoutOrYourAccount <CFOUTPUT>#checkoutOrYourAccount#</CFOUTPUT>
</CFIF>

<DIV STYLE="padding:50"></DIV>