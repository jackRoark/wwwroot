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
USE bhs_inventory1
SELECT CAST(ace_retail AS money) AS "ace_retail",
	CAST(each_cost AS money) AS "each_cost", 
	CAST(wgt AS real) AS "wgt",
	stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, prod_grp_cod, dom_qty, uom_text

FROM tb_detail
WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 8.5
AND (uom_text = 'EA' OR uom_text = '') 
AND CAST(wgt AS real) < 45        
AND stk_num IN   (
                        SELECT ProductPartNumber
                        FROM tb_feed_ebay_products
                        WHERE UnitCost IS NULL
                        )

</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!---  STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#" --->>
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
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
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
        UPDATE tb_feed_ebay_products
        SET [*ProductName]          = '#Product_Name#',
            [UnitCost]                 = '#Selling_Price#'
         WHERE [ProductPartNumber] = '#Trim(stk_num)#'
    </CFQUERY>
</CFLOOP>
ebay products are done.  now do listings.
