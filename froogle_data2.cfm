<!--- ==========================================================================

Template:           froogle_data2.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/8/2005  

Description:        for making buyhardwaresupplies3.txt for froogle feed  

Notes:              update table created with stored procedure 
                        
=========================================================================== --->
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<!---
<CFSET batchNumber_start = 200>
<CFSET batchNumber_finish = 1000>--->
<CFSET cacheDays = "#CreateTimeSpan(0, 0, 0, 0)#">

<!---first delete old data and populate with constants using this stored procedure---><!---
<CFSTOREDPROC PROCEDURE="spp_froogleFeed" DATASOURCE="#application.bhs_inventory1#">--->

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#">
    SELECT *
    FROM tb_detail
    WHERE RTRIM(upc) <> ''
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!--- STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"--->>
    
    
    <!---some per-item queries needed------------------------------------------>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(3, 0, 0, 0)#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>            
    <!---vendor--->
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(3, 0, 0, 0)#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFSET bullets = getBullets(stk_num)>
    <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num)>
    <CFSET finalPrice = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat")>
    <CFSET shipText = IIf(finalPrice GT 49.99,  DE("FREE SHIPPING! "),  DE(""))>
    <CFSET omText = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""))>
    
      
    <CFSCRIPT>
		//Required Data Fields--------------------
		product_url			= "http://www.buyhardwaresupplies.com/?t=5&m=g1&itemNumber=" & Trim(stk_num);
		name				= Left(bullets.firstBullet,80);
		fullDescription	    = omText & shipText & bullets.periodSeparated;
		price				= finalPrice;
		image_url			= "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
		//category			= TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
		category			= Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc);
		//Additional Data Fields------------------
		shipping			= IIf(price GT 50.00,  DE("0.00"),  DE("application.shippingStandard_flat"));
		//brand 				= Trim(titleCase(q_vendor.vendorname));
		brand 				= Trim(q_vendor.vendorname);
    </CFSCRIPT>
        
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_froogleFeed
        SET product_url = '#product_url#',
            name        = '#name#',
            description = '#fullDescription#',
            price       = '#price#',
            image_url   = '#image_url#',
            category    = '#category#',
            shipping    = '#shipping#',
            brand       = '#brand#'
        WHERE offer_id = #stk_num#<!---
        AND name IS NULL--->
    </CFQUERY>
</CFLOOP>