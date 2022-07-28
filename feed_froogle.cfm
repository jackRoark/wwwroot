<!--- ==========================================================================

Template:           froogle_data2.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/8/2005  

Description:        for making buyhardwaresupplies3.txt for froogle feed  

Notes:              update table created with stored procedure 
                        
=========================================================================== --->
<STYLE>BODY{font-size:11px;font-family:'lucida console'}</STYLE>
1234567890123456789012345678901234567890123456798013245679801234567890123456<br />


<TITLE>feed_froogle.cfm</TITLE>
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">

<CFSET cacheDays = "#CreateTimeSpan(1, 0, 0, 0)#">

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT  *
    FROM tb_detail
    WHERE stk_num IN (
                        SELECT [id]
                        FROM tb_froogleFeed
                        WHERE  image_link IS NULL<!--- 
                        WHERE  title IS NOT NULL
                        WHERE id = 3037942
                        WHERE LEN(title) > 70 --->
                        )
</CFQUERY>
<CFLOOP QUERY="q_allInventory">    
    
    <!---some per-item queries needed------------------------------------------>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = #q_allInventory.vendor_no#
    </CFQUERY>
    <!---cookieCrumb--->
    <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
        SELECT commGrp_desc, merchCls_desc, prodGrp_desc
        FROM tb_commGrp, tb_merchCls, tb_prodGrp
        WHERE commGrp_id = '#q_allInventory.comdtygrp_num#'
        AND tb_merchCls.merchCls_id = '#q_allInventory.merch_cls_code#'
        AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
        AND prodGrp_id = '#q_allInventory.prod_grp_cod#'
    </CFQUERY>
    <CFSCRIPT>
        //is this neccessary? doesn't vendorName ALWAYS exist?
        vendorNameExists    = false;
        if(Len(Trim(q_vendor.vendorName)) GT 1){
            vendorName_fixed    = Trim(titleCase(q_vendor.vendorName));
            vendorNameExists    = true;
        }
        bullets             = getBullets(stk_num);
        bullets_fixed       = Replace(bullets.periodSeparated,"..",".","ALL");
        rv_OMtext           = buildOMtext(dom_qty, uom_text);
        MFG                 = Trim(mfr_num);
        country_fixed       = Trim(titleCase(abb_cntry_name));
        
        //<!--- price --->
        this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail, "dontFormat");
        this_price    = this_priceMinUnits.price;
        this_OMretail = this_priceMinUnits.OMretail;
        this_minUnits = this_priceMinUnits.minUnits;
        this_priceForMin = this_price * this_minUnits;
        //<!--- shipping w/ minUnits --->
        shippingAmount_s    = cleanFormat(application.shippingStandard_flat  + (q_allInventory.wgt * application.shippingStandard_lb  * this_minUnits));
        shippingAmount_e    = cleanFormat(application.shippingExpedited_flat + (q_allInventory.wgt * application.shippingExpedited_lb * this_minUnits));
        
        rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
        omText              = IIf(dom_qty GT 1,  DE("(" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ") "),  DE(""));
        //I'm now replacing #s above as well because of gmail: date	Thu, Nov 12, 2009 at 6:40 PM subject	exception at BHS    
        omText_fixed        = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""));
        //adding space here instead of after MFG in title
        if(omText_fixed NEQ ""){
            omText_fixed        = " " & omText_fixed;
        }
        
        vendorBlurb         = '';
        if(vendorNameExists){
            vendorBlurb     = "Distributed by " & vendorName_fixed & ".";
        }

        if(this_minUnits GT 1){
            description_fixed   = this_minUnits & " UNITS at " & this_price &  " per unit. (1 unit = " & rv_OMtext.omText & "). " & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb & " Only $" & shippingAmount_s & " for Standard shipping and $" & shippingAmount_e & " for Expedited in the 48 contiguous United States.  See site for AK & HI rates.";                
        }else{
            description_fixed   = "Sold as " & rv_OMtext.omText & ". "                                                            & bullets_fixed & " Manufacturing number (MFG): " & Trim(MFG) & ". SKU: " & Trim(stk_num) & ". UPC code: " & upc & ". Made in " & country_fixed & ". " & vendorBlurb & " Only $" & shippingAmount_s & " for Standard shipping and $" & shippingAmount_e & " for Expedited in the 48 contiguous United States.  See site for AK & HI rates.";        
        }
        
        title            = Replace(bullets.firstBullet,'"',  '' ,  'all' ) & " (" & MFG & ")" & omText_fixed;
        description_long = description_fixed;
        product_type     = TitleCase( Trim(q_cookieCrumb.commGrp_desc) & " > " & Trim(q_cookieCrumb.merchCls_desc) & " > " & Trim(q_cookieCrumb.prodGrp_desc));
        image_link       = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
        price            = this_price;
        shipping_fixed   = "US:::" & shippingAmount_s & " USD";
    </CFSCRIPT>

    <CFIF Len(title) GT 70>
        
        <!--- remove MFG's parentheses first --->    
        <CFSET title = ReplaceNoCase(title,"(#MFG#)","#MFG#","one")>
        
        <CFIF Len(title) GT 70>
            <!--- replace "each" with "ea" --->
            <CFSET title = ReplaceNoCase(title," each"," ea","one")>
        </CFIF>
        
        <CFIF Len(title) GT 70>
            <!--- replace " & " and  ", " replace with "/" --->
            <CFSET title = Replace(title," & ","/","all")>
            <CFSET title = Replace(title,", ","/","all")>
        </CFIF>
        
        <CFIF Len(title) GT 70>
            <!--- remove "for " --->
            <CFSET title = ReplaceNoCase(title,"for ","","all")>
        </CFIF>
        
        <CFIF Len(title) GT 70>
            <!--- remove "with " --->
            <CFSET title = ReplaceNoCase(title,"with ","","all")>
        </CFIF>

        <CFIF Len(title) GT 70>
            <!--- remove MFG --->    
            <CFSET title = ReplaceNoCase(title,"#MFG#","","one")>
        </CFIF>

        <CFIF Len(title) GT 70>
            <!--- remove brand  --->
            <CFQUERY NAME="q_theBrand" DATASOURCE="#application.bhs_inventory1#">
                SELECT  vc_BrandName
                FROM tb_detail2
                WHERE vc_AceStockNumber = '#q_allInventory.stk_num#'
            </CFQUERY>
            <!--- trim cuz too many trailing spaces in record --->
            <CFSET thisBrand = Trim(q_theBrand.vc_BrandName)>
            <!--- remove its trailing space in title --->
            <CFSET title = ReplaceNoCase(title,"#thisBrand# ","","one")>
        </CFIF>
                    
        <CFLOOP condition="Len(title) GT 70">
            <CFSET title = REReplace(title,".+?\s+","","one")>
        </CFLOOP>
    </CFIF>
    <CFQUERY NAME="u_remaining" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_froogleFeed
        SET title           = '#title#',
            description     = '#description_long#',
            product_type    = '#product_type#',
            image_link      = '#image_link#', 
            price           = '#price#',
            shipping        = '#shipping_fixed#'
        WHERE id = #stk_num#
    </CFQUERY>
</CFLOOP>
done.