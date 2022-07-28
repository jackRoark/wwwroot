<!--- ==========================================================================

   Template:    ajax_updateImageStatus.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    9/19/19 5:50A Thursday 

Description:    update db from admin_imageCompareSelect.cfm
                
      Notes:    pass in sku and imageStatus (or whatever two variables you want to pass)

                0           gotta find (acenet doesn't have)
                z           gotta pick default (all set for now but if there's more than one...)
                u           gotta update (there's a mismatch, hack acenet)
                [a-n]|[1-5] default
                x           mark for deletion

                one of bhs says "ace" = tb_saysAce
                ace has bigger        = u 
                bhs has older         = u
                mismatch              = u
                perfect match         = z
                ace has none = 0
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())><!--- 
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE> --->
<CFSETTING requestTimeOut = "25200">

<CFSET message = "no message">

<CFIF FORM.thisStatus EQ "u" OR
      FORM.thisStatus EQ "z" OR
      FORM.thisStatus EQ "x">
    <CFSET thisSKU = '#FORM.thisSKU#'>
    <CFQUERY NAME="u_tb2" DATASOURCE="#application.bhs_inventory1#" RESULT="result_query">
        UPDATE 
            tb_detail2
        SET 
            ch_imageDefault   = '#FORM.thisStatus#',
            dt_updatedAdmin20 = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
        WHERE 
            vc_AceStockNumber = '#thisSKU#'
    </CFQUERY>
    <CFSET message = thisSKU & " updated in tb2 with " & FORM.thisStatus>
</CFIF>    

<CFIF FORM.thisStatus EQ "saysAce">
    <!--- name is coming in instead of sku, so gotta extract sku from name for update --->
    <CFSET thisName = '#FORM.thisSKU#'>
    <CFSET thisSKU  = ReReplace(FORM.thisSKU, "[a-z0-9]\.jpg", "")>
    <CFQUERY NAME="u_tb2" DATASOURCE="#application.bhs_inventory1#" RESULT="result_query">
        INSERT INTO tb_saysAce(
            vc_name, 
            dt_dateUpdated
        )VALUES(
            '#thisName#',
            <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
        )
        -- updates with z first, then instead of "done", you can click "mismatch" afterwards
        UPDATE 
            tb_detail2
        SET 
            ch_imageDefault   = 'z',
            dt_updatedAdmin20 = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
        WHERE 
            -- convert name to sku
            vc_AceStockNumber = '#thisSKU#'--LEFT('#thisName#', PATINDEX('%[a-n]%', '#thisName#' ) - 1 )
    </CFQUERY>
    <CFSET message = thisSKU & " inserted in tbsa and updated in tb2 with z">

</CFIF>

<CFIF result_query.RecordCount EQ 0>
    ERROR on <CFOUTPUT>#FORM.thisStatus#</CFOUTPUT>! tell Tony!
<CFELSE>
    <CFOUTPUT>
        <SPAN style="color:darkgreen">#message#</SPAN> 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <B>go back to <A HREF=?sku=#thisSKU#&deleteFrom__tb_saysAce>#thisSKU#</A></B>
    </CFOUTPUT>
</CFIF>    
