<cfsetting showdebugoutput="false">


<!-- clear session -->
<cfif structKeyExists(url, "clear")>
    <cfset structClear(session)>
</cfif>
<!--- Capture incoming values --->
<cfparam name="url.thisAhole" default="">
<cfparam name="url.u" default="">
<cfparam name="session.ahole" default="(none)">

<cfoutput>
<h3>BEFORE UPDATE</h3><!--- ============================================ --->
Session.ahole = #session.ahole#<br>
URL.thisAhole = #url.thisAhole#<br>
URL.u (UPC)   = #url.u#<br>
Referer       = #cgi.http_referer#<br>
<hr>
</cfoutput>

<!--- Update session ONLY if a real name was selected --->
<cfif len(url.thisAhole) AND url.thisAhole NEQ "no_one">
    <cfset session.ahole = url.thisAhole>
    <cfset session.lastUpdate = "from onchange">
<cfelseif len(url.u)>
    <cfset session.lastUpdate = "from scanner return">
<cfelse>
    <cfset session.lastUpdate = "no update">
</cfif>

<cfoutput>
<h3>AFTER UPDATE</h3><!--- ============================================ --->
Session.ahole = #session.ahole#<br>
Last update = #session.lastUpdate#<br>
<hr>
</cfoutput>

<cfoutput>
<form>
<select name="select_ahole"
        onchange="location.href='admin_replenish__FIX.cfm?thisAhole=' + this.value">

    <option value="no_one">(tap here)</option>
    <option value="Eduardo" <cfif session.ahole EQ "Eduardo">selected</cfif>>Eduardo</option>
    <option value="Robert"  <cfif session.ahole EQ "Robert">selected</cfif>>Robert</option>
</select>
</form>

<a href="admin_replenish__FIX.cfm?u=123456789012">START (simulate scan)</a><BR><BR><BR>
<a href="admin_replenish__FIX.cfm?clear=1">CLEAR SESSION</a>
</cfoutput>
