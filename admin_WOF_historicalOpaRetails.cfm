<!--- ==========================================================================

Template:       admin_WOF_ historicalOpaRetails.cfm
Author:         Tony Bilbao (tbilbao@gmail.com) 
Site:           wof.aceopa.com
Date:           9/10/23 2:21P Sunday

Description:    get historical opaRetails to display on wof top and line on 
                bottom.

Notes:          from D:\_\gitRepos\sqlCode\opa\wof.v.2.0\historicalOpaRetails.sql

=========================================================================== --->
<!--- <CFIF IsDefined("FORM.json_opaRetail")>
    <CFQUERY NAME="u_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET vc_opaRetail     = '#FORM.json_opaRetail#',
            vc_min           = '#FORM.json_min#'
        WHERE pk_orderLineID = #FORM.json_pk#
    </CFQUERY>
    <CFDUMP VAR="#FORM.json_opaRetail#">
    <CFDUMP VAR="#FORM.json_min#">
    <CFDUMP VAR="#FORM.json_pk#">
    <CFEXIT>
<CFELSEIF IsDefined("FORM.json_QOO")>
    <!--- boss enters qty------------ --->
    <CFQUERY NAME="u_WOF" DATASOURCE="#application.bhsOrderInfo1#"<!---  RESULT="result__u_WOF" --->>
        UPDATE tb_opaWOF
        SET in_qty     = #Trim(FORM.json_QOO)#
        WHERE pk_orderLineID = #FORM.json_pk#
    </CFQUERY>
    <CFDUMP VAR="#result__u_WOF#">
    <CFEXIT>
<CFELSE>

    EWRROR

</CFIF>         --->


<STYLE>
    BODY{font-family:tahoma;font-size:11px;}
</STYLE>
24.99/11.54 (12/2018)