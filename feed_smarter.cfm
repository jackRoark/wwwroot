<!--- ==========================================================================

Template:           feed_smarter.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/9/2008       

Description:        from feed_smarter.cfm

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

<CFSET batchNumber_start = 1>
<CFSET batchNumber_finish = 10>
<CFSET cacheDays = "#CreateTimeSpan(0, 0, 0, 0)#">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num IN    (
                        SELECT bhsSKU
                        FROM tb_feed_smarter
                        WHERE [image url] IS NULL
                        ) 
    AND stk_num <> 4300653
    AND stk_num <> 4300661
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" --->>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT *
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFSCRIPT>
		category			= /*"Home & Garden" & */TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
        vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
        //<!--- Product_Name,Detailed_Description --->
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        
        title               = bullets.firstBullet;
        
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        SKU                 = Trim(stk_num);
        UPC                 = Trim(upc);
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb));
        //shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
        country_fixed       = Trim(titleCase(abb_cntry_name));
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
        retailPrice         = DecimalFormat(ace_retail * dom_qty);
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""));   
        if ((Left(title,1) IS '"') AND (Find('"',  title,2)GT 0)){
            brand_posEnd    = Find('"',  title ,  3 ) - 2;
            brand_fixed     = Mid(title, 2, brand_posEnd); 
        }else if(vendorName_fixed IS "" OR Trim(q_vendor.vendorNumber) IS 0){
            brand_fixed     = "(To be announced)";
        }else{
            brand_fixed     = vendorName_fixed;
        }
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & brand_fixed & ".";
        
        
        Manufacturer                = Trim(brand_fixed);
        Product_Name                = Left(title & " (" & MFG & ") " & omText_fixed, 80);
        Detailed_Description        = description_fixed;
        Image_URL                   = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        Categorization              = category;
        shipping_costs              = shippingAmount_s; 
        keywords                    = MFG & "," & UPC & "," & SKU;
    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_smarter
        SET [Product Name]              = '#Product_Name#',
            [Product Description]       = '#Detailed_Description#',
            [Manufacturer Name]         = '#Manufacturer#',
            [Smarter.com Categorization]= '#Categorization#',
            [Regular Price]             = '#retailPrice#',
            [Sale Price]                = '#finalPrice#',            
            [Image URL]                 = '#Image_URL#',            
            [Shipping Costs]            = '#shipping_costs#',
            [Keywords]                  = '#keywords#'
         WHERE [bhsSKU] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
smarter is 
done.
