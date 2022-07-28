<!--- ==========================================================================

Template:           froogle_data2.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/8/2005  

Description:        for making buyhardwaresupplies3.txt for froogle feed  

Notes:              update table created with stored procedure 
                        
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
<!--- 
<CFSET batchNumber_start = 200>
<CFSET batchNumber_finish = 1000> --->
<CFSET cacheDays = "#CreateTimeSpan(1, 0, 0, 0)#">

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT  *
    FROM tb_detail
    WHERE stk_num IN (
                        SELECT [id]
                        FROM tb_froogleFeed
                        WHERE  image_link IS NULL
                     )
    ORDER BY stk_num
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!--- STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"--->>    
    
    <!---some per-item queries needed------------------------------------------>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>
    <CFSCRIPT>
        //is this neccessary? doesn't vendorName ALWAYS exist?
        vendorNameExists    = false;
        if(Len(Trim(q_vendor.vendorName)) GT 1){
            vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
            vendorNameExists    = true;
        }
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        country_fixed       = Trim(titleCase(abb_cntry_name));
        
        //<!--- price --->
        this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail, "dontFormat");
        this_price = this_priceMinUnits.price;
        this_OMretail = this_priceMinUnits.OMretail;
        this_minUnits = this_priceMinUnits.minUnits;
        this_priceForMin = this_price * this_minUnits;
        //<!--- shipping w/ minUnits --->
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb * this_minUnits));
        shippingAmount_e    = cleanFormat(application.shippingExpedited_flat + (q_allInventory.wgt * application.shippingExpedited_lb * this_minUnits));
        
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ") "),  DE(""));
        //I'm now replacing #s above as well because of gmail: date	Thu, Nov 12, 2009 at 6:40 PM subject	exception at BHS    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE("")); 
        vendorBlurb         = '';
        if(vendorNameExists){
            vendorBlurb     = "Distributed by " & vendorName_fixed & ".";
        }
               
        //description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb & " Only $" & shippingAmount_s & " for Standard shipping and $" & shippingAmount_e & " for Expedited in the 48 contiguous United States.  See site for AK & HI rates.";
        
        if(this_minUnits GT 1){
        description_fixed   = this_minUnits & " UNITS at " & this_price &  " per unit. (1 unit = " & rv_OMtext.omText & "). " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb;                
        }else{
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ".";        
        }
        
        if(Trim(bullets.firstBullet) IS ""){
            title               = Left(fixDescription(description) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
            //this_description    = Replace(fixDescription(description) & ". Made by " & vendorName_fixed & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL" );
        }
        
        brand           = vendorName_fixed;
        description_long= description_fixed;
        image_link      = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        price           = this_price;
        //product_type    = Trim(titleCase(q_prodGroup.prodGrp_desc));
        product_type    = TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
        title           = Left(Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
        if(Trim(bullets.firstBullet) IS ""){
            title               = Left(fixDescription(description) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
            //description_long    = Replace(fixDescription(description) & ". Made by " & vendorName_fixed & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL" );
        }
        //department      = Trim(titleCase(q_cookieCrumb.merchCls_desc));
    </CFSCRIPT>
        
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_froogleFeed
        SET brand           = '#brand#',
            description     = '#description_long#',
            image_link      = '#image_link#', 
            price           = '#price#',
            product_type    = '#product_type#',
            title           = '#title#'<!--- ,
            department      = '#department#' --->
        WHERE id = #stk_num#
    </CFQUERY>
</CFLOOP>
<TITLE>feed_froogle.cfm</TITLE>
done.