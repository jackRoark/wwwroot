<!--- ==========================================================================

Template:           feed_become.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/7/2008      

Description:        from feed_shopping.cfm

Notes:              DEPRECATED? 
                        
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
    SELECT  *
    FROM tb_detail
    WHERE stk_num IN (
                        SELECT ProductPartNumber
                        FROM tb_feed_ebay_products
                        WHERE [*ProductName] IS NOT NULL
                        )
    AND stk_num IN (
                        SELECT bhsSKU
                        FROM tb_feed_ebay_listings
                        WHERE PicURL IS NULL
                        )

</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" --->>
    <!--- ProductName --->
    <CFQUERY name="q_ebayProducts" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT [*ProductName] AS thisProductName
        FROM tb_feed_ebay_products
        WHERE  ProductPartNumber = '#q_allInventory.stk_num#'
    </CFQUERY>
    <CFQUERY name="q_ebayCategory" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vc_ebay_categoryID
        FROM tb_merchCls_marketing
        WHERE merchCls_id = '#q_allInventory.merch_cls_code#'
    </CFQUERY>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT *
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFSCRIPT>
        vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        
        title               = bullets.firstBullet;
        
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb));
        shippingAmount_add  = cleanFormat(q_allInventory.wgt * application.shippingStandard_lb);
        //shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
        country_fixed       = Trim(titleCase(abb_cntry_name));
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE("")); 

        title_ohneIllegals  = ReplaceList(bullets.firstBullet,"$,!,@,%,^,&,~,*,|"," ");
        if ((Left(title_ohneIllegals,1) IS '"') AND (Find('"',  title_ohneIllegals,2)GT 0)){
            brand_posEnd    = Find('"',  title_ohneIllegals ,  3 ) - 2;
            brand_fixed     = Mid(title_ohneIllegals, 2, brand_posEnd); 
            title_fixed     = ReplaceList(title_ohneIllegals, '#brand_fixed#,"',  '');
        }else{
            brand_fixed     = vendorName_fixed;
            title_fixed     = title_ohneIllegals;
        }
                
        Product_Name        = '#q_ebayProducts.thisProductName#';
        category            = '#Trim(q_ebayCategory.vc_ebay_categoryID)#';
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & brand_fixed & ".";
        Image_URL           = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        Selling_Price       = finalPrice;

    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_ebay_listings
        SET 
            [*ProductName]  = '#Product_Name#',
            [*Category]     = '#category#',
            [*Title]        = '#Product_Name#',
            [*Description]  = '#description_fixed#',
            [PicURL]        = '#Image_URL#',
            [*StartPrice]   = '#Selling_Price#',
            [ShippingService-1:Cost]            = '#shippingAmount_s#',
            [ShippingService-1:AdditionalCost]  = '#shippingAmount_add#'
        WHERE [bhsSKU]      = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
ebay products are done.  now do listings.

<!--- 
bhsSKU
[*ProductName] 
[*Category]
[*Description]  
[PicURL]   
[*StartPrice]  
 --->