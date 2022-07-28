<!--- ==========================================================================

Template:           feed_ebay.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               3/9/2008       

Description:        from feed_shopping.cfm

Notes:              old, see feed_ebay_add.cfm 
                        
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
USE bhs_inventory1
SELECT CAST(ace_retail AS money) AS "ace_retail",
	CAST(each_cost AS money) AS "each_cost", 
	CAST(wgt AS real) AS "wgt",
	stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, prod_grp_cod, dom_qty, uom_text,abb_cntry_name

FROM tb_detail
WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 8.5
AND (uom_text = 'EA' OR uom_text = '') 
AND CAST(wgt AS real) < 45        
AND stk_num IN  (
                SELECT CustomLabel
                FROM tb_feed_ebay
                WHERE [*Category] IS NULL
                ) <!--- 
    SELECT *
    FROM tb_detail
    WHERE stk_num = '7048853'        --->        

</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" --->>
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
                
        Product_Name        = Trim(title_fixed & " (" & Trim(mfr_num) & ") " & omText_fixed);
        category            = '#Trim(q_ebayCategory.vc_ebay_categoryID)#';
        description_fixed   = "Sold as " & rv_OMtext.omText & ". " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & " by " & brand_fixed & ".";
        Image_URL           = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        
        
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
        }
        
        Selling_Price               = finalPrice;

    </CFSCRIPT>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_feed_ebay
        SET 
            [*Category]     = '2033',
            [*Title]        = '#Product_Name#',
            [*Description]  = '#XmlFormat(description_fixed)#',
            [PicURL]        = '#Image_URL#',
            [*StartPrice]   = '#Selling_Price#',
            [ShippingService-1:Cost]            = '#shippingAmount_s#',
            [ShippingService-1:AdditionalCost]  = '#shippingAmount_add#'
        WHERE [CustomLabel] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
ebay done.<BR>
q_allInventory.RecordCount = <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT><BR>
now replace "temp" with:
<TABLE>
<TR>
	<TD STYLE="background-color:yellow">*Action(SiteID=US|Country=US|Currency=USD|Version=403|CC=UTF-8|Quantity=1003|Condition=New|Format=StoresFixedPrice|Duration=GTC|ImmediatePayRequired=1|Location=US|PayPalAccepted=1|PayPalEmailAddress=service@buyhardwaresupplies.com|ApplyShippingDiscount=1|ShippingService-1:Option=UPSGround)</TD>
</TR>
</TABLE>

""<BR>




