<!--- ==========================================================================

Template:           admin_updateDanzePrices.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFQUERY NAME="q_danzeItems" DATASOURCE="#application.bhs_inventory1#">
    select *
    from tb_detail
    WHERE vendor_no = 16611
</CFQUERY>
