<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<h3>Ceiling Example</h3>

<cfoutput>
    <p>The ceiling of 39.99 is #ceiling(39.99-39.99*.3)#</p>
    <p>The ceiling of 3 is #ceiling(3)#</p>
    <p>The ceiling of 3.8 is #ceiling(3.8)#</p>
    <p>The ceiling of -4.2 is #ceiling(-4.2)#</p>
</cfoutput>
