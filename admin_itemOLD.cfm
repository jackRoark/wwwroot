<!--- ==========================================================================

Template:           admin_itemOLD.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               11/30/2004 

Description:        same as admin_item.cfm but pulls from OLD database

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="FORM.text_aceNumber" DEFAULT="30272">
<CFIF IsDefined("URL.aceNumber")>
    <CFSET FORM.text_aceNumber = URL.aceNumber>
</CFIF>

<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="trackMarketing.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">

<CFQUERY name="q_detail" datasource="bhs_inventory1_OLD">
    SELECT *
    FROM tb_detail
    WHERE stk_num = '#FORM.text_aceNumber#'
</CFQUERY>
<CFSET debuggedDescription_thisOne = fixDescription(q_detail.description)>

<CFQUERY name="q_vendor" datasource="bhs_inventory1_OLD" CACHEDWITHIN="#application.cacheQueries#">
    SELECT vendorName
    FROM tb_vendorNumNam
    WHERE vendorNumber = '#q_detail.vendor_no#'
</CFQUERY>
                
                <!---set these here to not call function (and run query more than once)--->
                <CFSET bullets          = getBullets(Left(FORM.text_aceNumber,7))><!---yahoo is adding more shit--->
                <CFSET firstBullet      = bullets.firstBullet>
                <CFSET remainingBullets = bullets.remainingBullets>
                
<STYLE>BODY,TD{font-family:tahoma,arial;font-size:11px}TD{white-space: nowrap}</STYLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
<FORM  METHOD="post">

    <INPUT TYPE="Text" NAME="text_aceNumber" MAXLENGTH="50" STYLE="width:100;font-size:10px;font-family:verdana" VALUE=""><A HREF="<CFOUTPUT>#CGI.SCRIPT_NAME#</CFOUTPUT>">new number</A>
</FORM>
<CFOUTPUT query="q_detail">



<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>        
        <TD VALIGN="top" STYLE="padding-right:10">
            <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num,"100","100")>
            <CFIF rv_newWidthOrHeight.newHeight IS "none">
                <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR>coming<BR>soon!<BR><BR><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
                <CFELSE>
                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#" ALT="#debuggedDescription_thisOne#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
            </CFIF><BR>
     
                        <!---if larger image exists, show link for popup, //but only if it's a jpg--->
                        <CFIF rv_newWidthOrHeight.isReduced IS true AND rv_newWidthOrHeight.newHeight NEQ "none"<!--- AND isJPG IS true--->>
                            <CFSET popupWidth = rv_newWidthOrHeight.originalWidth + 50>
                            <CFSET popupHeight = rv_newWidthOrHeight.originalHeight + 100>
                            <IMG SRC="images/icon_magnifyingGlass3.gif" ALT="" WIDTH="11" HEIGHT="11" BORDER="0" STYLE="position:relative;top:3;left:-2">
                            <!---URLEncodedFormat twice for pound sign issue--->
                            <A HREF="javascript:popWindow('largerImage.cfm?path=#thisImageVirtualPath#&title=#URLEncodedFormat(URLEncodedFormat(firstBullet))#&width=#rv_newWidthOrHeight.originalWidth#&height=#rv_newWidthOrHeight.originalHeight#','win_invoice#RandRange( 1,  999999)#','#popupWidth#','#popupHeight#','0','0','no','no')" CLASS="viewLargerImage">view larger image</A>
                        </CFIF>
                       </TD>
		<TD VALIGN="top">
            <SPAN CLASS="t5_subHeader">#debuggedDescription_thisOne#</SPAN><BR>
            <SPAN CLASS="header" STYLE="position:relative;top:3">#firstBullet#</SPAN>
            #remainingBullets#
            <SPAN CLASS="t5_price">#fixPrice(dom_qty, each_cost, ace_retail)#</SPAN>
            <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
            #rv_OMtext.OMtext#&nbsp;&nbsp;&nbsp;
      
</TD>
	</TR>
                        
                <CFIF rv_OMtext.explantoryText NEQ "">
                    <TR>
                        <TD CLASS="t5_explanatoryText" COLSPAN="3">
                            (1 Unit = #rv_OMtext.OMtext#)</TD>	
                    </TR>
                </CFIF> 

</TABLE>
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
    	<TD CLASS="t5_details_content">#DecimalFormat(cubic_mea)# ft.&sup3;</TD>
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
            
            
            

<TABLE>
<TR>
                    	<TD><TABLE><TR>
                    		<TD>STK_NUM</TD><TD>#STK_NUM#
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>DOM_QTY</TD><TD> #DOM_QTY#
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>EACH_COST</TD><TD>#DecimalFormat(EACH_COST)# <CFSET OMcost = EACH_COST * DOM_QTY>(#DecimalFormat(OMcost)#)
                    		</TD>
                    	</TR>
                               
                                <CFSET EACH_COST_HC = EACH_COST + EACH_COST * .10>
                    	<TR>
                    		<TD>EACH_COST_HC</TD><TD>#DecimalFormat(EACH_COST_HC)# <CFSET OMcost = EACH_COST_HC * DOM_QTY>(#DecimalFormat(OMcost)#)
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>
                                ACE_RETAIL</TD><TD>#DecimalFormat(ACE_RETAIL)# <CFSET OMretail = ACE_RETAIL * DOM_QTY>(#DecimalFormat(OMretail)#)
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>
                                <B>fixed price</B></TD><TD>#fixPrice(dom_qty, each_cost, ace_retail)#
                    		</TD>
                    	</TR>
                        
                        
                    	<TR>
                    		<TD>UOM_TEXT</TD><TD> #UOM_TEXT#
                    		</TD>
                    	</TR>
                        
                        
                        
                    	<TR>
                    		<TD>	MFR_NUM</TD><TD> #MFR_NUM#
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>	DEF_GDS_POLICY</TD><TD> #DEF_GDS_POLICY#&nbsp;
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>	ITM_GRAPH_NUM</TD><TD> #ITM_GRAPH_NUM#
                    		</TD>
                    	</TR>
                    	
                    	</TR></TABLE></TD>
    
    
    
                                        	<TD><TABLE><TR>
                    		<TD>	COMDTYGRP_NUM</TD><TD> #COMDTYGRP_NUM#
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>	PROD_GRP_COD</TD><TD> #PROD_GRP_COD#
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>	MERCH_CLS_CODE</TD><TD> #MERCH_CLS_CODE#
                    		</TD>
                    	</TR>
                    	<TR>
                    		<TD>	RSC</TD><TD> #RSC#
                    		</TD><TR>
                                        		<TD>	WGT</TD><TD> #WGT#
                                        		</TD>
                                        	</TR>
                                        	<TR>
                                        		<TD>	CUBIC_MEA</TD><TD> #CUBIC_MEA#
                                        		</TD>
                                        	</TR>
                                        	<TR>
                                        		<TD>	VENDOR_NO</TD><TD> #VENDOR_NO#
                                        		</TD>
                                        	</TR>
                                        	<TR>
                                        		<TD>	vendorName</TD><TD> #q_vendor.vendorName#
                                        		</TD>
                                        	</TR>
                                        	<TR>
                                        		<TD>	UPC</TD><TD> #UPC#
                                        		</TD>
                                        	</TR>
                                        	<TR>
                                        		<TD>	ABB_CNTRY_NAME</TD><TD> #ABB_CNTRY_NAME#
                                        		</TD>
                                        	</TR></TABLE>
    </TD>
    
    	
</TR>
    
    </TABLE>
</CFOUTPUT>