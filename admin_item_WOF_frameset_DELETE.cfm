<!--- ==========================================================================

Template:           admin_item.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:

Description:

Notes:

=========================================================================== --->
<!---
<CFINCLUDE TEMPLATE="notPublic.inc"> --->

<!---
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF NOT IsDefined("SESSION.papLoggedIn")>
    <CFSET SESSION.papLoggedIn = false>
</CFIF>
<CFIF CGI.REMOTE_ADDR NEQ "71.229.98.160">
    <CFIF SESSION.papLoggedIn EQ false>
        <CFLOCATION url="admin_item_WOF_login.cfm" addtoken="no">
    </CFIF>
</CFIF> --->

<TITLe>WOF</TITLE>
    <SCRIPT>
        self.resizeTo(614,1010);
        self.moveTo(0,0);/*
		if (navigator.appName=="Netscape"){
		    alert("You should use Internet Explorer instead of this browser for WOF.")
		}*/
    </SCRIPT>
<FRAMESET ROWS="260,*">
    <FRAME NAME="frame_top"    ID="frame_top"    SRC="admin_item_WOF_top.cfm"    MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="1">
    <FRAME NAME="frame_bottom" ID="frame_bottom" SRC="admin_item_WOF_bottom.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
</FRAMESET>