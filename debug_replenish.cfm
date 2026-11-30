<!--- debug_replenish.cfm - drop this alongside admin_replenish.cfm, point ZXing here instead --->
<CFPARAM NAME="SESSION.ahole"   DEFAULT="no_one">
<CFPARAM NAME="SESSION.hitCount" DEFAULT="0">

<!--- increment visit counter so we can tell 1st return from 2nd --->
<CFSET SESSION.hitCount = SESSION.hitCount + 1>

<!--- log CGI clues to logs/debug_replenish.log ---><!--- 
<CFLOG FILE="debug_replenish"
       TEXT="#Now()# | HIT #SESSION.hitCount# | ahole=#SESSION.ahole# | u=#URL.u ?: 'none'# |
        COOKIE=#CGI.HTTP_COOKIE# | REFERER=#CGI.HTTP_REFERER# | UA=#CGI.HTTP_USER_AGENT#"> --->
<!--- log CGI clues to same dir as this file ---><!--- 
<CFFILE ACTION="APPEND"
        FILE="C:\ColdFusion\cfusion\wwwroot\debug_replenish.log"
        OUTPUT="#Now()# | COOKIE=#CGI.HTTP_COOKIE# | HIT #SESSION.hitCount# | ahole=#SESSION.ahole# | 
        u=#URL.u ?: 'none'# | REFERER=#CGI.HTTP_REFERER# | UA=#CGI.HTTP_USER_AGENT#"> --->
<CFFILE ACTION="APPEND"
        FILE="C:\ColdFusion\cfusion\wwwroot\debug_replenish.log"
        OUTPUT="#Now()# | CFID=#Cookie.CFID ?: 'none'# | CFTOKEN=#Cookie.CFTOKEN ?: 'none'# | JSESSIONID=#Cookie.JSESSIONID ?: 'none'# | HIT #SESSION.hitCount# | ahole=#SESSION.ahole# | u=#URL.u ?: 'none'# | REFERER=#CGI.HTTP_REFERER# | UA=#CGI.HTTP_USER_AGENT#">        
<!--- same session-set logic as the real page --->
<CFIF IsDefined("URL.thisAhole")>
    <CFSET SESSION.ahole = URL.thisAhole>
</CFIF>

<HTML>
<HEAD><TITLE>ZXing Debug</TITLE></HEAD>
<STYLE>
    body  { font-family: monospace; font-size: 28px; padding: 20px; }
    table { border-collapse: collapse; width: 100%; }
    th,td { border: 1px solid #999; padding: 10px; text-align: left; }
    th    { background: #ddd; }
    .hit1 { background: #ffe0e0; }
    .hit2 { background: #e0ffe0; }
    .hitn { background: #e0e8ff; }
</STYLE>
<BODY>
<CFOUTPUT>

<H2>
    ZXing Return #SESSION.hitCount#
    <CFIF SESSION.hitCount EQ 1>&##x1F534; (first)</CFIF>
    <CFIF SESSION.hitCount EQ 2>&##x1F7E2; (second)</CFIF>
</H2>

<TABLE>
    <TR><TH colspan="2">SESSION</TH></TR>
    <TR <CFIF SESSION.hitCount EQ 1>CLASS="hit1"<CFELSEIF SESSION.hitCount EQ 2>CLASS="hit2"<CFELSE>CLASS="hitn"</CFIF>>
        <TD>SESSION.ahole</TD>
        <TD><STRONG>#SESSION.ahole#</STRONG></TD>
    </TR>
    <TR>
        <TD>SESSION.hitCount</TD>
        <TD>#SESSION.hitCount#</TD>
    </TR>
    <!--- dump all session keys --->
    <CFLOOP COLLECTION="#SESSION#" ITEM="sKey">
        <CFIF sKey NEQ "ahole" AND sKey NEQ "hitCount">
        <TR>
            <TD>SESSION.#sKey#</TD>
            <TD>#SESSION[sKey]#</TD>
        </TR>
        </CFIF>
    </CFLOOP>

    <TR><TH colspan="2">URL params on this request</TH></TR>
    <CFIF StructIsEmpty(URL)>
        <TR><TD colspan="2"><EM>(none)</EM></TD></TR>
    <CFELSE>
        <CFLOOP COLLECTION="#URL#" ITEM="uKey">
        <TR>
            <TD>URL.#uKey#</TD>
            <TD>#URL[uKey]#</TD>
        </TR>
        </CFLOOP>
    </CFIF>

    <TR><TH colspan="2">CGI (session / cookie clues)</TH></TR>
    <TR><TD>CGI.HTTP_COOKIE</TD>     <TD>#CGI.HTTP_COOKIE#</TD></TR>
    <TR><TD>CGI.HTTP_REFERER</TD>    <TD>#CGI.HTTP_REFERER#</TD></TR>
    <TR><TD>CGI.REMOTE_ADDR</TD>     <TD>#CGI.REMOTE_ADDR#</TD></TR>
    <TR><TD>CGI.HTTP_USER_AGENT</TD> <TD>#CGI.HTTP_USER_AGENT#</TD></TR>
</TABLE>

<BR>
<!--- Links to simulate the flow --->
<A HREF="?thisAhole=Eduardo" style="font-size:28px">[ Pick "Eduardo" (simulate name select) ]</A><BR><BR>
<A HREF="debug_replenish.cfm?u=123456789012" style="font-size:28px">[ START (launch ZXing, return here) ]</A><BR><BR>
        <A href="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fdebug_replenish.cfm%3Fu%3D%7BCODE%7D" class=link>zxing debug</a><BR>
<A HREF="?resetCount=1" style="font-size:28px">[ Reset hit counter ]</A>

<CFIF IsDefined("URL.resetCount")>
    <CFSET SESSION.hitCount = 0>
    <CFSET SESSION.ahole    = "no_one">
    <CFLOCATION URL="debug_replenish.cfm">
</CFIF>

</CFOUTPUT>
</BODY>
</HTML>
