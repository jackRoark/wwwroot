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

<CFSET batchNumber_start = 200>
<CFSET batchNumber_finish = 1000>
<CFSET cacheDays = "#CreateTimeSpan(3, 0, 0, 0)#">

<!---first delete old data and populate with constants using this stored procedure---><!---
<CFSTOREDPROC PROCEDURE="spp_froogleFeed" DATASOURCE="#application.bhs_inventory1#">--->

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num IN    (
                        SELECT id
                        FROM tb_froogleFeed
                        WHERE image_link IS NULL
                        )
</CFQUERY>
<CFLOOP QUERY="q_allInventory"<!--- STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#"--->>
    
    
    <!---some per-item queries needed------------------------------------------>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>
    <!---vendor--->
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <CFSCRIPT>
        bullets             = getBullets(stk_num);
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        finalPrice          = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat");
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #rv_OMtext.OMtext# & ") "),  DE(""));    
        labels_raw          = LCase( Trim(q_cookieCrumb.commGrp_desc) & "," & Trim(q_cookieCrumb.merchCls_desc) & "," & Trim(q_cookieCrumb.prodGrp_desc)) & "," & bullets.firstBullet & "," & bullets.remainingBullets;
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""));
        country             = Trim(titleCase(abb_cntry_name));
        vendorName          = Trim(titleCase(q_vendor.vendorname));
        shippingAmount_s    = application.shippingStandard_flat + (q_allInventory.wgt * application.shippingStandard_lb);
        shippingAmount_e    = 9.95 + (q_allInventory.wgt * application.shippingExpedited_lb);
        

          
        title               = Left(      Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
        this_description    = Replace(bullets.periodSeparated & "Made in " & country & " by " & vendorName & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL");
        if(Trim(bullets.firstBullet) IS ""){
            title               = Left(fixDescription(description) & " (" & Trim(mfr_num) & ") " & omText_fixed, 80);
            this_description    = Replace(fixDescription(description) & ". Made by " & vendorName & ". Sold as " & rv_OMtext.omText & ".","..",  "." ,  "ALL" );
        }        
      //link
        image_link          = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
      //id 
      //expiration_date
      //label               = makeKewordList(labels_raw, "10");
        
        brand               = "#vendorName#";
      //condition
      //currency
      //delivery_notes
        manufacturer        = "#vendorName#";
      //manufacturer_id 
      
      //model_number
      //payment_accepted  
        price               = finalPrice;
        product_type        = "#Trim(titleCase(q_cookieCrumb.commGrp_desc))#";
      //upc
      //weight 
       
        shipping            = "US:Standard:" & #cleanFormat(shippingAmount_s)# & "US:Expedited:#cleanFormat(shippingAmount_e)#";
      //language
    </CFSCRIPT>
        
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_froogleFeed
        SET title           = '#title#',
            description     = '#this_description#',
            image_link      = '#image_link#',<!--- 
            label           = '#label#',        --->
            
            brand           = '#brand#',
            manufacturer    = '#manufacturer#',  
            price           = '#price#',
            product_type    = '#product_type#',
            
            shipping        = '#shipping#'
        WHERE id = #stk_num#
    </CFQUERY>
</CFLOOP>
done.