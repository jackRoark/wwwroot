<!--- ==========================================================================

   Template:    api_operationsGet.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    8/18/19 3:25P Sunday

Description:    I wanna see if my updates are working
                
                
                
                
      Notes:    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFPARAM NAME="FORM.inputName_basesku" TYPE="string" DEFAULT="8f13695c-8f60-4189-a0fe-6290623bea55" MAXLENGTH="55">


<FORM method="post">
    <CFOUTPUT>
        <INPUT type="text" name="inputName_basesku" value="#FORM.inputName_basesku#" ONCLICK="this.select()" STYLE="WIDTH:300">
        <INPUT type="submit" name="engage" value="#thisTemplate#">
        <A HREF="#thisTemplate#">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>



<CFIF IsDefined("FORM.engage")>

    <CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm">
    <CFSET this_cfhttp_result = fn_apiRequest("operationGet",  "", FORM.inputName_basesku)>
    <CFDUMP VAR="#this_cfhttp_result#" EXPAND="yes">

    <!--- 
    was trying to do a cancel but didn't work

    <CFSCRIPT>  
        thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/operations/d9476f10-f1bc-48d0-afc3-32f2c4e83312/CANCELLED";
                                                                                     /*   /{operationId}/operationstatus   */
        thisMethodVerb            = "PATCH";
        thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk";
    </CFSCRIPT>
    <CFOUTPUT>#thisURI_ohneURLparameters#</CFOUTPUT>
    <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
            METHOD ="#thisMethodVerb#" timeout="3">
        <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
        <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
    </CFHTTP>
     --->


<CFELSE>
    nothing submited yet, <CFOUTPUT>#thisTemplate#</CFOUTPUT>
</CFIF>
