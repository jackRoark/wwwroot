<!--- ==========================================================================

Template:           admin_paypal.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               3/17/2008  

Description:        mam's admin for transfering from paypal to my bank  

Notes:              (from admin_loadEbayOrders.cfm)
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<HEAD>
    <TITLE>PAYPAL</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>
        BODY{background-color:Cornflowerblue}
        TD{vertical-align:top;padding:5;white-space: nowrap}
        INPUT{font-family:tahoma;font-size:11px}
    </STYLE>
    <SCRIPT>
        self.resizeTo(500,800);
        self.moveTo(0,0);
    </SCRIPT>
</HEAD>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
    <TR>
    	<TD CLASS="header">
            PayPal Transfer & Download (PAYPAL)</TD>
    <TR>
    	<TD>
            This admin transfers money from PayPal to the BHS account.<BR><BR></TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 1.) Log in to PayPal</B><br>
            a.) Open Google Chrome from the Start menu and move it to the <BR>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;right of this window.<BR>
            b.) Drag this link into a new tab in Google Chrome: <A HREF="https://www.paypal.com/us/cgi-bin/webscr?cmd=_account">PayPal</A><BR>
            c.) Click the "Log in" button.</TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 2.) - Make the Withdrawal</B><br>
            a.) Click on "Transfer to Bank Account" which is under "Withdraw".<BR>
            b.) Copy the amount next to "From this balance:"<BR>
            c.) Paste it in the box next to "Amount:"<BR>
            <!--- d.) <IMG SRC="http://www.fish.state.pa.us/images/new.gif" ALT="" BORDER="0"> ---><!--- Select "ING Direct Checking (Confirmed) xxxxxx4511" next to "To:"<BR> --->
            d.) Click the "Continue" button.<BR></TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 3.) - Review your bank transfer information</B><BR>
            a.) Confirm amount is correct, then click the "Submit" button.<BR> 
            b.) Make sure it says "Your Request is Being Processed".<BR> 
            c.) Click "View the details of this request".</TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 4.) - Record details</B><BR>
            a.) Drag this link into a new tab of Google Chrome: <A HREF="https://docs.google.com/document/d/1uvTW5PzKEiRvn9k9Tqw4TiUAORhb841ksi8k3voBq7c/edit">paypalTransfers_2014</A>.<BR> 
            b.) Hit Ctrl-M to enter date/time, then copy and paste the<br />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"Unique Transaction ID" and the amount.<BR>
            c.) IM Tony the entire line you entered today.<BR>
            d.) Close IM and the two paypal tabs.<BR>
            e.) Close this window.</TD>
    </TR>
</TABLE>













