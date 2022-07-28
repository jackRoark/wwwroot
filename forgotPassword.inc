<!--- ==========================================================================

Template:           forgotPassword.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               BuyHardwareSupplies.com
Date:               9/5/2004 

Description:        

Notes:              from contactUs.inc 
                        
=========================================================================== --->

<CFIF CGI.query_string NEQ "">
    <CFSET queryString = "?" & CGI.query_string>
<CFELSE>
    <CFSET queryString = "">
</CFIF>
<CFSET thisTemplate = GetFileFromPath(GetTemplatePath()) & queryString>
<CFIF FindNoCase("template_yourAccount",  thisTemplate)>
    <CFSET checkoutOrYourAccount = "yourAccount">
<CFELSEIF FindNoCase("template_checkout",  thisTemplate)>
    <CFSET checkoutOrYourAccount = "checkout">
<CFELSE>
    ERROR
</CFIF>
<CFIF checkoutOrYourAccount IS "checkout">
    <CFSET thisURL = "template_checkout.cfm?step=forgotPassword&Schritt=3">
<CFELSE>
    <CFSET thisURL = "template_yourAccount.cfm?page=forgotPassword&Schritt=3">
</CFIF>


<CFPARAM NAME="Schritt" DEFAULT="1">



<!---(step=1) first time, show form--->
<CFIF Schritt IS "1">
    
            
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
        <TR>
        	<TD WIDTH="50"></TD>
            
            <FORM NAME="form_forgotPassword" ACTION="<CFOUTPUT>#thisURL#</CFOUTPUT>" METHOD="post" ONSUBMIT="return validate_form_forgotPassword(this)">
            <TD VALIGN="top" CLASS="content">
                <BR>
                Please enter your email address and click "send password" to have your password emailed to you.<BR><BR>
                email<BR>
                <INPUT TYPE="text" NAME="text_email" VALUE="<CFOUTPUT>#SESSION.email#</CFOUTPUT>" MAXLENGTH="50" CLASS="smallerFormElements" STYLE="width:150"><BR><BR>
                <INPUT TYPE="submit" NAME="submit_sendNow" VALUE="send password" CLASS="smallerFormElements">
            </TD>
            </FORM>
            
        </TR>
    </TABLE>
<!---(step=3) form went through, show "thank you"--->
<CFELSE>
    <CFSET this_email = FORM.text_email>
    <CFQUERY NAME="q_getPassword" DATASOURCE="#application.np2003cart1#">
        SELECT *
        FROM tb_customers
        WHERE vc_username = '#FORM.text_email#'
    </CFQUERY>
    
    <!---send email and show message--->
    <CFIF q_getPassword.RecordCount IS 1>
        
            <CFMAIL 
                TO="#makeTitleCase(q_getPassword.vc_firstName)# #makeTitleCase(q_getPassword.vc_lastName)# <#q_getPassword.vc_username#>"
                FROM="BuyHardwareSupplies.com <service@BuyHardwareSupplies.com>"
                SUBJECT="Login Help for BuyHardwareSupplies.com"<!--- 
                SERVER="smtp.rpcpackaging.com" --->>
Dear #makeTitleCase(q_getPassword.vc_firstName)# #makeTitleCase(q_getPassword.vc_lastName)#, 

This email was sent automatically by BuyHardwareSupplies.com in response to your request to have your password emailed to you.  Your password is:

#q_getPassword.vc_password# 

Thank you for shopping at BuyHardwareSupplies.com,

BuyHardwareSupplies.com Staff
service@BuyHardwareSupplies.com
http://BuyHardwareSupplies.com
            </CFMAIL>
            
            <DIV CLASS="confirmationMessage">
                Thank you.  Your password has been emailed to <CFOUTPUT>#this_email#</CFOUTPUT>.
                <BR>
                <BR>
                You should receive it shortly.  Please try logging in again below after you've received it.
            </DIV>
            <CFSET thisTemplate = "template_yourAccount.cfm">
            <CFINCLUDE TEMPLATE="checkOut1.inc">
            
    <!---email not in database--->
    <CFELSE>
        <CFSET errorMessage = "That email address is not in our database.  Please try again or <A HREF=template_yourAccount.cfm CLASS=forgotPasswordErrorMessage>log in as a &quot;New Customer.&quot;</A>">
        <DIV CLASS="errorMessage">
            <CFOUTPUT>#errorMessage#</CFOUTPUT>
        </DIV>	
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
            <TR>
                <TD WIDTH="50"></TD>
        
                <FORM NAME="form_forgotPassword" ACTION="<CFOUTPUT>#thisURL#</CFOUTPUT>" METHOD="post" ONSUBMIT="return validate_form_forgotPassword(this)">
                <TD VALIGN="top">
                    email<BR>
                    <INPUT TYPE="text" NAME="text_email" VALUE="<CFOUTPUT>#SESSION.email#</CFOUTPUT>" MAXLENGTH="50" CLASS="smallerFormElements" STYLE="width:150"><BR><BR>
                    <INPUT TYPE="submit" NAME="submit_sendNow" VALUE="send password" CLASS="smallerFormElements">
                </TD>
                </FORM>
            </TR>
        </TABLE>
        
    </CFIF>
</CFIF>



<DIV ALIGN="center" STYLE="padding:100"></DIV>  