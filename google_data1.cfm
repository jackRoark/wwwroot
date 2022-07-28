<!--- ==========================================================================

Template:           google_data1.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/272004 

Description:        copy of yahoo_data5 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

<CFQUERY NAME="q_profit" DATASOURCE="#application.bhs_inventory1#">
    SELECT CAST(ace_retail AS money) AS "price",
           CAST(each_cost AS money) AS "cost", 
           CAST(wgt AS real) AS "weight",
           description, stk_num, upc, itm_graph_num, vendor_no, mfr_num, upc, comdtygrp_num, merch_cls_code, prod_grp_cod
    FROM tb_detail
    WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 50.00
    AND uom_text = 'EA'
    AND CAST(wgt AS real) < 20
    ORDER BY "weight"
</CFQUERY>
        
<CFSAVECONTENT variable="content">product_url~name~description~price~image_url~category~offer_id~instock~shipping~brand~upc~manufacturer_id~product_type~currency~language~ship_to~ship_from
<CFLOOP QUERY="q_profit">
                
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
    <CFIF (rv_newWidthOrHeight.newHeight NEQ "none") AND (rv_newWidthOrHeight.type EQ "jpg")>
        
        <CFSET urlproduct = "http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&m=g1&itemNumber=" & stk_num>
        <CFSET urlImage   = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath>
        <CFSET bullets              = getBullets(stk_num)>
        <CFSET firstBullet          = bullets.firstBullet>
        <CFSET descriptionBullets   = bullets.periodSeparated>
        <CFSET myRetail = Replace(fixPrice(1,cost,price), "$",  "" )>
        <CFSET mfgNum = Trim(mfr_num)>
        
        <!---cookieCrumb
        comDesc, merchDesc, prodDesc from comID, merchID, prodID--->
        <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
            SELECT commGrp_desc, merchCls_desc, prodGrp_desc
            FROM tb_commGrp, tb_merchCls, tb_prodGrp
            WHERE commGrp_id = '#q_profit.comdtygrp_num#'
            AND tb_merchCls.merchCls_id = '#q_profit.merch_cls_code#'
            AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
            AND prodGrp_id = '#q_profit.prod_grp_cod#'
        </CFQUERY>
        <CFOUTPUT QUERY="q_cookieCrumb">
            no trailing for google
            <CFSET cookieCrumb = TitleCase( Trim(commGrp_desc) & " > " & Trim(merchCls_desc) & " > " & Trim(prodGrp_desc))>
        </CFOUTPUT>
              
        <!---vendor--->
        <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
            SELECT vendorName
            FROM tb_vendorNumNam
            WHERE vendorNumber = '#q_profit.vendor_no#'
        </CFQUERY>
        <CFSET vendor = Trim(titleCase(q_vendor.vendorname))>
        
<CFOUTPUT>#urlproduct#~#firstBullet#~#descriptionBullets#~#myRetail#~#urlImage#~#cookieCrumb#~#stk_num#~Y~0.00~#vendor#~#upc#~#mfgNum#~other~usd~en~US~US
</CFOUTPUT>
    </CFIF>
</CFLOOP>
</CFSAVECONTENT>

<CFFILE ACTION="WRITE" FILE="C:\buyHardwareSupplies\marketing\google\google_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">


