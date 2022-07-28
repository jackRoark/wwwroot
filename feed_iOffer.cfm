<!--- ==========================================================================

Template:           feed_iOffer.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/17/10       

Description:        from feed_ebay.cfm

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
<!--- 
<CFSET batchNumber_start = 1>
<CFSET batchNumber_finish = 10> --->
<CFSET cacheDays = "#CreateTimeSpan(0, 0, 0, 0)#">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num IN (<!--- 
                        SELECT sku
                        FROM tb_feed_iOffer
                        WHERE  image1 IS NULL --->
						SELECT sku
						FROM tb_feed_iOffer
						WHERE title LIKE '%,%'
                     )
    ORDER BY stk_num
</CFQUERY>
<CFLOOP QUERY="q_allInventory">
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
        //shippingAmount_add  = cleanFormat(q_allInventory.wgt * application.shippingStandard_lb * this_minUnits);
        //shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
        
        country_fixed       = Trim(titleCase(abb_cntry_name));
        /*if(country_fixed IS "United States"){
            
        }*/            
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE("")); 

        title_ohneIllegals  = ReplaceList(bullets.firstBullet,"$,!,@,%,^,&,~,*,|"," ");
        //REReplace (MyString, "[##""%/\\*?<>|:$.'&@,]", "_","all")
        title_ohneIllegals  = Replace(bullets.firstBullet,","," ","all");
        if ((Left(title_ohneIllegals,1) IS '"') AND (Find('"',  title_ohneIllegals,2)GT 0)){
            brand_posEnd    = Find('"',  title_ohneIllegals ,  3 ) - 2;
            brand_fixed     = Mid(title_ohneIllegals, 2, brand_posEnd); 
            title_fixed     = ReplaceList(title_ohneIllegals, '#brand_fixed#,"',  '');
        }else{
            brand_fixed     = vendorName_fixed;
            title_fixed     = title_ohneIllegals;
        }
                
        //Product_Name        = Trim(title_fixed & " (" & Trim(mfr_num) & ") " & omText_fixed);
        if(this_minUnits GT 1){
            if(Len(omText_fixed) GT 0){
                text_of = " of ";
            }else{
                text_of = "";
            }
            title_fixed         = "LOT of " & this_minUnits & " UNITS-" & Replace(title_ohneIllegals,'"',  '' ,  'all' ) & "-(" & Trim(mfr_num) & ")";
        }else{
            title_fixed         = Replace(title_ohneIllegals,'"',  '' ,  'all' ) & "-" & Trim(mfr_num) & "-(" & omText_fixed & ")";
        }        
        if(Len(title_fixed) GT 52){
            title_fixedLong = Left(title_fixed, 52) & "...";
        }else{
            title_fixedLong = title_fixed;
        }  
        
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". Buy Hardware Supplies SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & brand_fixed & ".";
        
        


        if(this_minUnits GT 1){
        description_fixed   = "<B style=font-family:verdana;font-size:20px>" & title_fixed & "</B><BR><BR><SPAN style=font-family:verdana;font-size:11px>Sold as " & this_minUnits & " UNITS for " & this_OMretailForMin &  ". (1 unit = " & rv_OMtext.omText & "). If you'd like to order more than the minimum number of units, which is " & this_minUnits & " UNITS, please contact us.</SPAN><BR><BR><B style=font-family:verdana;font-size:13px>DESCRIPTION:</B><BR><SPAN style=font-family:verdana;font-size:13px>" & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & "."/* Made in " & country_fixed & ". " & vendorBlurb*/;                
        }else{
        description_fixed   = "<B style=font-family:verdana;font-size:20px>" & title_fixed & "</B><BR><BR><SPAN style=font-family:verdana;font-size:11px>Sold as " & rv_OMtext.omText & ". <BR><BR><B style=font-family:verdana;font-size:13px>DESCRIPTION:</B><BR><SPAN style=font-family:verdana;font-size:13px>" & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". Buy Hardware Supplies SKU: " & Trim(stk_num) & ". UPC code: " & upc & ".";// Made in " & country_fixed & ". " & vendorBlurb      
        }
        //escape comma
        description_fixed = Replace(description_fixed,",","&##44;","all");
        
        
        
        Image_URL           = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        
        /*
        if(Left(Product_Name,1) IS "("){
            Product_Name = brand_fixed & " " & Product_Name;
        }
        //if too long, first remove the MFG 
        if(Len(Product_Name) GT 55){
            Product_Name = title_fixed & ", " & omText_fixed;
        }
        //if still too long, remove the brand 
        //if(Len(Product_Name) GT 55){
        //    Product_Name = Replace(Product_Name, brand_fixed,  "");
        // }
        //if still too long, remove the OMtext 
        if(Len(Product_Name) GT 55){
            Product_Name = title_fixed;
        }
        //if still too long, remove the end 
        if(Len(Product_Name) GT 55){
            Product_Name = Left(Product_Name,55);
        }*/
        
        Selling_Price               = this_OMretailForMin;

    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_iOffer
        SET 
            [title]         = '#title_fixedLong#',
            [description]   = '#description_fixed#',
            [price]         = '#Selling_Price#',
            [shipping]      = '#shippingAmount_s#'
        WHERE [sku] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>


done
<cfdump var="#title_ohneIllegals#">


