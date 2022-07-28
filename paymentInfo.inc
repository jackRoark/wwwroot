 <!--- ==========================================================================

Template:           paymentInfo.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               2/23/2004

Description:        include for checkOut2.inc (first time entering) and checkOut4.inc (when transaction fails)

Notes:              added Discover, Carte Blanche and Diners Club

                    credit card info form also appears in ya_editPayment.inc

============================================================================--->
<TABLE BORDER="0" CELLPADDING="3" CELLSPACING="0" ALIGN="center" CLASS="co_tables">
    <tr>
        <td colspan=2 CLASS="co_boxLabel">
            payment info</td>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-top:5">
            credit card #</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-top:5">
            <INPUT type="Text" name="ccNumber" message="Please verify the credit card number you entered." required="Yes" size="21" CLASS="smallerFormElements" MAXLENGTH="16"></td>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            type</font></TD>
        <TD CLASS="co_rightColumn">
            <SELECT NAME="ccType" CLASS="smallerFormElements">
                <OPTION VALUE="VI">Visa
                <OPTION VALUE="MC">MasterCard
                <OPTION VALUE="DS">Discover<!---
                <OPTION VALUE="AX">American Express
                <OPTION VALUE="CB">Carte Blanche
                <OPTION VALUE="DC">Diners Club--->
            </SELECT>
            </td>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-bottom:6">
            exp date</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-bottom:6">
            <SELECT NAME="ccMonth" CLASS="smallerFormElements">
                <OPTION VALUE="1"<CFIF DatePart("m", now()) IS 1 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>01
                <OPTION VALUE="2"<CFIF DatePart("m", now()) IS 2 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>02
                <OPTION VALUE="3"<CFIF DatePart("m", now()) IS 3 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>03
                <OPTION VALUE="4"<CFIF DatePart("m", now()) IS 4 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>04
                <OPTION VALUE="5"<CFIF DatePart("m", now()) IS 5 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>05
                <OPTION VALUE="6"<CFIF DatePart("m", now()) IS 6 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>06
                <OPTION VALUE="7"<CFIF DatePart("m", now()) IS 7 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>07
                <OPTION VALUE="8"<CFIF DatePart("m", now()) IS 8 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>08
                <OPTION VALUE="9"<CFIF DatePart("m", now()) IS 9 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>09
                <OPTION VALUE="10"<CFIF DatePart("m", now()) IS 10 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>10
                <OPTION VALUE="11"<CFIF DatePart("m", now()) IS 11 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>11
                <OPTION VALUE="12"<CFIF DatePart("m", now()) IS 12 AND (SESSION.ccnumber EQ "")> SELECTED</CFIF>>12
            </SELECT>
            <SELECT NAME="ccYear" CLASS="smallerFormElements">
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
            <INPUT type="Text" name="ccCVV" VALUE="" CLASS="smallerFormElements" STYLE="width:35px" MAXLENGTH="4"></TD>
    </TR>
</TABLE>