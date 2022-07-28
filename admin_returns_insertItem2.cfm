<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFPARAM NAME="FORM.radio_image" DEFAULT="0">
<CFPARAM NAME="FORM.radio_mfg" DEFAULT="0">
<CFPARAM NAME="FORM.radio_upc" DEFAULT="0">



<!---if form was submitted, insert ---><!--- 
<CFIF IsDefined("FORM.this_text_STK_NUM")> --->
<CFIF IsDefined("FORM.text_STK_NUM")>
    <CFQUERY name="i_returns" datasource="#application.bhs_inventory1#">
        INSERT tb_returnedItems(
            dt_dateReceived,
            vc_sku,
            in_qty,
            
            vc_shortDesc,
            sm_cost,
            vc_originalOrderNumber,
            
            vc_condition,
            vc_mfg,
            ch_upc,
            ch_location, 
            
            b_image, 
            b_mfg,
            b_upc
        )
        VALUES(        
            '#DateFormat(Now(),'m/d/yyyy')#',
            '#FORM.text_STK_NUM#',
            #FORM.text_DOM_QTY#,
                            
            '#FORM.text_description#',
            #FORM.text_EACH_COST#,
            '#FORM.text_oon#',
            
            '#FORM.text_condition#',
            '#FORM.text_MFR_NUM#',
            '#FORM.text_UPC#',            
            '#FORM.radio_location#',
            
            '#FORM.hidden_radioUPC#',     
            '#FORM.hidden_radioMFG#',     
            '#FORM.hidden_radioUPC#'
        )
    </CFQUERY>
    <SPAN STYLE="font-family:tahoma;font-size:11px;font-weight:bold">&nbsp;&nbsp;&nbsp;Ready for next!</SPAN>

<CFELSE>
    <CFSCRIPT>
        this_text_STK_NUM       = "";
        this_text_DOM_QTY       = "";
        this_text_description   = "";
        this_text_EACH_COST     = "";
        this_text_oon           = "";
        this_text_condition     = "";
        this_text_MFR_NUM       = "";
        this_text_UPC           = "";
        this_hidden_id          = "";
    </CFSCRIPT>
    
    
    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#FORM.hidden_sku#'
    </CFQUERY>
    <!--- for discontinued items --->
    <CFIF q_detail.RecordCount IS 0>
        <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
            SELECT *
            FROM tb_detail_newDeleted
            WHERE stk_num = <CFQUERYPARAM VALUE="#FORM.hidden_sku#" CFSQLTYPE="CF_SQL_INT" MAXLENGTH="7">
        </CFQUERY>
    </CFIF>
    
    <CFIF FORM.radio_mfg IS "1">
        <CFSET this_text_MFR_NUM = "#q_detail.mfr_num#">
    </CFIF>
    <CFIF FORM.radio_upc IS "1">
        <CFSET this_text_upc = "#q_detail.upc#">
    </CFIF>
    <!--- 
    <CFIF FORM.radio_mfg IS "radio_mfgYes" AND FORM.radio_upc IS "radio_upcYes" AND FORM.radio_image IS "radio_imageYes">
        <CFSET this_text_upc = "#q_detail.upc#">
        <CFSET this_text_MFR_NUM = "#q_detail.mfr_num#">
    </CFIF> --->
    
    <CFSET this_text_description = '#Replace(Replace(q_detail.description,"'","''","ALL"),'"','""','ALL')#'>
    <CFSET this_text_STK_NUM = '#q_detail.stk_num#'>
    <CFSET this_text_oon = #FORM.hidden_oon#>
    <CFSET this_text_EACH_COST = '#q_detail.each_cost#'>
    
    
    
    <STYLE>BODY,TD,INPUT,LI{font-family:tahoma;font-size:11px}
        BODY{margin : 10 10 10 10}</STYLE>
    <B>Insert Item</B>
    <CFINCLUDE TEMPLATE="admin_returns_form.inc">
    <INPUT TYPE="Submit" value="Insert">
    </FORM>


</CFIF>