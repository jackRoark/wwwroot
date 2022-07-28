<!--- ==========================================================================

Template:           feed_nexTag.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/23/2007 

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
<CFSET cacheDays = "#CreateTimeSpan(1, 0, 0, 0)#">

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT  *
    FROM tb_detail
    WHERE stk_num IN (
                        SELECT bhsSKU
                        FROM tb_feed_nexTag
                        WHERE [Image URL] IS NULL
                     )
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!--- STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"--->>    
    
    <!---some per-item queries needed------------------------------------------>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFQUERY name="q_merchClass" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT merchCls_desc
        FROM tb_merchCls
        WHERE merchCls_id = #q_allInventory.merch_cls_code#
    </CFQUERY>
    <CFQUERY name="q_prodGroup" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT prodGrp_desc
        FROM tb_prodGrp
        WHERE merchCls_id = #q_allInventory.merch_cls_code#
        AND prodGrp_id = #q_allInventory.prod_grp_cod#
    </CFQUERY>
        <!--- ***************************************************************************************************
        GOTTA GET BLANK VENDOR NAMES REPLACED WITH SOMETHING! 
        ***************************************************************************************************--->
    <CFSCRIPT>
		category		    = Trim(titleCase(q_merchClass.merchCls_desc));
		//category		    = "hardware";
        vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
        //vendorName_fixed    = "TBA";
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb));
        shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
        country_fixed       = Trim(titleCase(abb_cntry_name));
                 
        //<!--- price --->
        this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail, "dontFormat");
        this_price = this_priceMinUnits.price;
        this_OMretail = this_priceMinUnits.OMretail;
        this_minUnits = this_priceMinUnits.minUnits;
        this_priceForMin = this_price * this_minUnits;
        
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""));        
    
    
        title_ohneIllegals  = Trim(ReplaceList(bullets.firstBullet,"$,!,@,%,^,&,~,*,|"," "));
        /*
        if ((Left(title_ohneIllegals,1) IS '"') AND (Find('"',  title_ohneIllegals,2)GT 0)){
            brand_posEnd    = Find('"',  title_ohneIllegals ,  3 ) - 2;
            brand_fixed     = Mid(title_ohneIllegals, 2, brand_posEnd); 
            title_fixed     = ReplaceList(title_ohneIllegals, '#brand_fixed#,"',  '');
        }else{
            brand_fixed     = vendorName_fixed;
            title_fixed     = title_ohneIllegals;
        }
        */
        if(this_minUnits GT 1){
            if(Len(omText_fixed) GT 0){
                text_of = " of ";
            }else{
                text_of = "";
            }
            title_fixed         = Left(Replace(title_ohneIllegals,'"',  '' ,  'all' ) & " - " & Trim(mfr_num) & ", (" & this_minUnits & " Units" & text_of & omText_fixed & ")", 80);
        }else{
            title_fixed         = Left(Replace(title_ohneIllegals,'"',  '' ,  'all' ) & " - " & Trim(mfr_num) & ", (" & omText_fixed & ")", 80);
        }
        
        brand           = vendorName_fixed;
        
        if(this_minUnits GT 1){
        description_fixed   = this_minUnits & " UNITS at " & this_price &  " per unit. (1 unit = " & rv_OMtext.omText & "). " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". Distributed by " & brand & ".";                
        }else{
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". Distributed by " & brand & ".";
        
        }
        
        //brand           = brand_fixed;
        description_long= Left(description_fixed,500);
        image_link      = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        price           = cleanFormat(this_priceForMin);
        //title           = Left(title_fixed & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
        title           = title_fixed;
    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_nexTag
        SET 
            [Manufacturer]          = '#brand#',
            [Product Name]          = '#title#',
            [Product Description]   = '#description_long#',
            [Price]                 = '#price#',
            [Category]              = '#category#',
            [Image URL]             = '#image_link#', 
            [Ground Shipping]       = '#shippingAmount_s#'
        WHERE [bhsSKU]              = #stk_num#
    </CFQUERY><!--- 
    <CFOUTPUT><B>#title#</B><BR>
    #price#<BR><BR>
    #description_long#<HR></CFOUTPUT> --->
</CFLOOP>
nexTag done.