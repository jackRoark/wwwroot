<!--- ==========================================================================

Template:           checkOut4.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               4/30/2004

Description:        when cc number is invalid (when cyberCash fails)

Notes:              from here we skip checkout3 and just go directly to 
                    thankYou.cfm 
                    
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="theBouncer.inc">

<CFSCRIPT>
    this_ccNumber  = SESSION.ccnumber;
    this_ccMonth   = SESSION.ccmonth;
    this_ccYear    = SESSION.ccyear;
    //get ccType from ccNumber (must be changed when new card is added)
    switch(Left(this_ccNumber, 1)){
        case "4" :
            this_ccType = "VS";
            break;
        case "5" :
            this_ccType = "MC";
            break;
        case "6" :
            this_ccType = "DS";
            break;
        case "3" :
            this_ccType = "AX";
            break;
        default : 
            this_ccType = "error in cc switch";
    }
</CFSCRIPT>

<!---set paymentID in session for use in thankYou.inc when updating corrected payment info--->
<CFQUERY NAME="q_paymentID" DATASOURCE="#application.bhs_cart1#">
    SELECT pk_payment_id
    FROM tb_payments
    WHERE in_customer_id = #SESSION.custID#
    AND vc_card_number = '#this_ccNumber#'
</CFQUERY>
<CFSET SESSION.paymentID = q_paymentID.pk_payment_id>    
<SCRIPT>
function populate(){
    document.form_checkOut4.ccNumber.value = <CFOUTPUT>#this_ccNumber#</CFOUTPUT>;
    for(i=0;i<document.form_checkOut4.ccType.options.length;i++){
       if(document.form_checkOut4.ccType.options[i].value == "<CFOUTPUT>#this_ccType#</CFOUTPUT>"){
           document.form_checkOut4.ccType.options[i].selected = true;
       }
    }
    for(i=0;i<document.form_checkOut4.ccMonth.options.length;i++){
       if(document.form_checkOut4.ccMonth.options[i].value == "<CFOUTPUT>#this_ccMonth#</CFOUTPUT>"){
           document.form_checkOut4.ccMonth.options[i].selected = true;
       }
    }
    for(i=0;i<document.form_checkOut4.ccYear.options.length;i++){
       if(document.form_checkOut4.ccYear.options[i].value == "<CFOUTPUT>#this_ccyear#</CFOUTPUT>"){
           document.form_checkOut4.ccYear.options[i].selected = true;
       }
    }   
}    
</SCRIPT>

       
        
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="650" ALIGN="center">
    <TR>
        <TD>    
            There was a problem with your credit card.  The financial institution replied with the following message:
            <BR><BR>
            <DIV ALIGN="center"><CFOUTPUT><SPAN STYLE="color:red">#SESSION.cybercash_errorMessage#</SPAN></CFOUTPUT></DIV>
            <BR>
            Please verify that you have entered the correct
            information and try again.  If you continue to come to this page, please email us at <A HREF="mailto:service@buyhardwaresupplies.com" CLASS="content">service@buyhardwaresupplies.com</A>.<br /><BR>
        </TD>
    </TR>
</TABLE>
<DIV ALIGN="center">
    <FORM NAME="form_checkOut4" ACTION="template_checkout.cfm?&step=thankYou" METHOD="POST" ONSUBMIT="return validate_form_checkOut4(this)">
        <CFINCLUDE TEMPLATE="paymentInfo.inc">
        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="10" ALT="" BORDER="0"><BR>
        <INPUT TYPE="Hidden" NAME="comingFromCheckout4" VALUE="yes">
        <INPUT TYPE="submit" NAME="submit_chargeCreditCard" VALUE="Charge Credit Card" CLASS="buttons" STYLE="width:150"><BR>
        <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
    </FORM>
</DIV>
<DIV STYLE="padding:50"></DIV>