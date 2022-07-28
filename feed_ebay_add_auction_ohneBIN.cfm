<!--- ==========================================================================

Template:           feed_ebay_add_fixedPrice30.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               Tony 6/24/14 9:21P Tuesday

Description:        from feed_ebay_add_2014_60k30day.cfm

Notes:              see notes in "ebay 200k" google doc
                        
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
SELECT CAST(ace_retail AS money) AS "ace_retail",
       CAST(each_cost AS money)  AS "each_cost", 
       CAST(wgt AS real)         AS "wgt",
       stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, dom_qty, prod_grp_cod, uom_text, abb_cntry_name

FROM tb_detail
WHERE 

/*--profit------------------cover ebay's 15%*/
(CAST(ace_retail AS money) - CAST(each_cost AS money)) > (CAST(ace_retail AS money) * .50) AND /*--40k*/
CAST(ace_retail AS money) - CAST(each_cost AS money) > 10 AND --15k
/*
--single item?------------
--(uom_text = 'EA' OR uom_text = '') AND
*/
/*--low shipping cost-------*/
CAST(wgt AS real) < 24 AND

/*--recent HOT update-------tb_detail2 or tb_canceledNew_admin ?*/
stk_num NOT IN(
        SELECT in_aceNumber
        FROM tb_canceledNew_admin
        --WHERE ch_status = 'll' AND dt_dateUpdated > '2013-09-01 10:16:08.000') AND
        WHERE ch_status = 'vi') AND


/*--single UPC--------------73k NULL v. 32k multiple*/
stk_num  IN(
        SELECT vc_AceStockNumber --increase recordCount to include more multipleUPCs*/
        FROM tb_detail2
        WHERE b_multipleUPCs IS NULL) AND
  
/*--omit restricted items---NEED TO ADD THAT COMPANY'S SHIT, SUN-SOMETING, trash cans, check email?*/
stk_num NOT IN(
        /*water keys:*/
        47593,47573,47513,4008801,4194361) AND
stk_num NOT IN(
        /*bbGuns:*/
        SELECT stk_num
        FROM tb_detail
        WHERE merch_cls_code = '842'
        AND prod_grp_cod = '02')
</CFQUERY>

<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" (because query above is about 5k) --->> 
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
        vendorNameExists    = false;
        if(Len(Trim(q_vendor.vendorName)) GT 1){
            vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
            vendorNameExists    = true;
        }
        vendorBlurb         = '';
        if(vendorNameExists){
            vendorBlurb     = "Distributed by " & vendorName_fixed & ".";
        }
        
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        bullets_fixed       = Replace(bullets_fixed,'"',' in.','ALL');
        
        title               = bullets.firstBullet;
        
        rv_OMtext           = buildOMtext(dom_qty, Replace(uom_text,"'"," ft.","ALL"));
        MFG                 = Trim(mfr_num);
        
        
        //price, from admin_xmlBuild_Price.cfm 
        this_priceMinUnits  = fixPrice(dom_qty, each_cost, ace_retail, "dontFormat", "amz");
        this_price          = this_priceMinUnits.price;
        this_OMretail       = this_priceMinUnits.OMretail;
        this_minUnits       = this_priceMinUnits.minUnits;
        this_priceForMin    = cleanFormat(this_price    * this_minUnits);
        this_OMretailForMin = cleanFormat(this_OMretail * this_minUnits);
        if(this_priceForMin GT this_OMretailForMin){
            this_OMretailForMin = this_priceForMin;
        }
        
        
        //<!--- shipping w/ minUnits --->
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb * this_minUnits));
        shippingAmount_s_2  = cleanFormat(shippingAmount_s + shippingAmount_s * .20);   
        shippingAmount_add  = cleanFormat(q_allInventory.wgt * application.shippingStandard_lb * this_minUnits);
        shippingAmount_add_2= cleanFormat(shippingAmount_add + shippingAmount_add * .20);
        shippingAmount_e    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingExpedited_lb));
        shippingAmount_e_2  = cleanFormat(shippingAmount_s + shippingAmount_s * .55); 
        country_fixed       = Trim(titleCase(abb_cntry_name));
                    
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
        
        if(q_ebayCategory.vc_ebay_categoryID EQ 0){
            category        = '14883';//Home & Garden > Wholesale Lots > Other 
        }else{
            category        = '#Trim(q_ebayCategory.vc_ebay_categoryID)#';
        }
                
        //Product_Name        = Trim(title_fixed & " (" & Trim(mfr_num) & ") " & omText_fixed);
        if(Len(omText_fixed) GT 0){
                leftWrap = "-(";
                rightWrap= ")";
        }else{
            leftWrap = "";
            rightWrap= "";                
        }
        if(this_minUnits GT 1){
            if(Len(omText_fixed) GT 0){
                text_of = " of ";
            }else{
                text_of = "";
            }
            title_fixed         = "LOT of " & this_minUnits & " UNITS-" & Replace(title_ohneIllegals,'"',  '' ,  'all' ) & "-(" & Trim(mfr_num) & ")";
        }else{
            title_fixed         = Replace(title_ohneIllegals,'"',  '' ,  'all' ) & "-" & Trim(mfr_num) & leftWrap & omText_fixed & rightWrap;
        }
        
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & brand_fixed & ".";

        if(this_minUnits GT 1){
        description_fixed   = "<B>" & title_fixed & "</B><BR><BR>Sold as " & this_minUnits & " UNITS for " & this_OMretailForMin &  ". (1 unit = " & rv_OMtext.omText & "). If you'd like to order a different number of units, please contact us.<BR><BR><B>DESCRIPTION:</B><BR>" & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb;                
        }else{
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb;        
        }
        
        Image_URL           = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        //Selling_Price         = cleanFormat(ceiling(this_OMretailForMin - this_OMretailForMin * .03));
        Selling_Price         = cleanFormat(this_OMretailForMin - this_OMretailForMin * .03);
        shippingAmount_2_cost = cleanFormat(shippingAmount_s +  shippingAmount_s * 2);
        shippingAmount_2_add  = cleanFormat(shippingAmount_add + shippingAmount_add * 2);
        shippingAmount_2_sur  = cleanFormat(shippingAmount_s + shippingAmount_s * 2.5);
        

    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_ebay_columns_NF
        SET 
            [*Category]     = '#category#',
            [*Title]        = '#Left(title_fixed,80)#',
            [*Description]  = '#description_fixed#',
            [PicURL]        = '#Image_URL#',
            [*StartPrice]   = '#Selling_Price#',
             
            [ShippingService-1:Cost]              = '#shippingAmount_s_2#',
            [ShippingService-1:AdditionalCost]    = '#shippingAmount_add_2#',
            [ShippingService-1:ShippingSurcharge] = '#shippingAmount_e_2#'  ,

            [ShippingService-2:Cost]              = '#shippingAmount_2_cost#',
            [ShippingService-2:AdditionalCost]   = '#shippingAmount_2_add#',
            [ShippingService-2:ShippingSurcharge] = '#shippingAmount_2_sur#' 

        WHERE [CustomLabel] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
"ebay add" done.<BR>
q_allInventory.RecordCount = <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT>



