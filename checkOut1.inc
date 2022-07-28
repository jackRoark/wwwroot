<!--- ==========================================================================

Template:           checkOut1.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               8/30/2004

Description:        

Notes:              
                        
=========================================================================== --->
<STYLE>
.line{background-color:gray}
</STYLE>

<CFIF checkoutOrYourAccount IS "checkout">
    <CFSET thisURL = "template_checkout.cfm?step=forgotPassword">
<CFELSE>
    <CFSET thisURL = "template_yourAccount.cfm?page=forgotPassword">
</CFIF>

<CFIF errorMessage NEQ "">
    <DIV CLASS="errorMessage">
        <CFIF errorMessage EQ error_wrongPassword>
            <CFOUTPUT>#Evaluate(errorMessage)#</CFOUTPUT>
        <CFELSE>
            <CFOUTPUT>#errorMessage#</CFOUTPUT>
        </CFIF>
    </DIV>
<CFELSE>
    <DIV CLASS="defaultMessage">
        Please log in to continue.
    </DIV>
</CFIF>	

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
    	<TD WIDTH="50"></TD>
        
        <!---returning customer--->
        <FORM NAME="form_login_returning" ACTION="<CFOUTPUT>#thisTemplate#</CFOUTPUT>" METHOD="post" ONSUBMIT="return validate_form_login_returning(this)">
        	<TD VALIGN="top" CLASS="co1_headers">
                <B CLASS="content">Returning Customer</B><BR><BR>
                email<BR>
                <INPUT TYPE="text" NAME="text_email" VALUE="<CFOUTPUT>#SESSION.email#</CFOUTPUT>" MAXLENGTH="50" CLASS="smallerFormElements" STYLE="width:150"><BR>
                password:<BR>
                <INPUT TYPE="password" NAME="password_password" MAXLENGTH="20" CLASS="smallerFormElements" STYLE="width:150"><BR><BR>
                <INPUT TYPE="submit" NAME="submit_toLoginCustomTagFromCheckout1" VALUE="Log In" CLASS="smallerFormElements"><BR>
                <DIV STYLE="padding-top:10"><IMG SRC="images/blank.gif" ALT="" NAME="nameImage" ID="nameImage" WIDTH="147" HEIGHT="13" BORDER="0"></DIV><BR><BR>
                <A HREF="<CFOUTPUT>#thisURL#</CFOUTPUT>" CLASS="content">forgot password</A>
            </TD>
        </FORM>
        
    	<TD WIDTH="50"></TD>
    	<TD WIDTH="1" CLASS="line"><IMG SRC="images/blankGray.gif" WIDTH="1" HEIGHT="200" ALT="" BORDER="0"></TD>        
    	<TD WIDTH="50"></TD>
        
        <!---new customer--->
        <FORM NAME="form_login_new" ACTION="<CFOUTPUT>#thisTemplate#</CFOUTPUT>" METHOD="post" ONSUBMIT="return validate_form_login_new(this)">
        	<TD VALIGN="top" CLASS="co1_headers">
                <B CLASS="content">New Customer</B><BR><BR>
                email<BR>
                <INPUT TYPE="text" NAME="text_email1" VALUE="<CFOUTPUT>#SESSION.email1#</CFOUTPUT>" MAXLENGTH="50" CLASS="smallerFormElements" STYLE="width:150"><BR><BR>
                <INPUT TYPE="submit" NAME="submit_createNewAccount" VALUE="Create New Account" CLASS="smallerFormElements"><BR>
                <DIV STYLE="padding-top:10"><IMG SRC="images/blank.gif" ALT="" NAME="nameImage2" ID="nameImage2" WIDTH="147" HEIGHT="13" BORDER="0"></DIV>
            </TD>
        </FORM>
        
    </TR>
</TABLE>
<DIV STYLE="padding:100"></DIV> 