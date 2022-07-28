<!--- ==========================================================================

Template:           feed_priceGrabber.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/21/2006    

Description:        

Notes:              
                        
=========================================================================== --->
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
<CFSET cacheDays = "#CreateTimeSpan(3, 0, 0, 0)#">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num IN    (
                        SELECT [Unique Retailer Number]
                        FROM tb_feed_priceGrabber
                        WHERE [Image URL] IS NULL
                        ) 
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" --->>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT *
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFQUERY name="q_category" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vc_category
        FROM tb_commGrp_marketing, tb_feed_priceGrabberCategories
        WHERE tb_commGrp_marketing.commGrp_id = #q_allInventory.comdtygrp_num#
        AND tb_feed_priceGrabberCategories.pk_pageID = tb_commGrp_marketing.fk_priceGrabber
    </CFQUERY>
    <CFSCRIPT>
        //<!--- Manufacturer --->
        vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
        //<!--- Product_Name,Detailed_Description --->
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        
        title               = bullets.firstBullet;
        
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb));
        //shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
        country_fixed       = Trim(titleCase(abb_cntry_name));
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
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
        
        
        Manufacturer                = "#brand_fixed#";
        Product_Name                = Left(title & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
        Detailed_Description        = description_fixed;
        Image_URL                   = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        Categorization              = q_category.vc_category;
        Shipping_costs              = shippingAmount_s; 
        Selling_Price               = finalPrice;
    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_priceGrabber
        SET [Manufacturer]          = '#Manufacturer#',
            [Product Name]          = '#Product_Name#',
            [Detailed Description]  = '#Detailed_Description#',
            
            [Image URL]             = '#Image_URL#',
            [Selling Price]         = '#Selling_Price#',
            [Categorization]        = '#Categorization#',
            [Shipping costs]        = '#Shipping_costs#'
            
            
        
         WHERE [Unique Retailer Number] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
done.
done.
done.