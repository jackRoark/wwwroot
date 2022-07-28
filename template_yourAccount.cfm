<!--- ==========================================================================

Template:           template_yourAccount.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               8/30/2004

Description:        the template to use for 

Notes:              all includes this template uses require login and SSL 
                    copied over from NP 9/04

=========================================================================== --->
<CFSETTING requestTimeOut = "60">
<CFINCLUDE TEMPLATE="superTop.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<!---set this here and in template_checkout.cfm to know whether user is in checkout mode or yourAccount mode (to use for form actions, etc.) but only if he click on "your account"--->
<CFIF IsDefined("URL.setPlanet") >
    <CFSET SESSION.planet = "template_yourAccount.cfm">
</CFIF>


<CFPARAM NAME="page" DEFAULT="yourAccountHome">
<CFIF ISDefined("step")><CFSET page = step></CFIF>
<CFPARAM NAME="thisOnload" DEFAULT="">
<CFPARAM NAME="errorMessage" DEFAULT="">

<CFPARAM NAME="content"         DEFAULT="">
<CFPARAM NAME="change"          DEFAULT="">
<CFPARAM NAME="addressPayment"  DEFAULT="false" TYPE="boolean">

<CFINCLUDE TEMPLATE="errorMessages.inc">
<CFINCLUDE TEMPLATE="udf_makeTitleCase.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

<!---get step from url param --->
<CFSWITCH EXPRESSION="#page#">
    <CFCASE VALUE="yourAccountHome">
        <CFSET include      = "ya_home.inc">
        <CFSWITCH EXPRESSION="#change#">
            <CFCASE VALUE="addressPayment">
                <CFSET header       = "Change Address and/or Payment Info">
                <CFSET content      = "Make the appropriate selection under each address and payment info you wish to use for this order.  Click on &quot;Save Changes&quot; when you are done.">
                <CFSET cookieCrumb  = "<A HREF='template_yourAccount.cfm' CLASS=cookieCrumb>Your Account</A>&nbsp;&nbsp;>&nbsp;&nbsp;<B>Change Address and Payment Info</B>">
                <CFSET addressPayment = true>
            </CFCASE>
            <CFDEFAULTCASE>
                <CFSET header       = "Your Account">
                <CFSET cookieCrumb  = "<B>Your Account</B>">
                <CFSET content      = "This page shows all of the account information you use to place orders, as well as a list of orders you've placed in the past.">
                <CFSET content      = content & " You can edit or add additional addresses or forms of payment.  To view past orders, simply click on the order number on the list.">
            </CFDEFAULTCASE>
        </CFSWITCH>
    </CFCASE>
    <CFCASE VALUE="checkOut15">
        <CFSET include      = "checkout15.inc">
        <CFSET header       = "Enter Account Info">
        <CFSET cookieCrumb  = "Your Account&nbsp;&nbsp;>&nbsp;&nbsp;<B>Create New Account</B>">
    </CFCASE>
    <CFCASE VALUE="checkOut2">
        <CFSET include      = "checkOut2.inc">
        <CFSET header       = "Enter Billing & Shipping Info">
        <CFSET cookieCrumb  = "Your Account&nbsp;&nbsp;>&nbsp;&nbsp;<B>Create New Account</B>">
    </CFCASE>
    <CFCASE VALUE="checkOut3">
        <CFSET include      = "checkOut3.inc">
        <CFSET header       = "Confirm and Save Information">
        <CFSET cookieCrumb  = "Your Account&nbsp;&nbsp;>&nbsp;&nbsp;<B>Create New Account</B>">
    </CFCASE>
    <CFCASE VALUE="forgotPassword">
        <CFSET include      = "forgotPassword.inc">
        <CFSET header       = "Your Account">
        <CFSET cookieCrumb  = "<A HREF='template_yourAccount.cfm' CLASS=cookieCrumb>Your Account</A>&nbsp;&nbsp;>&nbsp;&nbsp;<B>Forgot Password</B>">
    </CFCASE>
    <CFCASE VALUE="editAccountInfo">
        <CFSET include      = "ya_editAccountInfo.inc">
        <CFSET header       = "Edit Account/Contact Info">
        <CFSET cookieCrumb  = "<A HREF='template_yourAccount.cfm' CLASS=cookieCrumb>Your Account</A>&nbsp;&nbsp;>&nbsp;&nbsp;<B>Account/Contact Info</B>">
    </CFCASE>
    <CFCASE VALUE="editAddress">
        <CFSET include      = "ya_editAddress.inc">
        <CFSET cookieCrumb  = "<A HREF='template_yourAccount.cfm' CLASS=cookieCrumb>Your Account</A>&nbsp;&nbsp;>&nbsp;&nbsp;<B>Address Book</B>">
        <CFIF editAdd IS "add">
            <CFSET header = "Add New Address">
        <CFELSE>
            <CFSET header = "Edit Address">
        </CFIF>
    </CFCASE>
    <CFCASE VALUE="editPayment">
        <CFSET include      = "ya_editPayment.inc">
        <CFSET cookieCrumb  = "<A HREF='template_yourAccount.cfm' CLASS=cookieCrumb>Your Account</A>&nbsp;&nbsp;>&nbsp;&nbsp;<B>Payment Info</B>">
        <CFIF editAdd IS "add">
            <CFSET header = "Add New Payment Info">
        <CFELSE>
            <CFSET header = "Edit Payment Info">
        </CFIF>
    </CFCASE>
    <CFCASE VALUE="orderHistory">
        <CFSET include      = "ya_orderHistory.inc">
        <CFSET header       = "Order History">
        <CFSET cookieCrumb  = "<A HREF='template_yourAccount.cfm' CLASS=cookieCrumb>Your Account</A>&nbsp;&nbsp;>&nbsp;&nbsp;<B>Order History</B>">
    </CFCASE>
    <CFDEFAULTCASE>
        <CFSET include      = "ya_home.inc">
        <CFSET header       = "Your Account">
        <CFSET cookieCrumb  = "<B>Your Account</B>">
    </CFDEFAULTCASE>
</CFSWITCH>

<CFSET thisMeta_description = "Buy Hardware Supplies online including plumbing, electrical, hardware, fasteners, paint supplies and tools.">
<CFSET thisMeta_keywords = "hardware supplies, plumbing, electrical, hardware, fasteners, paint supplies, tools, housewares, lawn & garden">
                
<HTML>
<HEAD>
<TITLE>BuyHardwareSupplies.com | <CFOUTPUT>#header#</CFOUTPUT></TITLE>
<meta name="description" content="<CFOUTPUT>#thisMeta_description#</CFOUTPUT>">
<meta name="keywords" content="<CFOUTPUT>#thisMeta_keywords#</CFOUTPUT>">
<meta http-equiv="refresh" content="1200; url=template_yourAccount.cfm?logout&sessionTimedOut">
<CFINCLUDE TEMPLATE="headCommonContents.inc">
</HEAD>

<!----------------------------------------------------------------------------->
<CFIF page IS "forgotPassword">
    <CFSET include = "#include#">
<CFELSE>
    <CFINCLUDE TEMPLATE="forceLogin.inc">
</CFIF>

<BODY marginwidth="0" marginheight="0" onResize="if(document.layers){window.location.reload();}" ONLOAD="<CFOUTPUT>#thisOnload#</CFOUTPUT>" BACKGROUND="images/bg_body.gif" BGCOLOR="eeeeee">
<CFINCLUDE TEMPLATE="topNav.inc">
<DIV STYLE="position:absolute;left:-500;top:-500">
<IMG SRC="images/pleaseWait.gif" WIDTH="194" HEIGHT="18" ALT="" BORDER="0">
</DIV>
<!---cookieCrumb -------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <!---spacer--->
        <TD COLSPAN="2">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="5" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <!---spacer--->
        <TD WIDTH="10">
            <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0"></TD>
        <TD CLASS="cookieCrumb">
            <A HREF="hardware_supplies.cfm?t=1" CLASS="cookieCrumb">Home</A>&nbsp;&nbsp;>&nbsp;            
            <CFOUTPUT>#cookieCrumb#</CFOUTPUT></TD> 	
    </TR>
    <TR>
        <!---spacer--->
        <TD COLSPAN="2">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"></TD>
    </TR>
</TABLE>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <!---spacer--->
    <TR>
    	<TD HEIGHT="8" COLSPAN="2">
            </TD>
        <TD CLASS="rightLine" WIDTH="1" ROWSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    
    <!---body------------------------------------------------------------------>
    <TR>
        <TD WIDTH="20">
            <IMG SRC="images/blankRed.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    	<TD WIDTH="749">
            <SPAN CLASS="header"><CFOUTPUT>#header#</CFOUTPUT></SPAN><BR><BR>
            
                <CFINCLUDE TEMPLATE="#include#"></TD>
    </TR>
    <TR>
        <TD COLSPAN="2">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="10" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <TD CLASS="rightLine" WIDTH="1" COLSPAN="2">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
</TABLE>
<CFINCLUDE TEMPLATE="footer.inc">

<SCRIPT LANGUAGE="JavaScript1.2" SRC="HM_Loader.js" TYPE='text/javascript'></SCRIPT>
</BODY>
</HTML>

<CFIF debug>
<CFDUMP VAR="#SESSION#" LABEL="session variable">
<CFDUMP VAR="#FORM#" LABEL="the form">
((<CFDUMP VAR="#thisTemplate#" LABEL="thisTemplate">))</CFIF>
