<!--- ==========================================================================

Template:           feed_sortPrice.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/17/2007 

Description:        from froogle_data2.cfm   

Notes:               
                        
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

<CFSET batchNumber_start = 200>
<CFSET batchNumber_finish = 1000>
<CFSET cacheDays = "#CreateTimeSpan(3, 0, 0, 0)#">

<!---first delete old data and populate with constants using this stored procedure---><!---
<CFSTOREDPROC PROCEDURE="spp_froogleFeed" DATASOURCE="#application.bhs_inventory1#">--->

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail<!--- , tb_vendorNumNam --->
    WHERE stk_num IN    (
                        SELECT SKU
                        FROM tb_feed_sortPrice
                        WHERE  Image_Url IS NULL
                        )<!--- 
    AND RTrim(LTrim(tb_detail.vendor_no)) = RTrim(LTrim(tb_vendorNumNam.vendorNumber)) --->
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!--- STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"--->>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>
    
    
    <!---some per-item queries needed------------------------------------------>
    <CFSCRIPT>
		category			= Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc);
        //vendorName_fixed    = Trim(titleCase(vendorName));
        vendorName_fixed    = "TBA";
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb));
        shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
        country_fixed             = Trim(titleCase(abb_cntry_name));
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""));        
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & MFG & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & vendorName_fixed & ". Only $" & shippingAmount_s & " for Standard shipping and $" & shippingAmount_e & " for Expedited in the 48 states.  See site for AK & HI rates.";
        if(Trim(bullets.firstBullet) IS ""){
            title               = Left(fixDescription(description) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
            //get from froogle cfm: this_description    = Replace(fixDescription(description) & ". Made by " & vendorName_fixed & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL" );
        }
        
        brand           = vendorName_fixed;
        description_long= description_fixed;
        image_link      = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        price           = finalPrice;
        title           = Left(Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
    </CFSCRIPT>
        
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_sortPrice
        SET Manufacturer    = '#brand#',
            Description     = '#description_long#',
            Image_Url       = '#image_link#', 
            Price           = '#price#',
            Category        = '#category#',
            Name            = '#title#'
        WHERE SKU = #stk_num#
    </CFQUERY>
</CFLOOP>
done.