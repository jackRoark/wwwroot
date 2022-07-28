<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW5.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/18/2006 

Description:        show result  

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<BR><BR><BR>


<LINK REL="StyleSheet" HREF="styleSheet.css" type="text/css">
<CFOUTPUT query="q_detail">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="1">
    <TR>        
        <TD VALIGN="top">
            <IMG SRC="images/blank.gif" WIDTH="210" HEIGHT="1" ALT="" BORDER="0"><BR>
            <TABLE CELLPADDING="5" CELLSPACING="0" BORDER="0" xBGCOLOR="eeeeee" ALIGN="center" WIDTH="100%" STYLE="border:1px solid cccccc">
                <TR>
                    <TD ALIGN="center" VALIGN="middle" HEIGHT="210">
                        <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"200","200")>
                        <CFIF rv_newWidthOrHeight.newHeight IS "none">
                            <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR>coming<BR>soon!<BR><BR><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
                            <CFELSE>
                            <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#"  BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
                        </CFIF></TD>
            	</TR>
            	<TR>
                    <TD ALIGN="center">
                        <!---if larger image exists, show link for popup, //but only if it's a jpg--->
                        <CFIF rv_newWidthOrHeight.isReduced IS true AND rv_newWidthOrHeight.newHeight NEQ "none"<!--- AND isJPG IS true--->>
                            <CFSET popupWidth = rv_newWidthOrHeight.originalWidth + 50>
                            <CFIF popupWidth GT 780>
                                <CFSET popupWidth = 780>
                            </CFIF>
                            <CFSET popupHeight = rv_newWidthOrHeight.originalHeight + 100>
                            <CFIF popupHeight GT 550>
                                <CFSET popupHeight = 550>
                            </CFIF>
                            <IMG SRC="images/icon_magnifyingGlass3.gif" ALT="" WIDTH="11" HEIGHT="11" BORDER="0" STYLE="position:relative;top:3;left:-2">
                            <!---URLEncodedFormat twice for pound sign issue--->
                            <A HREF="javascript:popWindow('largerImage.cfm?path=#thisImageVirtualPath#&title=#URLEncodedFormat(URLEncodedFormat(firstBullet))#&width=#rv_newWidthOrHeight.originalWidth#&height=#rv_newWidthOrHeight.originalHeight#','win_invoice#RandRange( 1,  999999)#','#popupWidth#','#popupHeight#','0','0','no','yes')" CLASS="viewLargerImage">view larger image</A>
                        </CFIF></TD>	
                    </TR>
                </TABLE></TD>
        <TD>
            <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0"></TD>
		<TD VALIGN="top" STYLE="padding-right:5">
            <SPAN CLASS="t5_subHeader">#debuggedDescription_thisOne#</SPAN><BR>
            <SPAN CLASS="header" STYLE="position:relative;top:3">#firstBullet#</SPAN>
            #remainingBullets#
                    <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail)>
                    <CFSET this_price = this_priceMinUnits.price>
                    <CFSET this_minUnits = this_priceMinUnits.minUnits>
            <SPAN CLASS="t5_price">#this_price#</SPAN>
            <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
            #rv_OMtext.OMtext#&nbsp;&nbsp;&nbsp;
            <CFSET thisPriceAsNumber = thisPrice>
            <CFIF thisPriceAsNumber GT 49.99>
                <SPAN CLASS="t5_freeShipping" STYLE="margin-bottom:5">FREE SHIPPING<SPAN STYLE="font-size:11px"> on this item</SPAN>!*</SPAN>
            </CFIF><BR>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                <TR>
                    <TD COLSPAN="3">
                        <IMG SRC="images/blank.gif" HEIGHT="10" ALT="" BORDER="0"></TD>
                </TR>
                
                        
                <CFIF rv_OMtext.explantoryText NEQ "">
                    <TR>
                        <TD CLASS="t5_explanatoryText" COLSPAN="3">
                            (1 Unit = #rv_OMtext.OMtext#)</TD>	
                    </TR>
                </CFIF>
            </TABLE>            
            <IMG SRC="images/blank.gif" WIDTH="350" HEIGHT="1" ALT="" BORDER="0"><BR>
		</TD>
	</TR>
	<TR>
		<TD COLSPAN="3">
            <BR>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="border:1px solid ##999999" WIDTH="1">
                <TR>
                	<TD CLASS="t5_details_headerTop" COLSPAN="4">
                        additional details</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="100" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="200" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="130" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="130" HEIGHT="1" ALT="" BORDER="0"></TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">manufacturer:</TD>
                	<TD CLASS="t5_details_content">#titleCase(q_vendor.vendorname)#</TD>
                	<TD CLASS="t5_details_header">SKU ##</TD>
                	<TD CLASS="t5_details_content">#stk_num#</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">made in:</TD>
                	<TD CLASS="t5_details_content">#titleCase(abb_cntry_name)#</TD>
                	<TD CLASS="t5_details_header">cubic measure</TD>
                	<TD CLASS="t5_details_content"><CFIF TRIM(cubic_mea) IS ''>TBA<CFELSE>#DecimalFormat(cubic_mea)# ft.&sup3;</CFIF></TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">mfg ##</TD>
                	<TD CLASS="t5_details_content">#mfr_num#</TD>
                	<TD CLASS="t5_details_header">weight</TD>
                	<TD CLASS="t5_details_content">#wgt# lbs.</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">UPC code</TD>
                	<TD CLASS="t5_details_content">#upc#</TD>
                	<TD CLASS="t5_details_header">UPC code (formatted)</TD>
                	<TD CLASS="t5_details_content">#Left(upc, 1)# #Mid(upc, 2,5)# #Mid(upc, 7,5)# #Right(upc, 1)#</TD>
                </TR>
           </TABLE>            
<DIV ALIGN="center"><BR><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#stk_num#" TARGET="_blank">view this live</A><BR>
<BR><A HREF="http://www.buyhardwaresupplies.com/images/products/newJpgs/#Left(Trim(stk_num),2)#/#Trim(stk_num)#.jpg" TARGET="_blank">view live image only</A>
<BR><BR><BR>
<BUTTON ONCLICK="location.href = 'admin_hotsheetsProcessingNW.cfm?<CFOUTPUT>#thisURLstring#</CFOUTPUT>'">Next item</BUTTON>
<BR><BR><BR><BR>
<A HREF="admin_hotsheetsProcessing.cfm?text_changedNumber=#stk_num#">Process #stk_num# in  <B>cn-cw</B></A>
</DIV>
</CFOUTPUT>
