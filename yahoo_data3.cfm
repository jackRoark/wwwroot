<!--- ==========================================================================

Template:           yahoo_data3.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/26/2004 

Description:        for making data.txt for yahoo Product Feed  

Notes:              this one's comma delimited for importing into excel 
                        
=========================================================================== --->

<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

<CFQUERY NAME="q_profit" DATASOURCE="#application.bhs_inventory1#">
    SELECT CAST(ace_retail AS money) AS "price",
           CAST(each_cost AS money) AS "cost", 
           CAST(wgt AS real) AS "weight",
           description, stk_num, upc, itm_graph_num, vendor_no, mfr_num, upc, comdtygrp_num, merch_cls_code, prod_grp_cod
    FROM tb_detail
    WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 50.00
    AND uom_text = 'EA'
    AND CAST(wgt AS real) < 20
    ORDER BY "weight"
</CFQUERY>
        code~ 
        name~ 
        description~ 
        price~ 
        product-url~ 
        merchant-site-category~ 
        medium~ 
        image-url~ 
        upc~ 
        isbn~ 
        brand~ 
        manufacturer~ 
        manufacturer-part-no~ 
        model-no~ 
        ean~ 
        classification~ 
        condition~ 
        gender~ 
        age-group~ 
        age-range~ 
        size~ 
        nrf-size~ 
        color~ 
        nrf-color~ 
        msrp~ 
        in-stock~ 
        availability~ 
        promo-text~ 
        shipping-price~ 
        shipping-weight~ 
        shipping-surcharge~ 
        shipping-class<BR>
        
<CFLOOP QUERY="q_profit">
                
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
    <CFIF (rv_newWidthOrHeight.newHeight NEQ "none") AND (rv_newWidthOrHeight.type EQ "jpg")>
        
        <CFSET urlproduct = "http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&m=y1&itemNumber=" & stk_num>
        <CFSET urlImage   = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath>
        <CFSET bullets              = getBullets(stk_num)>
        <CFSET firstBullet          = bullets.firstBullet>
        <CFSET descriptionBullets   = bullets.periodSeparated>
        <CFSET myRetail = Replace(fixPrice(1,cost,price), "$",  "" )>
        <CFSET msrp = DecimalFormat(price)>
        
        <!---cookieCrumb
        comDesc, merchDesc, prodDesc from comID, merchID, prodID--->
        <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
            SELECT commGrp_desc, merchCls_desc, prodGrp_desc
            FROM tb_commGrp, tb_merchCls, tb_prodGrp
            WHERE commGrp_id = '#q_profit.comdtygrp_num#'
            AND tb_merchCls.merchCls_id = '#q_profit.merch_cls_code#'
            AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
            AND prodGrp_id = '#q_profit.prod_grp_cod#'
        </CFQUERY>
        <CFOUTPUT QUERY="q_cookieCrumb">
            <CFSET cookieCrumb = TitleCase( Trim(commGrp_desc) & " > " & Trim(merchCls_desc) & " > " & Trim(prodGrp_desc) & " >")>
        </CFOUTPUT>
              
        <!---vendor--->
        <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
            SELECT vendorName
            FROM tb_vendorNumNam
            WHERE vendorNumber = '#q_profit.vendor_no#'
        </CFQUERY>    
        
        <!---EAN--->
        <CFSET ean = "0" & upc>
        <CFOUTPUT>
                #stk_num#~
            	#firstBullet#~
            	#descriptionBullets#~
            	#myRetail#~
            	#urlproduct#~
            	#cookieCrumb#~        
            	~
            	#urlImage#~
            	#upc#~        
            	~
            	#titleCase(q_vendor.vendorname)#~
            	#titleCase(q_vendor.vendorname)#~
            	#mfr_num#~
            	#mfr_num#~
            	#ean#~
            	new~
            	new~        
            	~        
            	~        
            	~        
            	~        
            	~        
            	~        
            	~
            	#msrp#~
            	yes~
            	Usually ships within 24 hours.~
            	Free UPS® shipping on all orders!~
            	0.00~
            	#weight#~
            	0.00~    
                
            	<BR>
        </CFOUTPUT>
    </CFIF>
</CFLOOP>