<!--- ==========================================================================

   Template:    api_productGet.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    5/25/19 2:52P Saturday

Description:    I wanna see if my updates are working
                
                
                
                
      Notes:    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFPARAM NAME="FORM.inputName_basesku" TYPE="string" DEFAULT="AAA1ZHB606" MAXLENGTH="55">


<FORM method="post">
    <CFOUTPUT>
        <INPUT type="text" name="inputName_basesku" value="#FORM.inputName_basesku#" ONCLICK="this.select()" STYLE="WIDTH:300">
        <INPUT type="submit" name="engage" value="#thisTemplate#">
        <A HREF="#thisTemplate#">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>



<CFIF IsDefined("FORM.engage")>

    <CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm">
    <CFSET this_cfhttp_result = fn_apiRequest("productGet",  ""      , FORM.inputName_basesku)>
    <CFDUMP VAR="#this_cfhttp_result#" EXPAND="no">
    <CFDUMP VAR="#DeserializeJSON(this_cfhttp_result.FIleContent)#" EXPAND="yes">

<CFELSE>
    nothing submited yet, <CFOUTPUT>#thisTemplate#</CFOUTPUT>
</CFIF>