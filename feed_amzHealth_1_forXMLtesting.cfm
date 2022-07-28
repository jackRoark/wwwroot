<!--- ==========================================================================

Template:           feed_amzTools.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               6/5/2006   

Description:        for making feed for amz seller central

Notes:              fix is updating StandardProductID and ProductIDType
                        
=========================================================================== --->
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets_amz.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_amzSearchTerms.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">

<CFSET batchNumber_start = 1>
<CFSET batchNumber_finish = 10>
<CFSET cacheDays = "#CreateTimeSpan(1, 0, 0, 0)#">

<!---first delete old data and populate with constants using this stored procedure---><!---
<CFSTOREDPROC PROCEDURE="spp_froogleFeed" DATASOURCE="#application.bhs_inventory1#">--->

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#"><!---
    SELECT *
    FROM  tb_detail
    WHERE merch_cls_code IN (                        
                            SELECT merchCls_id
                            FROM tb_merchCls_AMZ
                            WHERE vc_template LIKE 'Health%'
                        )--->
    SELECT *
    FROM  tb_detail
    WHERE stk_num = '4293189'
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!--- STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"--->>
    
    
    <!---some per-item queries needed------------------------------------------>
    <!---vendor--->
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1_AMZ#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFQUERY name="q_itemType" datasource="#application.bhs_inventory1_AMZ#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vc_template, vc_itemType
        FROM tb_merchCls_AMZ
        WHERE merchCls_id = #q_allInventory.merch_cls_code#
    </CFQUERY>
    <CFSET bullets = getBullets(stk_num)>
    <CFSET this_searchTerms = makeSearchTerms(bullets.periodSeparated)>
    <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed")><!---
    <CFIF rv_newWidthOrHeight.newHeight IS "none">
        <CFSET this_imageURL = "">
    <CFELSE>--->
        <CFSET this_imageURL = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath><!---
    </CFIF>---><!---
    <CFSET finalPrice = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat")>
    <CFSET shipText = IIf(finalPrice GT 49.99,  DE("FREE SHIPPING! "),  DE(""))>--->
    <CFSET omText_fixed = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""))>
    
      
    <CFSCRIPT>
        //Required Data Fields--------------------
        /*product_url            = "http://www.buyhardwaresupplies.com/?t=5&m=g1&itemNumber=" & Trim(stk_num);
        name                = Left(bullets.firstBullet,80);
        fullDescription        = omText & shipText & bullets.periodSeparated;
        price                = finalPrice;*/
        //image_url            = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;/*
        //category            = TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
        //category            = Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc);
        //Additional Data Fields------------------
        //shipping            = IIf(price GT 50.00,  DE("0.00"),  DE("application.shippingStandard_flat"));
        brand                 = Trim(titleCase(q_vendor.vendorname));
        //brand                 = Trim(q_vendor.vendorname);*/
        country                 = Trim(titleCase(abb_cntry_name));
        
        /*---- in INSERT  -------------------------
        SKU 
        ManufacturerPartNumber
        ShippingWeight*/
        
        /*-- in UPDATE  ------------------------
        ShippingWeightUnitOfMeasure
        LaunchDate
        ConditionType
        Quantity
        ProductTaxCode*/
        
        //for SECOND BATCH  -------------------------
        //----StandardProductID
        //--ProductIDType
        
        //ProductName         = Left(Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") " & omText_fixed, 100);
        otherProductName    = Left(fixDescription(description) & Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") " & omText_fixed, 100);
       
        
        Manufacturer        = Left(Trim(titleCase(q_vendor.vendorname)),50);
                
        BulletPoint1        = bullets.1;
        BulletPoint2        = bullets.2;
        BulletPoint3        = bullets.3;
        BulletPoint4        = bullets.4;
        BulletPoint5        = bullets.5;
        
        //thisDescription     = Replace(Left(bullets.periodSeparated & " Made in " & country & " by " & brand & ". Sold as " & rv_OMtext.omText & ".", 2000),"..",  "." ,  "ALL" );
        otherDescription     = Replace(fixDescription(description) & Left(bullets.periodSeparated & " Made in " & country & " by " & brand & ". Sold as " & rv_OMtext.omText & ".", 2000),"..",  "." ,  "ALL" );
                        
        ItemType            = Trim(q_itemType.vc_itemType);
        
        SearchTerms1        = this_searchTerms.1;
        SearchTerms2        = this_searchTerms.2;
        SearchTerms3        = this_searchTerms.3;
        SearchTerms4        = this_searchTerms.4;
        SearchTerms5        = this_searchTerms.5;
        
        MainImageURL        = this_imageURL;
                
        ItemPrice           = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
        
    </CFSCRIPT>
    <CFDUMP VAR="#variables#">
        <!--- 
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1_AMZ#">
        UPDATE tb_feedAmzHealth_1
        SET 
        
        <!---only used for when need to insert UPC---><!---
        StandardProductID  = '#upc#',
        ProductIDType = 'UPC',--->
                
        title  = '#otherProductName#',
        manufacturer = '#Manufacturer#',
            
        [bullet-point1] = '#BulletPoint1#',
        [bullet-point2] = '#BulletPoint2#',
        [bullet-point3] = '#BulletPoint3#',
        [bullet-point4] = '#BulletPoint4#',
        [bullet-point5] = '#BulletPoint5#',
        
        description  = '#otherDescription#',
                
        [item-type] = '#ItemType#',
       
        [search-terms1] = '#SearchTerms1#',
        [search-terms2] = '#SearchTerms2#',
        [search-terms3] = '#SearchTerms3#',
        [search-terms4] = '#SearchTerms4#',
        [search-terms5] = '#SearchTerms5#',
        
        [main-image-url] = '#MainImageURL#',
        [item-price]    = '#ItemPrice#'
        
        WHERE sku = #stk_num#
    </CFQUERY> --->
</CFLOOP>

