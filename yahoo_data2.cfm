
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
<STYLE>
TD{font-family:tahoma;font-size:11px;padding:2;border-bottom:1px solid gray;white-space: nowrap }
</STYLE>

<!---NEXT N ----------------------------------------------- --->
<!--- Number of rows to display per Next/Back page  --->
<CFSET RowsPerPage = 50>
<!--- What row to start at? Assume first by default --->
<CFPARAM NAME="URL.StartRow" DEFAULT="1" TYPE="numeric">
<!--- We know the total number of rows from query   --->
<CFSET TotalRows = q_profit.RecordCount>
<!--- Last row is RowsPerPage rows past the starting row, or --->
<!--- total number of query rows, whichever is less --->
<CFSET EndRow = Min(URL.StartRow + RowsPerPage - 1, TotalRows)>
<!--- Next button goes to 1 past current end row  --->
<CFSET StartRowNext = EndRow + 1>
<!--- Back button goes back N rows from start row --->
<CFSET StartRowBack = URL.StartRow - RowsPerPage>
    
<CFOUTPUT>Displaying items #URL.StartRow# - #EndRow# out of #TotalRows#</CFOUTPUT>            
<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
<TR>
    <TR>
        <TD>code</TD> 
        <TD>name</TD> 
        <TD>description</TD> 
        <TD>price</TD> 
        <TD>product-url</TD> 
        <TD>merchant-site-category</TD> 
        <TD>medium</TD> 
        <TD>image-url</TD> 
        <TD>upc</TD> 
        <TD>isbn</TD> 
        <TD>brand</TD> 
        <TD>manufacturer</TD> 
        <TD>manufacturer-part-no</TD> 
        <TD>model-no</TD> 
        <TD>ean</TD> 
        <TD>classification</TD> 
        <TD>condition</TD> 
        <TD>gender</TD> 
        <TD>age-group</TD> 
        <TD>age-range</TD> 
        <TD>size</TD> 
        <TD>nrf-size</TD> 
        <TD>color</TD> 
        <TD>nrf-color</TD> 
        <TD>msrp</TD> 
        <TD>in-stock</TD> 
        <TD>availability</TD> 
        <TD>promo-text</TD> 
        <TD>shipping-price</TD> 
        <TD>shipping-weight</TD> 
        <TD>shipping-surcharge</TD> 
        <TD>shipping-class</TD> 	
    </TR>
</TR>
<CFLOOP QUERY="q_profit" StartRow="#URL.StartRow#" ENDROW="#EndRow#">
                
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
            <TR>
                <TD>#stk_num#</TD>
            	<TD>#firstBullet#</TD>
            	<TD>#descriptionBullets#</TD>
            	<TD>#myRetail#</TD>
            	<TD>#urlproduct#</TD>
            	<TD>#cookieCrumb#</TD>        
                <!---blank--->
            	<TD></TD>
            	<TD>#urlImage#</TD>
            	<TD>#upc#</TD>        
                <!---blank--->
            	<TD></TD>
            	<TD>#titleCase(q_vendor.vendorname)#</TD>
            	<TD>#titleCase(q_vendor.vendorname)#</TD>
            	<TD>#mfr_num#</TD>
            	<TD>#mfr_num#</TD>
            	<TD>#ean#</TD>
            	<TD>new</TD>
            	<TD>new</TD>        
                <!---blank--->
            	<TD></TD>        
                <!---blank--->
            	<TD></TD>        
                <!---blank--->
            	<TD></TD>        
                <!---blank--->
            	<TD></TD>        
                <!---blank--->
            	<TD></TD>        
                <!---blank--->
            	<TD></TD>        
                <!---blank--->
            	<TD></TD>
            	<TD>#msrp#</TD>
            	<TD>yes</TD>
            	<TD>Usually ships within 24 hours.</TD>
            	<TD>Free UPS® shipping on all orders!</TD>
            	<TD>0.00</TD>
            	<TD>#weight#</TD>
            	<TD>0.00</TD>        
                <!---blank--->
            	<TD></TD>	
            </TR>
        </CFOUTPUT>
    </CFIF>
</CFLOOP>
</TABLE>

<DIV ALIGN="center" STYLE="width:500"><CFINCLUDE TEMPLATE="NextNIncludeBackNext.cfm"></DIV>
