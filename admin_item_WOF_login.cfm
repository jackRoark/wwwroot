<!--- ==========================================================================

Template:       admin_item_WOF_login.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com.com
Date:           May 9, 2011

Description:

Notes:

===========================================================================

<CFIF CGI.REMOTE_ADDR NEQ "71.229.98.160">
    <CFIF SESSION.papLoggedIn EQ false>
        <CFLOCATION url="admin_item_WOF_login.cfm" addtoken="no">
    </CFIF>
</CFIF> --->

<TITLe>WOF - Login</TITLE>
    <SCRIPT>
        self.resizeTo(614,1010);
        self.moveTo(0,0);
        if (navigator.appName=="Netscape"){
            alert("You should use Internet Explorer instead of this browser for WOF.")
        }
    </SCRIPT>
<CFIF IsDefined("FORM.username")>
    <CFIF FORM.username EQ "tony2@opahardware.com" AND FORM.password EQ "3270">
        <CFSET SESSION.papLoggedIn = true>
        <CFLOCATION url="admin_item_WOF_frameset.cfm" addtoken="no">
    </CFIF>
<CFELSE>
    <CFIF SESSION.papLoggedIn EQ false>
        <CFOUTPUT>
            Sign in for WOF:
            <form action="http://#cgi.server_name##cgi.script_name#" method="post">
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Email: <input type="text" name="username"><BR>
            Password: <input type="password" name="password"><BR>
            <input type="submit" value="login" name="submit">
            </form>
        </CFOUTPUT>
    <CFELSE>
        <CFLOCATION url="admin_item_WOF_frameset.cfm" addtoken="no">
    </CFIF>
</CFIF>