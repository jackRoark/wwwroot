<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<BODY style="font-family:verdana;font-size:11px;">



How about something like this using REFind?

You can always use arrayLen on the returned POS member to see how many matches
were found (if any).

Cheers



<cffunction name="findAll" type="public" output="no" returnType="struct">
<!--- Begin parameter list --->
<cfargument name="stringToSearch" type="string" required="yes">
<cfargument name="valueToFind" type="string" required="yes">
<!--- End parameter list --->

<!--- Create the return structure --->
<cfset foundItems = structNew()>
<cfset dummy = structInsert (foundItems, "LEN", arrayNew(1))>
<cfset dummy = structInsert (foundItems, "POS", arrayNew(1))>

<cfset startPos = 1>
<cfloop condition = "startPos gt 0">
    <cfset tempResult = REFind (valueToFind, stringToSearch, startPos,"true")>
    <cfif tempResult.pos[1] is not 0>
    <cfset dummy = arrayAppend (foundItems.LEN, tempResult.LEN)>
    <cfset dummy = arrayAppend (foundItems.POS, tempResult.POS)>
    <cfset startPos = tempResult.pos[1] + tempResult.len[1] + 1>
    <cfelse>
    <cfset startPos = 0>
    </cfif>
</cfloop>

<cfreturn foundItems>
</cffunction>

<!--- Find something useless to test --->
<cfset theString="You can always use arrayLen on the returned POS member to see how many matches">
                  123456789|123456789|123456789|123456789|123456789|123456789|123456789|123456789|
<cfset findMe = " ">
<cfset results = findAll (theString, findMe)>
<cfdump var="#results#">