<!--- ==========================================================================

Template:           admin_udpateCanceledNew.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/20/2005 

Description:        
                    

Notes:              
                        
=========================================================================== --->
<TITLE>udpate canceledNew</TITLE>
<CFINCLUDE TEMPLATE="notPublic.inc">
Update Single SKU<BR>
(only for SKUs that are not live and already in CN)
<CFIF IsDefined("FORM.text_aceNumber")>
    <CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">         
        UPDATE tb_canceledNew_admin
        SET dt_dateUpdated = #CreateODBCDateTime(Now())#, 
            ch_status = '#FORM.select_status#',
            vc_reasonDeleted = '#FORM.text_reason#'
        WHERE in_aceNumber = #Trim(FORM.text_aceNumber)#
    </CFQUERY>
    <CFDUMP VAR="#form#">
</CFIF>  

<FORM METHOD="post">
<INPUT TYPE="Text" NAME="text_aceNumber" VALUE="">
<SELECT NAME="select_status">
    <OPTION VALUE="ld" SELECTED>ld</OPTION>
    <OPTION VALUE="cd">cd</OPTION>
    <OPTION VALUE="ud">ud</OPTION>
    <OPTION VALUE="nn">nn</OPTION>
    <OPTION VALUE="br">br</OPTION>
    <OPTION VALUE="tp">tp</OPTION>
    <OPTION VALUE="cw">cw</OPTION>
    <OPTION VALUE="vi">vi</OPTION>
    <OPTION VALUE="nw">nw</OPTION>
</SELECT><BR>
reason:<INPUT TYPE="Text" NAME="text_reason"><BR>
<INPUT TYPE="Submit">
</FORM>

replace this with a one-sku version of uom_CaseQuantity_ProductOverview_Description.vbs