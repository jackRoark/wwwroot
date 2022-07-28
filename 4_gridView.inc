<!--- ==========================================================================

Template:           4_gridView.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               8/23/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<STYLE>
.gridView_cell_descName{padding-left:4;padding-right:4;}
.gridView_name{font-weight:bold;text-decoration:none}
A.gridView_name:hover{text-decoration:underline}
A.gridView_desc:link,A.gridView_desc:visited{text-decoration:none;color:black}
A.gridView_desc:hover{text-decoration:underline;color:red}

A.gridView_price:link,A.gridView_price:visited{text-decoration:none;color:darkred;font-weight:bold}
A.gridView_price:hover{text-decoration:underline;color:red}

.gridView_qty
</STYLE>
<TR>
    <CFLOOP QUERY="q_aProductGroup" StartRow="#URL.StartRow#" ENDROW="#EndRow#">
        <CFOUTPUT>
            <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"121","100")>
            <CFSET rv_OMtext           = buildOMtext(dom_qty, uom_text)>
            
            <TD ALIGN="center" VALIGN="top">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="border:1px solid ##999999" WIDTH="1">
                    <TR>
                        <TD WIDTH="120" COLSPAN="2">
                            <IMG SRC="images/blank.gif" WIDTH="132" HEIGHT="1" ALT="" BORDER="0"></TD>	
                    </TR>
                    <TR>
                        <TD WIDTH="1" HEIGHT="100%">
                            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="121" ALT="" BORDER="0"></TD>	
                        <TD ALIGN="center" VALIGN="middle" HEIGHT="100%">
                            <CFIF rv_newWidthOrHeight.newHeight IS "none">
                                <DIV ALIGN="center" STYLE='width:100;height:100;font-family:"MS Sans Serif";font-size:10px;border:1px solid black'><BR><BR>Image<BR>coming<BR>soon!</DIV>
                                <CFELSE>
                                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#"><A HREF="?t=5&itemNumber=#stk_num#"><IMG SRC="#thisImageVirtualPath#" ALT="#fixDescription(description)#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></A></DIV>
                            </CFIF></TD>	
                    </TR>
                    <TR>
                        <TD WIDTH="1">
                            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="70" ALT="" BORDER="0"></TD>	
                        <TD ALIGN="center" CLASS="gridView_cell_descName">
                            <!---first bullet--->
                            <CFSET bullets = getBullets(stk_num)>
                            <CFSET firstBullet = bullets.firstBullet>
                            <A 
                                HREF="?t=5&itemNumber=#stk_num#" CLASS="gridView_name">#firstBullet#</A><BR><IMG 
                                SRC="images/blank.gif" WIDTH="1" HEIGHT="5" ALT="" BORDER="0"><BR><A 
                                HREF="?t=5&itemNumber=#stk_num#" CLASS="gridView_desc">#fixDescription(description)#</A></TD>	
                    </TR><!---
                    <TR>
                        <TD WIDTH="1">
                            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="30" ALT="" BORDER="0"></TD>	
                        <TD ALIGN="center">
                            <!---description--->
                            <A HREF="?t=5&itemNumber=#stk_num#" STYLE="color:black;text-decoration:none">#fixDescription(description)#</A></TD>	
                    </TR>--->
                    <TR>
                        <TD WIDTH="1">
                            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="20" ALT="" BORDER="0"></TD>	
                        <TD ALIGN="center">
                            <!---price--->
                    <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail)>
                    <CFSET this_price = this_priceMinUnits.price>
                    <CFSET this_minUnits = this_priceMinUnits.minUnits>
                            <A HREF="?t=5&itemNumber=#stk_num#" CLASS="gridView_price">#this_price#</A>
                            &nbsp;<SPAN CLASS="gridView_qty">#rv_OMtext.OMtext#</SPAN></TD>	
                    </TR>
                </TABLE></TD>
            <CFIF NOT CurrentRow Mod 4>
                </TR><!---
                <CFIF CurrentRow NEQ EndRow>--->
                    <TR><!---
                </CFIF>--->
            </CFIF>
        </CFOUTPUT>
    </CFLOOP>