<!--- ==========================================================================

Template:           udf_buildOMtext.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               8/25/2004

Description:        pass in OM & OMtext, return phrase

Notes:              return phrase next to price
                    return explanatory unit text

=========================================================================== --->
<CFFUNCTION name="buildOMtext" returnType="struct" access="public">

    <CFARGUMENT name="arg_OM"     type="string" required="Yes">
    <CFARGUMENT name="arg_OMtext" type="string" required="no" DEFAULT="">

    <CFSET om     = Trim(ARGUMENTS.arg_OM)>
    <CFSET omText = titleCase(Trim(ARGUMENTS.arg_OMtext))>
    <CFSET OMtext = ReplaceNoCase(omText,"##","lb")>

    <CFSET phrase = StructNew()>

    <CFIF Left(omText, 2) IS "ea" OR Trim(omText) IS '' OR omText IS "bulk"><!---for when omText not in db--->
        <CFSET phrase.OMtext = "each">
        <CFSET phrase.label  = "Qty">
        <CFSET phrase.explantoryText  = "">
        <CFIF om GT 1>
            <CFSET phrase.OMtext = om & " each">
            <CFSET phrase.label = "Units">
            <CFSET phrase.explantoryText  = "(1 Unit = " & #ARGUMENTS.arg_OM#  & ")">
        </CFIF>
    <CFELSE>
        <CFSET phrase.OMtext = "#ReplaceNoCase(omText,"pr/","pair")#">
        <CFSET phrase.OMtext = "#ReplaceNoCase(omText,"as/","set/")#">
        <CFSET phrase.label  = "Qty">
        <CFSET phrase.explantoryText  = "">
        <CFIF #ARGUMENTS.arg_OM# GT 1><!--- #s not needed here! --->
            <CFSET phrase.OMtext = omText & " x " & om>
            <CFSET phrase.label = "Units">
            <CFSET phrase.explantoryText  = "(1 Unit = " & phrase.OMtext  & ")">
        </CFIF>
    </CFIF>

    <CFRETURN phrase>

</CFFUNCTION>