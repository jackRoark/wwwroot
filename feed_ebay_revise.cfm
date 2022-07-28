<!--- ==========================================================================

Template:           feed_ebay.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               3/9/2008

Description:        from feed_shopping.cfm

Notes:              if item in active, revise
                    if item in unsold, relist; then revise
                    else, add

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">

<CFSET batchNumber_start = 1>
<CFSET batchNumber_finish = 10>
<CFSET cacheDays = "#CreateTimeSpan(0, 0, 0, 0)#">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT ch_itemID, [*Description] AS 'fuck', [ShippingService-1:Cost] AS 'ship',[ShippingService-1:AdditionalCost] AS 'shipAdd'
    FROM tb_detail, tb_ebay_active, tb_feed_ebay
    WHERE tb_detail.stk_num IN (
                            SELECT CustomLabel
                            FROM tb_ebay_active
                            )
    AND tb_detail.stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_ebay_unsold
                            )
    AND tb_detail.stk_num = tb_ebay_active.vc_sku
    AND tb_detail.stk_num = tb_feed_ebay.CustomLabel
    AND ch_itemID < '200310253289'
    ORDER BY ch_itemID

</CFQUERY>*Action<CFOUTPUT>#chr(9)#</CFOUTPUT>*ItemID<CFOUTPUT>#chr(9)#</CFOUTPUT>*Description<CFOUTPUT>#chr(9)#</CFOUTPUT>ShippingService-1:Option<CFOUTPUT>#chr(9)#</CFOUTPUT>ShippingService-1:Cost<CFOUTPUT>#chr(9)#</CFOUTPUT>ShippingService-1:AdditionalCost<CFOUTPUT>#chr(13)##chr(10)#</CFOUTPUT><!-- <CFOUTPUT QUERY="q_allInventory">
Revise#chr(9)##ch_itemID##chr(9)#<SPAN style="font-family:verdana">#fuck#</SPAN>#chr(9)#UPSGround#chr(9)##Trim(ship)##chr(9)##Trim(shipAdd)##chr(13)##chr(10)#</CFOUTPUT> -->


