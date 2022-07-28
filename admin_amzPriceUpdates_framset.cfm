<!--- ==========================================================================

Template:           admin_amzPriceUpdates_framset.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/27/2005 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF NOT IsDefined("SESSION.employee")>
    <CFSET SESSION.isLoggedIn = false>
    <CFSET SESSION.employee = "none">
</CFIF>

<script language="JavaScript">
if (self != top) {
    if (document.images)
        top.location.replace(window.location.href);
    else
        top.location.href = window.location.href;
}
</script>

<CFIF SESSION.isLoggedIn IS true OR CGI.REMOTE_ADDR EQ application.IP_2528massAve>
    <!---for mam to get into notPublic pages--->
    <CFIF CGI.REMOTE_ADDR NEQ application.IP_2528massAve>
        <CFSET application.mamsIP = CGI.REMOTE_ADDR>
    </CFIF>    
    <TITLE>BHS - Price Changes</TITLE>
    <FRAMESET  COLS="*,750">
        <FRAMESET  ROWS="600,*">
            <FRAME NAME="frame_top" SRC="admin_amzPriceUpdates_topHome.cfm" MARGINWIDTH="5" MARGINHEIGHT="5" SCROLLING="auto" FRAMEBORDER="0">
            <FRAME NAME="frame_bottom" SRC="admin_amzPriceUpdates_bottom.cfm" MARGINWIDTH="5" MARGINHEIGHT="5" SCROLLING="auto" FRAMEBORDER="0">
        </FRAMESET>
        <FRAME NAME="frame_right" SRC="http://sellercentral.amazon.com/gp/ezdpc-gui/inventory-status/status.html" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
    </FRAMESET>
<CFELSE>


            <CFPARAM Name="textUserName" Default="">
            <CFPARAM Name="textPassword" Default="">
            <CFPARAM Name="infoString" Default="`">
            <STYLE TYPE="text/css">
                .left {text-align:left;font-size:11px}
                .right {text-align:right}
                .main {text-align:center;font-size:11px;color:navy}
                .warning {text-align: center; font-size: 12px; font-weight: bold; color: red}
                BODY{font-family:tahoma;font-size:11px}
            </STYLE>
            <BODY BGCOLOR="white" ONLOAD="document.formLogin.textUserName.focus()">
		    <FORM NAME="formLogin" METHOD="post">
		        <FIELDSET Style="padding:5px; width:250; position:relative">
		            <LEGEND>Login</LEGEND><br>
		
		            <LABEL>
		                <INPUT TYPE="text" Name="textUserName" CLASS="formElements">
		                User Name
		            </LABEL>
		            <BR>
		            <LABEL>
		                <INPUT TYPE="password" Name="textPassword" CLASS="formElements">
		                Password
		            </LABEL>
		            <BR>
		
		            <INPUT TYPE="submit" NAME="btnSubmit" VALUE="Submit" Style="position:relative; top:2;">
		        </FIELDSET>
		        </SPAN>
		    </FORM>
                    
            <CFIF textUserName NEQ "alex" AND textUserName NEQ "Xric" AND textUserName NEQ "gloria">
                <CFSET infoString = "Invalid username.">
            <CFELSEIF textPassword NEQ "9053" AND textPassword NEQ "0909" AND textPassword NEQ "kuki3341">
                    <CFSET infoString = "Invalid password.">
            <CFELSE>
                <CFSET SESSION.isLoggedIn = true>
                <CFSET SESSION.employee = textUserName>
                <CFLOCATION URL="admin_amzPriceUpdates_framset.cfm" ADDTOKEN="No">
            </CFIF>

        <CFIF IsDefined("FORM.textUserName")>
            <SPAN CLASS="warning"><CFOUTPUT>#infoString#</CFOUTPUT></SPAN>
        </CFIF>
</CFIF>