<!--- ==========================================================================

Template:           introItem.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/26/2004 

Description:        the introItems display for 2, 3

Notes:              
                        
=========================================================================== --->
<!---these are common to both 2 and 3 --->
<CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"100","100")>
<CFSET debuggedDescription_thisOne = fixDescription(description)>
<CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>

<CFOUTPUT>
<TD CLASS="introItem_parentCell" VALIGN="top">
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="introItem_table">
        <TR>
            <TD CLASS="introItem_header" COLSPAN="3">
                #thisParentGroupDesc#</TD>
        </TR>
        <TR>
            <TD CLASS="introItem_line" COLSPAN="3"></TD>	
        </TR>
        <TR>
            <TD>
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="135" ALT="" BORDER="0"></TD>
        	<TD CLASS="introItem_pic" WIDTH="100" HEIGHT="110" ALIGN="center">
                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#"><A HREF="?t=5&itemNumber=#stk_num#"><IMG 
                SRC="#thisImageVirtualPath#" ALT="#debuggedDescription_thisOne#" BORDER="0" 
                WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></A></DIV><BR><IMG SRC="images/blank.gif" WIDTH="100" HEIGHT="1" ALT="" BORDER="0"></TD>
        	<TD CLASS="introItem_text" VALIGN="top" WIDTH="160">
                <IMG SRC="images/blank.gif" WIDTH="160" HEIGHT="1" ALT="" BORDER="0"><BR>
                <!---first bullet--->
                <CFSET bullets = getBullets(stk_num)>
                <SPAN CLASS="introItem_firstBullet">#bullets.firstBullet#</SPAN><BR><IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                <SPAN CLASS="introItem_description">#debuggedDescription_thisOne#</SPAN><BR>
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="3" ALT="" BORDER="0"><BR>
                    <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail)>
                    <CFSET this_price = this_priceMinUnits.price>
                    <CFSET this_minUnits = this_priceMinUnits.minUnits>
                <SPAN CLASS="introItem_price">#this_price#</SPAN> <SPAN CLASS="introItem_uomText">#rv_OMtext.OMtext#</SPAN>
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="4" ALT="" BORDER="0"><BR>
                <IMG SRC="images/arrow_more.gif" WIDTH="6" HEIGHT="7" ALT="" BORDER="0"> <A HREF="?t=5&itemNumber=#stk_num#" CLASS="introItem_moreInfo">more info</A><BR><BR></TD>
        </TR>
        <TR>
            <TD CLASS="introItems_seeMore" COLSPAN="3">
                <IMG SRC="images/arrow_more.gif" WIDTH="6" HEIGHT="7" ALT="" BORDER="0"> see more <A HREF="#thisParentGroupLink#">#thisParentGroupDesc#</A></TD>	
        </TR>
    </TABLE>
    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"></TD>
<TD>
    <CFIF NOT i Mod 2>
        <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0">
    <CFELSE>
        <IMG SRC="images/blank.gif" WIDTH="15" HEIGHT="1" ALT="" BORDER="0">
    </CFIF></TD>
</CFOUTPUT>