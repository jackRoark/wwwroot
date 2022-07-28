<!----------------------------------- KILLCOOKIE.CFM --------------------------------------------------

TEMPLATE:   Killcookie.cfm

DESCRIPTION: Used for debugging and whatnot.   lists all the cookies that have been set, and lets
			you delete them.  it also lets you add a cookie if you want..

AUTHORS:    TeA Curran

--------------------------------------------------------------------------------------------------------->

<CFSET listcookies = "">

<HTMl><BODY BGCOLOR="#FFFFFF">

<FONT SIZE=+1><B>KillCookie.cfm</B></FONT><BR>
<B>The Most Boring Admin Page ever.</B><BR><BR>
<!---
current cookie: customerID: [<CFOUTPUT>#Decrypt(cookie.customerID, cartKey)#</CFOUTPUT>]--->

<!--- were we fed a list of cookies to delete? --->
<CFIF IsDefined("Cookielist")>
	<B>The Following Cookies were killed</B><BR>
	<CFLOOP Index="listitem" FROM=1 TO=#ListLen(CookieList)#>
		<CFSET name=ListGetAt(cookielist,listitem)>
		<CFCOOKIE Name="#name#" Value="0" EXPIRES="NOW">
		<CFOUTPUT>
			&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;#name#<BR>
		</CFOUTPUT>
	</CFLOOP>
	<BR>
<CFELSE>
	<CFSET CookieList = "">
</CFIF>

<!--- were we fed any cookie info to create a new cookie? --->
<CFIF IsDefined("AddCookieName") AND IsDefined("AddCookieValue") AND IsDefined("AddCookieExpire")>
	<CFCOOKIE Name="#AddCookieName#" Value="#AddCookieValue#" EXPIRES="#AddCookieExpire#">
	<CFOUTPUT>
		<B>The Cookie "#AddCookieName#" was added.</B><BR>
	</CFOUTPUT>
	<CFSET #CookieValue# = #AddCookieName# & "=" & #AddCookieValue#>
	<CFSET listcookies = ListAppend(listcookies, CookieValue)>
</CFIF>


<B>These are the cookies that currently exist</B><BR>

<CFIF IsDefined("CGI.HTTP_COOKIE")>

	<!--- replace all semi colins with commas to make listing easier --->
	<CFSET #CGICOOKIES# = ReReplace(CGI.HTTP_COOKIE, ";", ",", "ALL")>
	<!--- tack the cookies we got from the cgi onto the cookielist --->
	<CFSET listcookies = ListAppend(listcookies, CGICOOKIES)>

	<CFSET cookiefound = FALSE>

	<FORM METHOD="Post">
	<CFSET #lenlistcookies# = ListLen(listcookies)>
	<CFLOOP INDEX="cookieloop" FROM=1 TO=#LenListCookies#>
		<!--- this is the full cookie and its value --->
		<CFSET #thiscookie# = Trim(ListGetAt(listcookies, #cookieloop#))>
		<!--- this is just the cookie name --->
		<CFSET #CookieName# = Trim(SpanExcluding(thiscookie, "="))>
		<!--- dont display this cookie if its one were deleting --->
		<CFIF NOT ListFindNoCase(cookielist, cookiename)>
			<CFSET #cookiefound# = TRUE>
			<CFOUTPUT>
				&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT TYPE="checkbox" Name="CookieList" Value="#CookieName#">#thiscookie#<BR>
			</CFOUTPUT>
		</CFIF>

	</CFLOOP>
	<CFIF cookiefound IS TRUE>
		<INPUT TYPE="Submit" Value="Kill Selected Cookies">
	<CFELSE>
		<B>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;There are currently no cookies set</B><BR>
	</CFIF>

	</FORM>
<CFELSE>
	<B>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;There are currently no cookies set</B><BR>
</CFIF>

<FORM METHOD="POST">

<B>Add A Cookie</B><BR>
&nbsp;&nbsp;&nbsp;&nbsp;Cookie Name:&nbsp;&nbsp;<INPUT TYPE="text" Name="AddCookieName"><BR>
&nbsp;&nbsp;&nbsp;&nbsp;Cookie Value:&nbsp;&nbsp;<INPUT TYPE="text" Name="AddCookieValue"><BR>
&nbsp;&nbsp;&nbsp;&nbsp;Cookie Expire:&nbsp;<INPUT TYPE="text" Name="AddCookieExpire"><BR>
<INPUT TYPE="submit" VALUE="Add This Cookie">
</FORM>


<BLOCKQUOTE>
	<B>Useage</B>
	In the url or through a form you must pass an attribute called CookieList.   This is simply a
	list of all the cookies you wish to delete.  Or use the form above to select what cookies you wish
	to kill
</BLOCKQUOTE>

</HTML>