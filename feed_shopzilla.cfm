<!--- ==========================================================================

Template:           feed_shopzilla.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/14/2006   

Description:        

Notes:              update table created with stored procedure 
                    this taken from feed_froogle.cfm
                        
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

<!---first delete old data and populate with constants using this stored procedure---><!---
<CFSTOREDPROC PROCEDURE="spp_froogleFeed" DATASOURCE="#application.bhs_inventory1#">--->

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num IN    (
                        SELECT bhs_sku
                        FROM tb_feedShopzilla
                        WHERE Image IS NULL
                        )
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" --->>
    
    
    <!---some per-item queries needed------------------------------------------>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>
    <!---vendor--->
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFSCRIPT>
        bullets             = getBullets(stk_num);
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        labels_raw          = LCase( Trim(q_cookieCrumb.commGrp_desc) & "," & Trim(q_cookieCrumb.merchCls_desc) & "," & Trim(q_cookieCrumb.prodGrp_desc)) & "," & bullets.firstBullet & "," & bullets.remainingBullets;
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""));
        country             = Trim(titleCase(abb_cntry_name));
        brand               = Trim(titleCase(q_vendor.vendorname));
        shippingAmount      = application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb);
        
        Manufacturer        = "#brand#";
        Title               = Left(    Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") " & omText_fixed,                 80);
        this_description    = Replace(bullets.periodSeparated & "Made in " & country & " by " & brand & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL");
        if(Trim(bullets.firstBullet) IS ""){
            Title               = Left(fixDescription(description) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
            this_description    = Replace(fixDescription(description) & ". Made by " & brand & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL" );
        }
        Image               = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        Shipping_Cost       = cleanFormat(shippingAmount);
        Price               = finalPrice;
    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feedShopzilla
        SET Manufacturer    = '#Manufacturer#',
            Title           = '#Title#',
            Description     = '#this_description#',
            
            Image           = '#Image#',
            Shipping_Cost   = '#Shipping_Cost#',
            Price           = '#Price#'
        
         WHERE bhs_sku = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
shopzilla is done