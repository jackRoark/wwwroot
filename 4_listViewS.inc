<!--- ==========================================================================

Template:           4_listViewS.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/23/2004 

Description:        list view, showing images

Notes:              is this even used? 
                        
=========================================================================== --->
<TR>
    <CFLOOP QUERY="q_aProductGroup" StartRow="#URL.StartRow#" ENDROW="#EndRow#">
        <CFOUTPUT>
            <!---get path of this image--->
            <CFIF (#Mid(itm_graph_num, "1", "1")# LT "3")>
                <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\GIFs\" & itm_graph_num & ".gif">
                <CFSET thisImageVirtualPath = "images/products/GIFs/" & itm_graph_num & ".gif">
            <CFELSE>
                <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\JPGs\" & Mid(itm_graph_num, "1", "2") & "\" & Mid(itm_graph_num, "3", "2") & "\" & q_aProductGroup.itm_graph_num & ".JPG">
                <CFSET thisImageVirtualPath = "images/products/JPGs/" & Mid(itm_graph_num, "1", "2") & "/" & Mid(itm_graph_num, "3", "2") & "/" & itm_graph_num & ".JPG">
            </CFIF>
            <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(thisImagePhysicalPath,"121","100")> 
            
            <TD ALIGN="center" VALIGN="top">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="border:1px solid ##bfbfbf">
                        <TD WIDTH="120" COLSPAN="2">
                            <IMG SRC="images/blank.gif" WIDTH="132" HEIGHT="1" ALT="" BORDER="0"></TD>	
                    </TR>
                    <TR>
                        <TD WIDTH="1" HEIGHT="100%">
                            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="121" ALT="" BORDER="0"></TD>	
                        <TD ALIGN="center" VALIGN="middle" HEIGHT="100%">
                            <CFIF rv_newWidthOrHeight.newHeight IS "none">
                                <DIV ALIGN="center" STYLE='width:100;height:100;font-family:"MS Sans Serif";font-size:10px;border:1px solid black'><BR><BR>Image<BR>coming<BR>soon!<BR><BR><A HREF="javascript:void(0)" CLASS="link">(more info)</A></DIV>
                                <CFELSE>
                                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#"><A HREF="?t=5&itemNumber=#stk_num#"><IMG SRC="#thisImageVirtualPath#" ALT="#description#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></A></DIV>
                            </CFIF></TD>	
                    </TR>
                    <TR>
                        <TD WIDTH="1">
                            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="70" ALT="" BORDER="0"></TD>	
                        <TD ALIGN="center" CLASS="thumb_desc">
                            <!---first bullet--->
                            <CFSET bullets = getBullets(stk_num)>
                            <CFSET firstBullet = bullets.firstBullet>
                            <A 
                                HREF="?t=5&itemNumber=#stk_num#" STYLE="text-decoration:none"><B>#firstBullet#</B></A><BR><IMG 
                                SRC="images/blank.gif" WIDTH="1" HEIGHT="5" ALT="" BORDER="0"><BR><A 
                                HREF="?t=5&itemNumber=#stk_num#" STYLE="color:black;text-decoration:none">#fixDescription(description)#</A></TD>	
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
                            <A HREF="?t=5&itemNumber=#stk_num#" STYLE="color:darkred;text-decoration:none"><B>#this_price#</B></A>
                            &nbsp;<SPAN CLASS="thumb_qty">Qty: #Trim(dom_qty)#) #uom_text#</SPAN></TD>	
                    </TR>
                </TABLE></TD>
            <CFIF NOT CurrentRow Mod 4>
                </TR>
                <CFIF CurrentRow NEQ EndRow>
                    <TR>
                </CFIF>
            </CFIF>
        </CFOUTPUT>
    </CFLOOP>