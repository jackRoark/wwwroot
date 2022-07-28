<!--- ==========================================================================

Template:           admin_insertCanceledNew.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/29/2005 

Description:        insert into tb_canceledNew_admin that haven't been insterted 
                    by hotsheets that I want to delete, etc.
                    

Notes:              CURRENTLY ONLY DELETING i.e. ld, cd, ud  but also nn,
                    to remove until info is corrected 
                    
                    added br, tp 
                        
=========================================================================== --->
N E E D   T  O   A D D   H O  T   D A T E   I N   C O D E <BR>
<CFINCLUDE TEMPLATE="notPublic.inc">
INSERT INTO tb_detail_newDeleted  <BR>                  
DELETE 
FROM  tb_detail<BR>
 
INSERT tb_canceledNew_admin<BR><BR>
<CFIF IsDefined("FORM.text_aceNumber")>
    <!---check if in tb_detail--->
    <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#Trim(FORM.text_aceNumber)#'   
    </CFQUERY>
    <!---if in tb_detail...--->
    <CFIF q_checkIfPresent.RecordCount GT 0>
        <!---check if in tb_canceledNew_admin--->
        <CFQUERY NAME="q_checkIfIn_tb_canceledNew_admin" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_canceledNew_admin
            WHERE in_aceNumber = #Trim(FORM.text_aceNumber)#
        </CFQUERY>
        <CFIF q_checkIfIn_tb_canceledNew_admin.RecordCount EQ 0>
            <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                INSERT INTO tb_detail_newDeleted                    
                SELECT *
                FROM  tb_detail
                WHERE stk_num = '#Trim(FORM.text_aceNumber)#'
                
                DELETE 
                FROM  tb_detail
                WHERE stk_num = '#Trim(FORM.text_aceNumber)#'
                     
                INSERT tb_canceledNew_admin(
                    in_aceNumber,
                    dt_dateUpdated,
                    ch_status             
                    )
                VALUES(
                    '#Trim(FORM.text_aceNumber)#',
                    #CreateODBCDateTime(Now())#,
                    '#FORM.select_status#'
                    )
		        DELETE        
		        FROM bhs_cart1.dbo.tb_orders
		        WHERE in_item_id = '#Trim(FORM.text_aceNumber)#'
                AND in_status_id = 1
            </CFQUERY>
        <CFELSE>
            already in CN (tb_canceledNew_admin), <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessing.cfm">go there</A>
        </CFIF>
        <CFDUMP VAR="#form#">
    <CFELSE>
        not found in tb_detail
    </CFIF>
</CFIF>  

<FORM METHOD="post">
<INPUT TYPE="Text" NAME="text_aceNumber" VALUE="">
<SELECT NAME="select_status">
    <!---CURRENTLY ONLY DELETING--->
    <OPTION VALUE="ld">ld</OPTION>
    <OPTION VALUE="cd" SELECTED>cd</OPTION>
    <OPTION VALUE="ud">ud</OPTION>
    <OPTION VALUE="nn">nn</OPTION>
    <OPTION VALUE="br">br</OPTION>
    <OPTION VALUE="tp">tp</OPTION><!---
    <OPTION VALUE="cw">cw</OPTION>
    <OPTION VALUE="vi">vi</OPTION>
    <OPTION VALUE="nw">nw</OPTION>--->
</SELECT>
<INPUT TYPE="Submit">
</FORM>


replace this with a one-sku version of uom_CaseQuantity_ProductOverview_Description.vbs