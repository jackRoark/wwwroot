<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<h3>cfthrow Example</h3>
<!--- Open a cftry block. --->
<cftry>
<!--- Define a condition upon which to throw the error. --->
<cfif NOT IsDefined("URL.myID")>
    <!--- throw the error --->
    <cfthrow message = "ID is not defined">
</cfif>
<!--- Perform the error catch. --->
<cfcatch type = "any">
<!--- Display your message. --->
    <h3>You've Thrown an <b>Error</b></h3>
<cfoutput>
    <!--- And the diagnostic feedback from the application server. --->
<p STYLE="color:pink">#cfcatch.message#</p>
    <p>The contents of the tag stack are:</p>
    <cfloop 
        index = i 
        from = 1 to = #ArrayLen(cfcatch.tagContext)#>
             <cfset sCurrent = #cfcatch.tagContext[i]#>
                 <HR>#i# #sCurrent["ID"]#<BR>
                (#sCurrent["LINE"]#,#sCurrent["COLUMN"]#)<BR>
                #sCurrent["TEMPLATE"]#<HR>
    </cfloop>
</cfoutput>
</cfcatch>
</cftry>

