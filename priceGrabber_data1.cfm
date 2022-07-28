<!--- ==========================================================================

Template:           shoppingCom_data1.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/5/2004 

Description:        

Notes:              copied from yahoo-data5.cfm

                    this one I open in excel, save and send excel file 
                    Select “none” as the text qualifier unless quote or 
                    apostrophe marks are around text
                    
                    NO!  shopping.com accepts ~ 
                        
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
<CFSET d = "|">
        
<CFSAVECONTENT variable="content"><CFOUTPUT>MPN/UPC Code#d#Manufacturer#d#Product Name#d#Detailed Description#d#Image URL#d#Referring Product URL#d#Product Condition#d#Availability#d#Selling Price#d#Categorization#d#Shipping costs#chr(13)##chr(10)#</CFOUTPUT>
<CFLOOP QUERY="q_yahoo">   
    <!---skip items with no images--->
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
    <CFIF (rv_newWidthOrHeight.newHeight NEQ "none") AND (rv_newWidthOrHeight.type EQ "jpg")>
    
    <!---some per-item queries needed------------------------------------------>
    <!---vendor--->
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(300, 0, 0, 0)#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = '#q_yahoo.vendor_no#'
    </CFQUERY>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(300, 0, 0, 0)#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_yahoo.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_yahoo.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_yahoo.prod_grp_cod#'
    </CFQUERY>            
    <CFSET bullets = getBullets(stk_num)>
      
    <CFSCRIPT>
        
        MPN_UPC_Code            = Trim(mfr_num);
        Manufacturer            = Trim(titleCase(q_vendor.vendorname));
        Product_Name            = bullets.firstBullet;
        Detailed_Description    = bullets.periodSeparated;
        Image_URL               = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        Referring_Product_URL   = "http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&m=p1&itemNumber=" & Trim(stk_num);
        Product_Condition       = "";
        Availability            = "yes";
        Selling_Price           = fixPrice(1,each_cost,ace_retail,"dontFormat");
        //Categorization        = "Home & Garden";
        Categorization          = TitleCase( Trim(q_cookieCrumb.commGrp_desc) & ">" & Trim(q_cookieCrumb.merchCls_desc) & ">" & Trim(q_cookieCrumb.prodGrp_desc));
        Shipping_costs          = "Free Shipping!";

    </CFSCRIPT>
<!---can't have space on the left--->
<CFOUTPUT>#MPN_UPC_Code##d##Manufacturer##d##Product_Name##d##Detailed_Description##d##Image_URL##d##Referring_Product_URL##d##Product_Condition##d##Availability##d##Selling_Price##d##Categorization##d##Shipping_costs##chr(13)##chr(10)#</CFOUTPUT>
</CFIF>
</CFLOOP>
</CFSAVECONTENT>

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFFILE ACTION="WRITE" FILE="C:\buyHardwareSupplies\marketing\priceGrabber\priceGrabber_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">
<CFELSE>
    <CFFILE ACTION="WRITE" FILE="G:\inetpub\wwwroot\buyHardwareSupplies\marketing\priceGrabber\priceGrabber_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">
</CFIF>