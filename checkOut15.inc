<!--- ==========================================================================

Template:           checkOut15.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               8/30/2004

Description:        checkOut1.5, new user

Notes:              

============================================================================--->                
<FORM NAME="form_checkout15" ACTION="<CFOUTPUT>#thisFile#</CFOUTPUT>?step=checkOut2" METHOD="post" ONSUBMIT="return validate_form_login_checkout15(this)">
    <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co_tables">
        <tr>
            <td colspan=2 CLASS="co_boxLabel">
                account/contact info</td>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn" STYLE="padding-top:5">
                re-enter email</TD>
            <TD CLASS="co_rightColumn" STYLE="padding-top:5">
                <INPUT TYPE="Text" NAME="text_email2" MAXLENGTH="48" CLASS="smallerFormElements" STYLE="width:175"></td>
        </tr>
            <TD CLASS="co_leftColumn">
                create password</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="password" NAME="password_password1" MAXLENGTH="20" CLASS="smallerFormElements" STYLE="width:140">
                (5-20 characters)<BR></TD>
        </tr>
            <TD CLASS="co_leftColumn">
                re-enter password</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="password" NAME="password_password2" MAXLENGTH="20" CLASS="smallerFormElements" STYLE="width:140"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn">
                first name</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="Text" NAME="text_firstName" MAXLENGTH="30" CLASS="smallerFormElements" STYLE="width:90"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn">
                last name</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="Text" NAME="text_lastName" MAXLENGTH="30" CLASS="smallerFormElements" STYLE="width:90"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn">
                phone</TD>
			<TD CLASS="co_rightColumn" STYLE="padding-bottom:5">
                <input type="Text" name="text_phone" MAXLENGTH="12" CLASS="smallerFormElements" CLASS="smallerFormElements"  STYLE="width:90">
                &nbsp;(xxx-xxx-xxxx)</TD>
        </tr><!--- 
        <TR>
            <TD CLASS="co_leftColumn">
                fax</TD>
			<TD CLASS="co_rightColumn" STYLE="padding-bottom:5">
                &nbsp;(xxx-xxx-xxxx)</TD>
        </TR>
                <input type="hidden" name="text_fax" MAXLENGTH="12" CLASS="smallerFormElements"  STYLE="width:90"> --->
    </TABLE>
    <DIV ALIGN="center">
    <BR><BR>
    <INPUT TYPE="submit" NAME="submit_toLoginCustomTagFromCheckout15" VALUE="Continue" CLASS="smallerFormElements"><BR>
    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
    </DIV>
</FORM> 
<SCRIPT>document.form_checkout15.text_email2.focus()</SCRIPT> 
 <DIV STYLE="padding:50"></DIV>