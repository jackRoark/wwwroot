
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


<!--- set logged in user to a different sku --->
<CFSET sku = "7432">
<!--- 
<CFSET Evaluate("APPLICATION.#SESSION.personLoggedIn# = #sku#")> --->


<!--- clear sessions --->

<cfset StructClear(Session)> 

<CFSET APPLICATION.tillie = 7407687>