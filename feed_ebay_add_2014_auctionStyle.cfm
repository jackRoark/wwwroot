<!--- ==========================================================================

Template:           feed_ebay_add.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               3/9/2008       

Description:        from feed_shopping.cfm

Notes:              if item in active, revise
                    if item in unsold, relist; then revise
                    else, add 
                        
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

<CFSET batchNumber_start = 1001>
<CFSET batchNumber_finish = 5000>
<CFSET cacheDays = "#CreateTimeSpan(0, 0, 0, 0)#">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#"><!--- 
    SELECT *
    FROM tb_detail
    
    WHERE stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_ebay_active
                            )  
    AND stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_ebay_unsold
                            )      
    AND stk_num NOT IN (
                         SELECT CustomLabel
                        FROM tb_feed_ebay
                        WHERE [*Category] IS NOT NULL
                        )
    ORDER BY stk_num --->

    <!--- for failures ---><!--- no, just get a new active list
    SELECT *
    FROM tb_detail
    WHERE stk_num  IN (
                            SELECT vc_sku
                            FROM tb_ebay_response
                            WHERE  Status = "Failure"
                            )   ---><!--- 
    SELECT *
    FROM tb_detail
    WHERE stk_num IN (
                            SELECT CustomLabel
                            FROM tb_feed_ebay
                            WHERE [*Description] LIKE '%DESCIPTION%' 
                            )    --->
    <!--- just to start: --->
    SELECT CAST(ace_retail AS money) AS "ace_retail",
        CAST(each_cost AS money) AS "each_cost", 
        CAST(wgt AS real) AS "wgt",
        stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, prod_grp_cod, dom_qty, UOM_TEXT, ABB_CNTRY_NAME
    
    FROM tb_detail
    WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 14
    AND (uom_text = 'EA' OR uom_text = '') 
    AND CAST(wgt AS real) < 10        
    AND stk_num  IN (
                        SELECT CustomLabel
                        FROM tb_feed_ebay
                        WHERE [BuyItNowPrice] IS  NULL
                        )
    <!--- ORDER BY "wgt" --->
</CFQUERY>
<CFLOOP QUERY="q_allInventory" STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"> 
        <!--- if item in active, revise --->
        <!--- if item in unsold, relist; then revise --->
        <!--- else, add ---> 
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
        shippingAmount_add  = cleanFormat(q_allInventory.wgt * application.shippingStandard_lb * this_minUnits);
        //shippingAmount_e    = cleanFormat(9.95 + (q_allInventory.wgt * application.shippingExpedited_lb));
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
        
        
        
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". Buy Hardware Supplies SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & brand_fixed & ".";
        
        


        if(this_minUnits GT 1){
        description_fixed   = "<B>" & title_fixed & "</B><BR><BR>Sold as " & this_minUnits & " UNITS for " & this_OMretailForMin &  ". (1 unit = " & rv_OMtext.omText & "). If you'd like to order a different number of units, please contact us.<BR><BR><B>DESCRIPTION:</B><BR>" & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb;                
        }else{
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". Buy Hardware Supplies SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb;        
        }
        
        
        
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
        
        Selling_Price = this_OMretailForMin;
        BuyItNowPrice = cleanFormat(Selling_Price + Selling_Price*.305);
    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_ebay
        SET 
            [*Category]     = '#category#',
            [*Title]        = '#Left(title_fixed,80)#',
            [*Description]  = '#description_fixed#',
            [PicURL]        = '#Image_URL#',
            [*StartPrice]   = '#Selling_Price#',
            [BuyItNowPrice] = '#buyItNowPrice#',
            [ShippingService-1:Cost]            = '#shippingAmount_s#',
            [ShippingService-1:AdditionalCost]  = '#shippingAmount_add#'
        WHERE [CustomLabel] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
"ebay add" done.<BR>
q_allInventory.RecordCount = <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT><BR>
now replace "temp" with:
<TABLE>
<TR>
	<TD STYLE="background-color:yellow">*Action(SiteID=US|Country=US|Currency=USD|Version=403|CC=UTF-8|Quantity=1005|Condition=New|Format=StoresFixedPrice|Duration=GTC|ImmediatePayRequired=1|Location=US|PayPalAccepted=1|PayPalEmailAddress=service@buyhardwaresupplies.com|ApplyShippingDiscount=1|ShippingService-1:Option=UPSGround)</TD>
</TR>
</TABLE>

""<BR>
<!--- 
Error Executing Database Query.  
[Macromedia][SequeLink JDBC Driver][ODBC Socket][Microsoft][ODBC SQL Server Driver][SQL Server]Line 5: Incorrect syntax near 'Sold'.  
  
The error occurred in E:\sites\buyHardwareSupplies\testSite\feed_ebay_add.cfm: line 192
 
190 :             [ShippingService-1:Cost]            = '#shippingAmount_s#',
191 :             [ShippingService-1:AdditionalCost]  = '#shippingAmount_add#'
192 :         WHERE [CustomLabel] = '#Trim(stk_num)#'
193 :     </CFQUERY>
194 : </CFLOOP>

 

--------------------------------------------------------------------------------
 
SQLSTATE   42000 
SQL    UPDATE tb_feed_ebay SET [*Category] = '11704', [*Title] = 'LOT of 3 UNITS-Link Fiberglass Engineers Or Blacksmith'', [*Description] = 'Sold as 3 UNITS for 38.97. (1 unit = each). If you''d like to order more than this many units please visit our site or contact us. 15 in.. With epoxy. Replacement handle for SKU # 7072465. Boxed. Manufacturing number (MFG): 423-99. SKU: 7173859. UPC code: 025545423992. Made in United States. Distributed by Link, O P Handle Co, Inc..', [PicURL] = 'http://www.buyhardwaresupplies.com/images/products/newJPGs/71/7173859.jpg', [*StartPrice] = '38.97', [ShippingService-1:Cost] = '7.71', [ShippingService-1:AdditionalCost] = '0.76' WHERE [CustomLabel] = '7173859'  
VENDORERRORCODE   170 
DATASOURCE   bhs_inventory1  --->
 



