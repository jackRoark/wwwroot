<!--- ==========================================================================

Template:           4.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        A product group

Notes:              
                        
=========================================================================== --->

<CFPARAM NAME="merchCls_id" DEFAULT="100">
<CFPARAM NAME="prodGrp_id" DEFAULT="01">

<!---left nav--->
<CFQUERY NAME="q_productGroups" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM tb_prodGrp
    WHERE merchCls_id = '#merchCls_id#'
    ORDER BY prodGrp_desc
</CFQUERY>

<!---thumbs--->
<CFQUERY NAME="q_aProductGroup" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM tb_detail, tb_itemGraphic
    WHERE merch_cls_code = '#merchCls_id#'
    AND prod_grp_cod = '#prodGrp_id#'
    AND prod_grp_cod = '#prodGrp_id#'
    AND aceNumber = stk_num
    ORDER BY description
</CFQUERY>

<!---cookieCrumb
comDesc, merchDesc, prodDesc from comID, merchID, prodID--->
<CFQUERY NAME="cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT commGrp_desc, merchCls_desc, prodGrp_desc
    FROM tb_commGrp, tb_merchCls, tb_prodGrp
    WHERE commGrp_id = '#q_aProductGroup.comdtygrp_num#'
    AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
    AND tb_prodGrp.merchCls_id = '#merchCls_id#'
    AND prodGrp_id = '#prodGrp_id#'
</CFQUERY>


<!--- Number of rows to display per Next/Back page  --->
<CFSET RowsPerPage = 12>
<!--- What row to start at? Assume first by default --->
<CFPARAM NAME="URL.StartRow" DEFAULT="1" TYPE="numeric">

<!--- We know the total number of rows from query   --->
<CFSET TotalRows = q_aProductGroup.RecordCount>
<!--- Last row is RowsPerPage rows past the starting row, or --->
<!--- total number of query rows, whichever is less --->
<CFSET EndRow = Min(URL.StartRow + RowsPerPage - 1, TotalRows)>
<!--- Next button goes to 1 past current end row  --->
<CFSET StartRowNext = EndRow + 1>
<!--- Back button goes back N rows from start row --->
<CFSET StartRowBack = URL.StartRow - RowsPerPage>



<CFINCLUDE TEMPLATE="head.inc">
<BODY>

<HR>

<!---cookieCrumb--->
<CFOUTPUT QUERY="cookieCrumb">
    <A HREF="1.cfm">Home</A>&nbsp;&nbsp;>&nbsp;
    <A HREF="2.cfm?commGrp_id=#q_aProductGroup.comdtygrp_num#">#Trim(TitleCase(commGrp_desc))#</A>&nbsp;&nbsp;>&nbsp;
    <A HREF="3.cfm?merchCls_id=#q_aProductGroup.merch_cls_code#">#Trim(TitleCase(merchCls_desc))#</A>&nbsp;&nbsp;>&nbsp;
    <B>#Trim(TitleCase(prodGrp_desc))#</B>
</CFOUTPUT>
<BR><BR>
<TABLE CELLPADDING="10" CELLSPACING="0" BORDER="1" WIDTH="600">
    <TR>
        <!---left nav--->
        <TD ROWSPAN="7432" VALIGN="top">
           <B><CFOUTPUT>#TitleCase(cookieCrumb.merchCls_desc)#</CFOUTPUT></B><BR>
            <CFOUTPUT QUERY="q_productGroups">
                &nbsp;&nbsp;<A HREF="4.cfm?merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#" CLASS="leftNav<CFIF prodGrp_desc IS cookieCrumb.prodGrp_desc>_on</CFIF>">#TitleCase(prodGrp_desc)#</A><BR>
            </CFOUTPUT>
            <IMG SRC="images/blankRed.gif" WIDTH="150" HEIGHT="1" ALT="" BORDER="0">
        </TD><TR>
        <!---header - this prod group--->
        <TD COLSPAN="4">
            <SPAN CLASS="header"><CFOUTPUT>#TitleCase(cookieCrumb.prodGrp_desc)#</CFOUTPUT></SPAN><BR><BR>
            <CFOUTPUT>Displaying items #URL.StartRow# - #EndRow# out of #TotalRows#</CFOUTPUT></TD>	
</TR>

<CFLOOP QUERY="q_aProductGroup" StartRow="#URL.StartRow#" ENDROW="#EndRow#">
    <CFOUTPUT>
        <!---get path of this image--->
        <CFIF (#Mid(itm_graph_num, "1", "1")# IS "1") OR (#Mid(itm_graph_num, "1", "1")# IS "2")>
            <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\GIFs\" & itm_graph_num & ".gif">
            <CFSET thisImageVirtualPath = "images/products/GIFs/" & itm_graph_num & ".gif">
        <CFELSE>
            <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\JPGs\" & Mid(itm_graph_num, "1", "2") & "\" & Mid(itm_graph_num, "3", "2") & "\" & q_aProductGroup.itm_graph_num & ".JPG">
            <CFSET thisImageVirtualPath = "images/products/JPGs/" & Mid(itm_graph_num, "1", "2") & "/" & Mid(itm_graph_num, "3", "2") & "/" & itm_graph_num & ".JPG">
        </CFIF>
        <!---enter max width and height to return new proportionate dimensions--->
        <CFINVOKE COMPONENT="cfc_getImageSize" METHOD="function_makeThumbnailDimensions" RETURNVARIABLE="rv_newWidthOrHeight" 
            arg_fileLocation = "#thisImagePhysicalPath#"
            arg_maxWidth = "121" 
            arg_maxHeight = "100">
            
                <TD ALIGN="center" VALIGN="top">
                    <IMG SRC="images/blankRed.gif" WIDTH="121" HEIGHT="1" ALT="" BORDER="0">
                    <CFQUERY name="q_longDesc" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                        SELECT bullet_text
                        FROM tb_longDesc
                        WHERE ace_sku = '#stk_num#'
                        ORDER BY sequence_number
                    </CFQUERY>
                    <CFSET list_bullets = ValueList(q_longDesc.bullet_text, " ")>
                    <CFIF rv_newWidthOrHeight.newHeight IS "none">
                        <DIV ALIGN="center" STYLE='width:100;height:100;font-family:"MS Sans Serif";font-size:10px;border:1px solid black'><BR><BR>Image<BR>coming<BR>soon!<BR><BR><A HREF="javascript:void(0)" CLASS="link">(more info)</A></DIV><BR>
                        <CFELSE>
                        <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#"><A HREF="5.cfm?itemNumber=#stk_num#"><IMG SRC="#thisImageVirtualPath#" ALT="#description#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></A></DIV><BR>
                    </CFIF>
                    #TitleCase(SpanExcluding(list_bullets, "*"))#<BR>
                    <!---display last line which is usually size--->
                    <CFLOOP QUERY="q_longDesc" STARTROW="#q_longDesc.RecordCount#">#Replace( bullet_text, "*",  "" ,  "ALL" )#</CFLOOP><BR>
                    #DollarFormat(each_cost)#
                </TD>
        <CFIF NOT CurrentRow Mod 4>
           </TR></TR>
        </CFIF>
    </CFOUTPUT>
</CFLOOP>

<!--- Provide Next/Back links --->
<TR>
    <TD COLSPAN="2">
    <CFOUTPUT>
      <!--- Show link for Back, if appropriate --->
      <CFIF StartRowBack GT 0>
        <A HREF="4.cfm?merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&StartRow=#StartRowBack#">
          previous #RowsPerPage# items</A>
      </CFIF>
      </TD>
      
    <TD COLSPAN="2" ALIGN="right">
      <!--- Show link for Next, if appropriate --->
      <CFIF StartRowNext LTE TotalRows>
        <A HREF="4.cfm?merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&StartRow=#StartRowNext#">
          Next #RowsPerPage# items</A>
      </CFIF></TD>
    </CFOUTPUT>
</TR>

</TABLE>
<!---from NextNIncludeBackNext.cfm and NextNIncludePageLinks.cfm--->
<CFIF TotalRows GT RowsPerPage>
    <DIV ALIGN="center">
        Jump to a page:
        <!--- Simple "Page" counter, starting at first "Page" --->
        <CFSET ThisPage = 1>
        
        <!--- Loop thru row numbers, in increments of RowsPerPage --->
        <CFLOOP FROM="1" TO="#TotalRows#" STEP="#RowsPerPage#" INDEX="PageRow">
          <!--- Detect whether this "Page" currently being viewed --->
          <CFSET IsCurrentPage = (PageRow GTE URL.StartRow) AND (PageRow LTE EndRow)>
          <!---get last number on page--->
            <CFSET lastPageRow = PageRow + RowsPerPage - 1>
            <CFIF lastPageRow GT TotalRows>
                <CFSET lastPageRow = TotalRows>
            </CFIF>
          <!--- If this "Page" is current page, show without link --->
          <CFIF IsCurrentPage>
            <CFOUTPUT><B STYLE="color:red">#PageRow# - #lastPageRow#</B></CFOUTPUT>  
          <!--- Otherwise, show with link so user can go to page  --->  
          <CFELSE>
            <CFOUTPUT>
              &nbsp;&nbsp;<A HREF="4.cfm?merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&StartRow=#PageRow#" CLASS="link">#PageRow# - #lastPageRow#</A>&nbsp;&nbsp;
            </CFOUTPUT>  
          </CFIF>
        
          <!--- Increment ThisPage variable --->
          <CFSET ThisPage = ThisPage + 1>
        </CFLOOP>
    </DIV>
</CFIF>
<BR><BR>
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1" ALIGN="center">
        <CFOUTPUT QUERY="q_aProductGroup">
    <TR>
                        <TD ALIGN="right">#CurrentRow#</TD>
                        <TD><A HREF="5.cfm?itemNumber=#stk_num#">#description#</A></TD></TR>
        </CFOUTPUT>
</TABLE>
</BODY>