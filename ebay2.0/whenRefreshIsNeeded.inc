<!--- ==========================================================================

   Template:    confirmAuthorization.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    3/21/18 6:08A Wednesday

Description:    placed under each CFHTTP tag, this include will refresh the auth 
                token and rewrite the text file IF an error or warning is returned
                in the chttp's file content's json; then it will reload
                
      Notes:    
                    
=========================================================================== --->
    <CFSET var_jsonReceived = CFHTTP.FileContent>
    <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>


    <CFDUMP VAR="#var_jsonReceived#" expand = "yes">
    <CFDUMP VAR="#jsonDeserialized#" expand = "yes">

   <!---  errors yes: --------------------------------------------- --->
    <CFIF     IsDefined("jsonDeserialized.errors")>
        <B>"errors"</B> found:<CFOUTPUT>#jsonDeserialized.errors#</CFOUTPUT>
    <CFELSEIF IsDefined("jsonDeserialized.warnings")>
        <B>"warnings"</B> found:<CFOUTPUT>#jsonDeserialized.warnings#</CFOUTPUT>
    <CFELSEIF IsDefined("jsonDeserialized.error")>
        <B>"error"</B> found:<CFOUTPUT>#jsonDeserialized.error#</CFOUTPUT>
    <CFELSEIF IsDefined("jsonDeserialized.warning")>
        <B>"warning"</B> found:<CFOUTPUT>#jsonDeserialized.warning#</CFOUTPUT>
    <!--- errors no: --------------------------------------------- --->
    <CFELSE>
        allow to proceed
    </CFIF>    


run refresh template inc? or send to 3_refreshAuthToken.cfm?
write the new token
refresh this page cflocatoin

<CFSET templateNeedingNewAuthToken = "http://casequantitydiscount.com" & CGI.SCRIPT_NAME>