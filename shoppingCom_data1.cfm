<!--- ==========================================================================

Template:           shoppingCom_data1.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/5/2004 

Description:        

Notes:              copied from yahoo-data5.cfm

                    this one I open in excel, save and send excel file 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

<CFQUERY NAME="q_yahoo" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM temp2
</CFQUERY>
<!---
<CFQUERY NAME="q_profit" DATASOURCE="#application.bhs_inventory1#">
    SELECT CAST(ace_retail AS money) AS "ace_retail",
           CAST(each_cost AS money) AS "each_cost", 
           CAST(wgt AS real) AS "wgt",
           stk_num, itm_graph_num, vendor_no, mfr_num, upc, comdtygrp_num, merch_cls_code, prod_grp_cod
    FROM tb_detail
    WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 20.00
    AND uom_text = 'EA'
    AND CAST(wgt AS real) < 20
	AND itm_graph_num LIKE '4_____' 
</CFQUERY>--->

<!---delimiter--->
<CFSET d = "~">
        
<CFSAVECONTENT variable="content"><CFOUTPUT>mpn#d#upc#d#manufacturer#d#product name#d#product description#d#price#d#stock#d#stock description#d#product url#d#image url#d#category#d#shopping rate#d#shopping weight#d#zip code#d#age range#chr(13)##chr(10)#</CFOUTPUT>
<CFLOOP QUERY="q_yahoo">   
    <!---skip items with no images--->
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
    <CFIF (rv_newWidthOrHeight.newHeight NEQ "none") AND (rv_newWidthOrHeight.type EQ "jpg")>
    
    <!---some per-item queries needed------------------------------------------>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(300, 0, 0, 0)#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_yahoo.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_yahoo.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_yahoo.prod_grp_cod#'
    </CFQUERY>            
    <!---vendor--->
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(300, 0, 0, 0)#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = '#q_yahoo.vendor_no#'
    </CFQUERY>
    <CFSET bullets = getBullets(stk_num)>
      
    <CFSCRIPT>
        //required--------------------
/*1*/   code                    = Trim(stk_num);
/*2*/   name                    = bullets.firstBullet;
        description             = bullets.periodSeparated;
        price                   = DecimalFormat(ace_retail);
        product_url             = "http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&m=y1&itemNumber=" & Trim(stk_num);
        merchant_site_category  = TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
        medium                  = ""; //blank (CDs, etc)
        //recommeded fields ----------
        image_url               = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        //universal identifiers ------ 
        upc                     = upc;
        isbn                    = "";//blank (books)
        brand                   = Trim(titleCase(q_vendor.vendorname));
        manufacturer            = Trim(titleCase(q_vendor.vendorname));
        manufacturer_part_no    = Trim(mfr_num);
        model_no                = Trim(mfr_num);
        ean                     = "0" & upc;
        //products details -----------    
        classification          = "new";
        condition               = "new";
        gender                  = "";
        age_group               = "";
        age_range               = "";
        size                    = "";
        nrf_size                = "";
        color                   = "";
        nrf_color               = "";
        //products offers ------------   
        sale_price              = Replace(fixPrice(1,each_cost,ace_retail), "$",  "" );
        msrp                    = ace_retail;
        in_stock                = "yes";
        availability            = "Usually ships within 24 hours.";
        promo_text              = "Free UPS® shopping on all orders!";
        //group 6 --------------------
        shopping_price          = 0.00;
        shopping_weight         = NumberFormat(wgt, "0.0");
        shopping_surcharge      = 0.00;
/*33*/  shopping_class          = "";//blank (media)


        mpn                 = Trim(mfr_num);
        upc                 = upc;
        manufacturer        = Trim(titleCase(q_vendor.vendorname));
        product_name        = bullets.firstBullet;
        product_description = Left(bullets.periodSeparated, 1024);
        price               = fixPrice(1,each_cost,ace_retail,"dontFormat");
        stock               = "Y";
        stock_description   = Left("New. Ships in 24 hrs.", 21);
        product_url         = "http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&m=s1&itemNumber=" & Trim(stk_num);
        image_url           = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        category            = TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
        shopping_rate       = 0;
        //optional
        shopping_weight     = NumberFormat(wgt, "0.0");
        zip_code            = "";
        age_range           = "";
    </CFSCRIPT>
<!---can't have space on the left--->
<CFOUTPUT>#mpn##d##upc##d##manufacturer##d##product_name##d##product_description##d##price##d##stock##d##stock_description##d##product_url##d##image_url##d##category##d##shopping_rate##d##shopping_weight##d##zip_code##d##age_range##chr(13)##chr(10)#</CFOUTPUT>
</CFIF>
</CFLOOP>
</CFSAVECONTENT>

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
	<CFFILE ACTION="WRITE" FILE="C:\buyHardwareSupplies\marketing\shopping.com\shoppingCom_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">
<CFELSE>
	<CFFILE ACTION="WRITE" FILE="G:\inetpub\wwwroot\buyHardwareSupplies\marketing\shopping.com\shoppingCom_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">
</CFIF>