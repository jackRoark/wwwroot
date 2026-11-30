<cfsetting showdebugoutput="false">

<!-- HOME LINK -->
<cfoutput>
<a href="admin_replenish__MINE.cfm"><strong>HOME</strong></a>
<hr>
</cfoutput>

<!-- CLEAR SESSION -->
<cfif structKeyExists(url, "clear")>
    <cfset structClear(session)>
</cfif>

<!-- PARAMS -->
<cfparam name="session.ahole" default="no_one">
<cfparam name="url.thisAhole" default="">
<cfparam name="url.u" default="">
<cfparam name="session.lastUpdate" default="(none)">

<BODY bgcolor="wheat">
<!-- PRINT RAW INPUT -->
<cfoutput>
<h3>RAW INPUT</h3>
session.ahole (incoming) = #session.ahole#<br>
url.thisAhole            = #url.thisAhole#<br>
url.u                    = #url.u#<br>
referer                  = #cgi.http_referer#<br>
<hr>
</cfoutput>

<!-- MIMIC YOUR ORIGINAL SESSION SET -->
<cfif isDefined("url.thisAhole")>
    <cfset session.ahole = url.thisAhole>
    <cfset session.lastUpdate = "session set from URL.thisAhole">
</cfif>

<!-- PRINT AFTER SESSION SET -->
<cfoutput>
<h3>AFTER SESSION SET</h3>
session.ahole = #session.ahole#<br>
session.lastUpdate = #session.lastUpdate#<br>
<hr>
</cfoutput>

<!-- FAULTY BRANCH -->
<cfset branchCondition =
    (session.ahole EQ "no_one")
 OR (session.ahole EQ "no one")
 OR isDefined("url.thisAhole")
>

<cfoutput>
<h3>FAULTY BRANCH CHECK</h3>
(session.ahole EQ "no_one") = #session.ahole EQ "no_one"#<br>
(session.ahole EQ "no one") = #session.ahole EQ "no one"#<br>
isDefined("url.thisAhole") = #isDefined("url.thisAhole")#<br>
<br>
FINAL CONDITION = #branchCondition#<br>
<hr>
</cfoutput>

<!-- IF TRUE: SHOW NAME SELECT + EXIT -->
<cfif branchCondition>
    <cfoutput>
    <h3>SELECT YOUR NAME (FAULTY BRANCH)</h3>

    <form>
    <select name="select_ahole"
            onchange="location.href='admin_replenish__MINE.cfm?thisAhole=' + this.value">

        <option value="no_one">(tap here)</option>
        <option value="Eduardo" <cfif session.ahole EQ "Eduardo">selected</cfif>>Eduardo</option>
        <option value="Robert"  <cfif session.ahole EQ "Robert">selected</cfif>>Robert</option>
    </select>
    </form>

    <br>
    <a href="admin_replenish__MINE.cfm?u=123456789012">START (simulate scan)</a><br><br>
    <a href="admin_replenish__MINE.cfm?clear=1">CLEAR SESSION</a>
    </cfoutput>

    <cfexit>
</cfif>

<!-- ELSE: SHOW START AREA -->
<cfoutput>
<h3>START AREA (FAULTY BRANCH SKIPPED)</h3>
session.ahole = #session.ahole#<br>
url.u = #url.u#<br>
<hr>

<a href="admin_replenish__MINE.cfm?u=123456789012">START (simulate scan)</a><br><br>
<a href="admin_replenish__MINE.cfm?clear=1">CLEAR SESSION</a>
</cfoutput>
