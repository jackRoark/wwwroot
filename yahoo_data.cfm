
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">

<CFQUERY NAME="q_profit" DATASOURCE="#application.bhs_inventory1#">
    SELECT CAST(ace_retail AS money) AS "price",
           CAST(each_cost AS money) AS "cost", 
           CAST(wgt AS real) AS "weight",
           description, stk_num, upc, itm_graph_num           
    FROM tb_detail
    WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 50.00
    AND uom_text = 'EA'
    AND CAST(wgt AS real) < 20
    ORDER BY "weight" <!---DESC--->
</CFQUERY><!---
<CFDUMP VAR="#q_profit#">--->
<STYLE>
TD{font-family:tahoma;font-size:11px;padding:2;border-bottom:1px solid gray}
</STYLE>

<!---NEXT N ----------------------------------------------- --->
<!--- Number of rows to display per Next/Back page  --->
<CFSET RowsPerPage = 100>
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
	<TD ALIGN="right">ace_retail</TD>
	<TD ALIGN="right">each_cost</TD>
    <TD ALIGN="right">myRetail</TD>
	<TD ALIGN="right">profit</TD>
	<TD>description</TD>
	<TD>weight</TD>
	<TD>image</TD>
	<TD>stk_num</TD>
</TR>
<CFOUTPUT QUERY="q_profit" StartRow="#URL.StartRow#" MAXROWS="#RowsPerPage#">
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
    <CFIF (rv_newWidthOrHeight.newHeight NEQ "none") AND (rv_newWidthOrHeight.type EQ "jpg")>
        <TR>
        	<TD ALIGN="right" STYLE="color:navy">#DecimalFormat(price)#</TD>
        	<TD ALIGN="right">#DecimalFormat(cost)#</TD>
            
            <TD ALIGN="right" STYLE="color:navy">#fixPrice(1,cost,price)#</TD>
            
            <CFSET profit = price - cost>
        	<TD ALIGN="right" STYLE="color:darkred">#DecimalFormat(profit)#</TD>
        
        	<TD STYLE="color:navy">#description#</TD>
        	<TD>#weight#</TD>
            
            <!---use this function here each time to see if image exists--->
        	<TD>#rv_newWidthOrHeight.newHeight#</TD>
            
            <TD><A HREF="hardware_supplies.cfm?t=5&itemNumber=#stk_num#">#stk_num#</A></TD>
        </TR>
    </CFIF>
</CFOUTPUT>
</TABLE>

