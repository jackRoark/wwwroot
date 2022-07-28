<!--- ==========================================================================

Template:           ya_editPayment.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com
Date:               9/6/2004

Description:        include for edit or add payment in yourAccount 

Notes:              update or insert, set new session vars(?--no, because going 
                    back to where they get pulled), send back 
                    
                    credit card info form also appears in paymentInfo.inc                        
                        
=========================================================================== --->
<CFIF editAdd IS "add">
        <CFSET this_boxHeader = "new payment info">
        <CFSET this_buttonValue = "Save New Payment Info">
        <CFSET this_hiddenValue = "hidden_addNewPayment">
        <CFSCRIPT>
            this_ccNumber = "";
            this_ccMonth   = "";
            this_ccYear    = "";
            this_cvv    = "";
        </CFSCRIPT>
<CFELSEIF editAdd IS "edit">
        <CFSET this_boxHeader = "payment info">
        <CFSET this_buttonValue = "Save Changes">
        <CFSET this_hiddenValue = "hidden_editExistingPayment">
        <CFQUERY Name="q_getExistingPayments" Datasource="#dsnCart#">
            SELECT * 
            FROM tb_payments
            WHERE pk_payment_id = #URL.paymentID#
        </CFQUERY>
        <CFOUTPUT QUERY="q_getExistingPayments">
            <CFSCRIPT>
                this_ccNumber  = vc_card_number;
                this_ccMonth   = in_exp_month;
                this_ccYear    = in_exp_year;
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
            <SCRIPT>
            function populateTypeMonthDate(){
                document.form_editAddPayment.text_ccNumber.value = <CFOUTPUT>#this_ccNumber#</CFOUTPUT>;
                
                for(i=0;i<document.form_editAddPayment.select_ccType.options.length;i++){
                   if(document.form_editAddPayment.select_ccType.options[i].value == "<CFOUTPUT>#this_ccType#</CFOUTPUT>"){
                       document.form_editAddPayment.select_ccType.options[i].selected = true;
                   }
                }
                for(i=0;i<document.form_editAddPayment.select_ccMonth.options.length;i++){
                   if(document.form_editAddPayment.select_ccMonth.options[i].value == "<CFOUTPUT>#this_ccMonth#</CFOUTPUT>"){
                       document.form_editAddPayment.select_ccMonth.options[i].selected = true;
                   }
                }
                for(i=0;i<document.form_editAddPayment.select_ccYear.options.length;i++){
                   if(document.form_editAddPayment.select_ccYear.options[i].value == "<CFOUTPUT>#this_ccYear#</CFOUTPUT>"){
                       document.form_editAddPayment.select_ccYear.options[i].selected = true;
                   }
                }   
                <CFIF this_ccType EQ "AX">
                    document.form_editAddPayment.text_cvv.value = "****";
                <CFELSE>
                    document.form_editAddPayment.text_cvv.value = "***";
                </CFIF>
            }
            </SCRIPT>
        </CFOUTPUT>
<CFELSEIF editAdd IS "delete">
        <CFQUERY Name="q_deletePayment" Datasource="#dsnCart#">
            DELETE FROM tb_payments
            WHERE pk_payment_id = <CFQUERYPARAM VALUE="#URL.paymentID#" CFSQLTYPE="CF_SQL_BIGINT" MAXLENGTH="6">
            <!---only allow delete of their own shit--->
            AND pk_payment_id IN    (
                                    SELECT in_payment_id
                                    FROM tb_custIDpayments
                                    WHERE in_customer_ID = #SESSION.custID#
                                    )
        </CFQUERY>
        <!---go back from whence they came--->
        <CFIF URL.referer IS "yourAccount">
            <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
        <CFELSEIF URL.referer IS "change">
            <CFLOCATION URL="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment" ADDTOKEN="No">
        <CFELSE>
            ERROR 
        </CFIF>
<CFELSE>
    <CFIF debug>ERROR 1</CFIF>
</CFIF>

<CFIF IsDefined("FORM.hidden_addNewPayment")>
        <CFQUERY Name="q_insertPayment" Datasource="#dsnCart#">
            INSERT tb_payments(
                in_customer_id,
                vc_card_number,
                in_exp_month,
                in_exp_year
                )
            VALUES(
                #SESSION.custID#,
                '#FORM.text_ccNumber#',
                '#FORM.select_ccMonth#',
                '#FORM.select_ccYear#'
                )
            
            <!---now add this new payment ID to the custID/payments table--->
            INSERT tb_custIDpayments
                (in_customer_id, 
                in_payment_id)
            VALUES
                (#SESSION.custID#, 
                @@identity)
        </CFQUERY>
        <!---go back from whence they came--->
            <CFIF URL.referer IS "yourAccount">
                <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
            <CFELSEIF URL.referer IS "change">
                <CFLOCATION URL="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment" ADDTOKEN="No">
            <CFELSE>
                ERROR 
            </CFIF>
<CFELSEIF IsDefined("FORM.hidden_editExistingPayment")>
        <CFQUERY Name="q_insertPayment" Datasource="#dsnCart#">
            UPDATE tb_payments
            SET vc_card_number  = '#FORM.text_ccNumber#',
                in_exp_month    = '#FORM.select_ccMonth#',
                in_exp_year     = '#FORM.select_ccYear#'

            WHERE pk_payment_id = #URL.paymentID#
        </CFQUERY>
            <!---go back from whence they came--->
            <CFIF URL.referer IS "yourAccount">
                <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
            <CFELSEIF URL.referer IS "change">
                <CFLOCATION URL="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment" ADDTOKEN="No">
            <CFELSE>
                ERROR 
            </CFIF>
<CFELSE>
    <CFIF debug>ERROR 2</CFIF>
</CFIF>


<CFOUTPUT>
<FORM NAME="form_editAddPayment" METHOD="post" ONSUBMIT="return validate_form_editAddPayment(this)">
<TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="ya_tables">
    <TR>
        <TD colspan=2 CLASS="ya_boxLabel">
            #this_boxHeader#</TD>
    </TR>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-top:5">
            credit card ##</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-top:5">
            <INPUT type="Text" name="text_ccNumber" VALUE="" size="21" CLASS="smallerFormElements" MAXLENGTH="16"></TD>
    </TR>
    <TR>
        <TD CLASS="co_leftColumn">
            type</TD>
        <TD CLASS="co_rightColumn">
            <SELECT NAME="select_ccType" CLASS="smallerFormElements"><!--- 
                <CFIF editAdd IS "add"><OPTION VALUE="none" selected></CFIF> --->
                <OPTION VALUE="VI">Visa
                <OPTION VALUE="MC">MasterCard
                <OPTION VALUE="DS">Discover<!---
                <OPTION VALUE="AX">American Express
                <OPTION VALUE="CB">Carte Blanche
                <OPTION VALUE="DC">Diners Club--->
            </SELECT>
            </TD>
    </TR>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-bottom:6">
            exp date</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-bottom:6">
            <SELECT NAME="select_ccMonth" CLASS="smallerFormElements"><!--- 
                <CFIF editAdd IS "add"><OPTION VALUE="none"></CFIF> --->
                <OPTION VALUE="1">01
                <OPTION VALUE="2">02
                <OPTION VALUE="3">03
                <OPTION VALUE="4">04
                <OPTION VALUE="5">05
                <OPTION VALUE="6">06
                <OPTION VALUE="7">07
                <OPTION VALUE="8">08
                <OPTION VALUE="9">09
                <OPTION VALUE="10">10
                <OPTION VALUE="11">11
                <OPTION VALUE="12">12
            </SELECT>
            <SELECT NAME="select_ccYear" CLASS="smallerFormElements"><!--- 
                <CFIF editAdd IS "add"><OPTION VALUE="none" SELECTED></CFIF> --->
                <CFSET from = DatePart("yyyy", now())>
                <CFSET to = from + 15>
                <CFLOOP INDEX="year" FROM=#from# TO=#to#>
                    <CFOUTPUT><OPTION VALUE="#year#">#year#</CFOUTPUT>
                </CFLOOP>
            </SELECT></TD>
    </TR>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-bottom:6">
            security code</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-bottom:6">
            <INPUT type="Text" name="text_cvv" VALUE="" CLASS="smallerFormElements" STYLE="width:35px" MAXLENGTH="4"></TD>
    </TR>
</TABLE>


    <DIV ALIGN="center">
    <BR><BR>
    <INPUT TYPE="Hidden" NAME="#this_hiddenValue#">
    <INPUT TYPE="submit" NAME="submit_generic" VALUE="#this_buttonValue#" CLASS="smallerFormElements"><BR><BR>
    <INPUT TYPE="button" NAME="button_generic" VALUE="Cancel" CLASS="smallerFormElements"  ONCLICK="location.href='<CFOUTPUT>#referer#</CFOUTPUT>'"><BR>
    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
</DIV>
</FORM>
</CFOUTPUT>
<!---I can't get get window.onload to work--->
<SCRIPT>
    <CFIF editAdd IS "edit">
       populateTypeMonthDate();
    <CFELSE>
        form_editAddPayment.text_ccNumber.focus() 
    </CFIF>
</SCRIPT>

<DIV STYLE="padding:50"></DIV>