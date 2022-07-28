<!--- ==========================================================================

Template:           4.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/23/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFPARAM NAME="SESSION.view" DEFAULT="gridView">

<TABLE CELLPADDING="5" CELLSPACING="0" BORDER="0" WIDTH="570">
    <TR>
        <!---header - this prod group--->
        <TD COLSPAN="2">
            <SPAN CLASS="header"><CFOUTPUT>#thisHeader#</CFOUTPUT></SPAN><BR><BR>
            <CFOUTPUT>Displaying items #URL.StartRow# - #EndRow# out of #TotalRows#</CFOUTPUT></TD>
        <TD COLSPAN="2" ALIGN="right">
            <DIV ALIGN="right" STYLE="text-align:left;width:180;border:1px solid navy;padding:6">
            <CFOUTPUT><!---
            <INPUT TYPE="radio" NAME="radio_view" VALUE="asdf"><A HREF="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&view=listViewS" CLASS="content">List View (show images)</A><BR>
            ---><INPUT TYPE="radio" NAME="radio_view"<CFIF SESSION.view IS "listViewH"> CHECKED</CFIF> ONCLICK="javascript:location.href='hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&view=listViewH'"><A HREF="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&view=listViewH" CLASS="content">List View (hide images)</A><BR>
            <INPUT TYPE="radio" NAME="radio_view"<CFIF SESSION.view IS "gridView"> CHECKED</CFIF> ONCLICK="javascript:location.href='hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&view=gridView'"><A HREF="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&view=gridView" CLASS="content">Grid View (show images)</A><BR>
            </CFOUTPUT>
            </DIV></TD>
    </TR>
    
    <CFSET thisInclude = "4_" & #thisView# & ".inc">
    <CFINCLUDE TEMPLATE="#thisInclude#">

    <!--- Provide Next/Back links --->
    <TR>
        <TD COLSPAN="2">
        <CFOUTPUT>
          <!--- Show link for Back, if appropriate --->
          <CFIF StartRowBack GT 0>
            <A HREF="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&StartRow=#StartRowBack#">
              previous #RowsPerPage# items</A>
          </CFIF>
          </TD>
          
        <TD COLSPAN="2" ALIGN="right">
          <!--- Show link for Next, if appropriate --->
          <CFIF StartRowNext LTE TotalRows>
            <A HREF="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&StartRow=#StartRowNext#">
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
              &nbsp;&nbsp;<A HREF="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&StartRow=#PageRow#" CLASS="link">#PageRow# - #lastPageRow#</A>&nbsp;&nbsp;
            </CFOUTPUT>  
          </CFIF>
        
          <!--- Increment ThisPage variable --->
          <CFSET ThisPage = ThisPage + 1>
        </CFLOOP>
    </DIV>
</CFIF>