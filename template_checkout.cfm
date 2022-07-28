<!--- ==========================================================================

Template:           template_checkout.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyhardwaresupplies.com
Date:               2/13/2004

Description:        the template to use for the entire checkout process

Notes:              copied over from NP 9/04

=========================================================================== --->
<CFSETTING requestTimeOut = "60">
<CFINCLUDE TEMPLATE="superTop.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc"><!--- cleanFormat is in there --->

<!---set this here and in template_checkout.cfm to know where user is in checkout mode or yourAccount mode (to use for form actions, etc.--->
<CFIF IsDefined("URL.setPlanet")>
    <CFSET SESSION.planet = "template_checkout.cfm">
</CFIF>

<CFPARAM NAME="step" DEFAULT="cart">
<CFPARAM NAME="thisOnload" DEFAULT="">
<CFPARAM NAME="errorMessage" DEFAULT="">
<CFINCLUDE TEMPLATE="errorMessages.inc">
<CFINCLUDE TEMPLATE="udf_makeTitleCase.inc">
<CFPARAM NAME="content" DEFAULT="">
<CFPARAM NAME="change"  DEFAULT="">
<CFPARAM NAME="thisTemplate"  DEFAULT="">

<!---get step from url param --->
<CFSWITCH EXPRESSION="#step#">
    <CFCASE VALUE="cart">
        <CFSET include      = "shoppingCart.inc">
        <CFSET header       = "View Cart">
        <CFSET cookieCrumb  = "<B>View Cart</B>">
    </CFCASE>
    <CFCASE VALUE="checkOut15">
        <CFSET include      = "checkout15.inc">
        <CFSET header       = "Checkout">
        <CFSET cookieCrumb  = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;<B>Checkout</B>">
        <CFSET thisOnload   = ""><!---form_checkout15.text_email2.focus()--->
    </CFCASE>
    <CFCASE VALUE="checkOut2">
        <!---keep user out if refreshes and had already completed this---><!---no, what for?
        <CFIF SESSION.ccnumber NEQ "">
            <CFLOCATION url="template_checkout.cfm?step=checkout3t&sessionFull2" ADDTOKEN="No">
        </CFIF>--->
        <CFSET include      = "checkOut2.inc">
        <CFSET header       = "Checkout">
        <CFSET cookieCrumb  = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;<B>Checkout</B>">
    </CFCASE>
    <CFCASE VALUE="checkOut3">
        <CFSET include                  = "checkOut3.inc">
        <CFSET header                   = "Confirm & Place Order">
        <CFSET header_notLoggedIn       = "Checkout">
        <CFSET header                   = IIf(IsDefined("SESSION.isLoggedIn"), DE(header), DE(header_notLoggedIn))>
        <CFSET cookieCrumb              = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;Checkout&nbsp;&nbsp;>&nbsp;&nbsp;<B>Confirm</B>">
        <CFSET cookieCrumb_notLoggedIn  = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;<B>Checkout</B>">
        <CFSET cookieCrumb              = IIf(IsDefined("SESSION.isLoggedIn"), DE(cookieCrumb_notLoggedIn), DE(cookieCrumb))>
        <CFSET content                  = "After you've verified that all the information you entered is correct, click on :">
    </CFCASE>
    <CFCASE VALUE="editOptionalInfo">
        <CFSET include                  = "co_editOptionalInfo.inc">
        <CFSET header                   = "Edit Optional Info">
        <CFSET cookieCrumb              = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;Checkout&nbsp;&nbsp;>&nbsp;&nbsp;<B>Edit Optional Info</B>">
        <CFSET content                  = "">
    </CFCASE>
    <CFCASE VALUE="checkOut4">
        <CFIF SESSION.ccnumber IS "">
            <CFLOCATION url="template_checkout.cfm?step=checkout3t&sessionExpired4" ADDTOKEN="No">
        </CFIF>
        <CFSET include      = "checkOut4.inc">
        <CFSET header       = "Verify Payment Information">
        <CFSET cookieCrumb  = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;Checkout&nbsp;&nbsp;>&nbsp;&nbsp;<B>Verify Payment Info</B>">
        <CFSET thisOnload   = "populate()">
    </CFCASE>
    <CFCASE VALUE="thankYou">
        <CFSET include      = "thankYou.inc">
        <CFSET header       = "Thank You for Your Order!">
        <CFSET cookieCrumb  = "View Cart&nbsp;&nbsp;>&nbsp;&nbsp;Checkout&nbsp;&nbsp;>&nbsp;&nbsp;Confirm&nbsp;&nbsp;>&nbsp;&nbsp;<B>Thank You!</B></SPAN>">
    </CFCASE>
    <CFCASE VALUE="forgotPassword">
        <CFSET include      = "forgotPassword.inc">
        <CFSET header       = "Forgot Password">
        <CFSET cookieCrumb  = "Checkout&nbsp;&nbsp;>&nbsp;&nbsp;<B>Forgot Password</B>">
    </CFCASE>
    <CFDEFAULTCASE>
        <CFLOCATION URL="template_checkout.cfm?checkout7432a" ADDTOKEN="No">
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

<!---------------------------------------------------------------------------->
<CFIF (step IS "cart") OR (step IS "forgotPassword")>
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
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="770">
    <!---spacer--->
    <TR>
    	<TD HEIGHT="8">
            </TD>
        <TD CLASS="rightLine" WIDTH="1" ROWSPAN="5">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
    
    <!---body------------------------------------------------------------------>
    <TR>
    	<TD>
            <IMG SRC="images/blank.gif" WIDTH="20" HEIGHT="1" ALT="" BORDER="0">
            <SPAN CLASS="header"><CFOUTPUT>#header#</CFOUTPUT></SPAN><BR><BR><BR>
            
            
                <CFINCLUDE TEMPLATE="#include#"></TD>
    </TR>
    <TR>
        <TD>
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="10" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <TD CLASS="rightLine" WIDTH="1">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
    </TR>
</TABLE>
<CFINCLUDE TEMPLATE="footer.inc">

<SCRIPT LANGUAGE="JavaScript1.2" SRC="HM_Loader.js" TYPE='text/javascript'></SCRIPT>

<!--- 
<CFSET revenue = this_orderSubtotal_retail - this_orderSubtotal_cost> --->
<!--- <CFIF SESSION.marketing IS "9" AND include IS "thankYou.inc">
    <script type="text/javascript">
    <!--
        /* NexTag ROI Optimizer Data */
        var id = '3527696';
        <CFOUTPUT>
            var rev = '#this_subTotal#';
            var order = '#this_invoiceNumber#';
        </CFOUTPUT>
    //-->
    </script>
    <script type="text/javascript" src="https://imgsrv.nextag.com/imagefiles/includes/roitrack.js"></script> 
</CFIF> --->

</BODY>
</HTML>

