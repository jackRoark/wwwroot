<!--- ==========================================================================

Template:       admin_WOF_ajax_insertUpdate.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 8/29/16 10:05A Monday
n
Description:    update opaRetail & min and QOO asynchronosly

Notes:          still need to do validation 

=========================================================================== --->
<CFIF IsDefined("FORM.json_opaRetail")>
    <!--- boss oparetail, min----- --->
    <CFQUERY NAME="u_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET vc_opaRetail     = <cfqueryparam value="#FORM.json_opaRetail#" cfsqltype="cf_sql_varchar">,
            vc_min           = '#FORM.json_min#'
        WHERE pk_orderLineID = #FORM.json_pk#
    </CFQUERY><!--- 
<!---     <CFDUMP VAR="#FORM.json_opaRetail#"> --->
    <CFDUMP VAR="#FORM.json_min#">
    <CFDUMP VAR="#FORM.json_pk#"> --->
    <CFEXIT>
<CFELSEIF IsDefined("FORM.json_QOO")>
    <!--- boss enters qty------------ --->
    <CFQUERY NAME="u_WOF" DATASOURCE="#application.bhsOrderInfo1#"<!---  RESULT="result__u_WOF" --->>
        UPDATE tb_opaWOF 
        -- SET in_qty     = '#Trim(FORM.json_QOO)#'
        SET in_qty = 
                    CASE 
                    WHEN LEN('#FORM.json_QOO#') = 0 THEN NULL 
                    ELSE CAST('#FORM.json_QOO#' AS INT) 
                    END
        WHERE pk_orderLineID = #FORM.json_pk#
    </CFQUERY><!--- 
    <CFDUMP VAR="#result__u_WOF#"> --->
    <CFEXIT>
<CFELSE>

    EWRROR

</CFIF>        