<!--- ==========================================================================

Template:           admin_ebay_bottom.cfm 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               6/12/2007 

Description:        for Jim's ebay 

Notes:              from admin)item.cfm
                        
=========================================================================== ---><!---
<CFINCLUDE TEMPLATE="notPublic.inc">--->


<CFSETTING requestTimeOut = "1800">

<CFPARAM NAME="FORM.text_sku" DEFAULT="0">
<CFPARAM NAME="URL.showEntireList" TYPE="boolean" DEFAULT="0">


<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="trackMarketing.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">


<CFQUERY name="q_returnedItems" datasource="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    <CFIF showEntireList IS 1><!--- 
        WHERE stk_num IN (
            SELECT vc_sku
            FROM tb_returnedItems
            WHERE b_soldBHS <> 1
            OR b_soldBHS IS NULL
        ) ---><!--- 
    <CFELSEIF FORM.text_aceNumber IS NOT "0"> --->
        
    <CFELSE>
        
        WHERE stk_num = '#FORM.text_sku#'
    </CFIF>
</CFQUERY>

                
<TITLE>BHS items for for Jim's eBay </TITLE>                
<LINK REL="StyleSheet" HREF="styleSheet.css" type="text/css">
<STYLE>
    BODY,TD{font-family:tahoma,arial;font-size:11px;padding-left:5}
    TD{white-space: nowrap}
    .t5_details_header{color:navy}
    INPUT{font-family:tahoma,arial;font-size:11px;}
</STYLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
<SCRIPT>
function copyToClipBoard(thisObject){
    thisObject.innerText = thisObject.value;
    thisValue = thisObject.createTextRange();
    thisValue.execCommand("Copy");
    thisObject.style.backgroundColor = 'FFFFCC';
}
</SCRIPT>
<BODY>
<FORM ACTION="" METHOD="post" NAME="form_search" ID="form_search">
    SKU:<BR>
    <INPUT TYPE="text" NAME="text_sku">
    <INPUT TYPE="submit" NAME="submit_search" VALUE="search">
</FORM>
<DIV STYLE="position:absolute;left:400;top:10;border:1px solid black">
</DIV>

<CFLOOP query="q_returnedItems">
<CFSET counter = 0>


<CFSET debuggedDescription_thisOne = fixDescription(q_returnedItems.description)>

<CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT vendorName
    FROM tb_vendorNumNam
    WHERE vendorNumber = '#NumberFormat(q_returnedItems.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
</CFQUERY>

<CFQUERY name="q_bullets" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM tb_longDesc
    WHERE ace_sku = '#q_returnedItems.stk_num#'
    ORDER BY sequence_number
</CFQUERY>
<CFQUERY name="q_returnedItemsDetail" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM tb_returnedItems
    WHERE vc_sku = '#q_returnedItems.stk_num#'
</CFQUERY>
                
<!---set these here to not call function (and run query more than once)--->
<CFSET bullets          = getBullets(Left(q_returnedItems.stk_num,7))><!---yahoo is adding more shit--->
<CFSET firstBullet      = bullets.firstBullet>
<CFSET remainingBullets = bullets.remainingBullets>

<CFOUTPUT>
<HR SIZE="1" NOSHADE>
#q_returnedItems.CurrentRow#/#q_returnedItems.RecordCount#
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>        
        <TD VALIGN="top" STYLE="padding-right:10">
            <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"100","100")>
            <CFIF rv_newWidthOrHeight.newHeight IS "none">
                <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR>coming<BR>soon!<BR><BR><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
                <CFELSE>
                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#" ALT="#debuggedDescription_thisOne#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
            </CFIF>
            <BR>
            <!---if larger image exists, show link for popup, //but only if it's a jpg--->
            <CFIF rv_newWidthOrHeight.isReduced IS true AND rv_newWidthOrHeight.newHeight NEQ "none"<!--- AND isJPG IS true--->>
                <CFSET popupWidth = rv_newWidthOrHeight.originalWidth + 50>
                <CFSET popupHeight = rv_newWidthOrHeight.originalHeight + 100>
                <IMG SRC="images/icon_magnifyingGlass3.gif" ALT="" WIDTH="11" HEIGHT="11" BORDER="0" STYLE="position:relative;top:3;left:-2">
                <!---URLEncodedFormat twice for pound sign issue--->
                <A HREF="javascript:popWindow('largerImage.cfm?path=#thisImageVirtualPath#&title=#URLEncodedFormat(URLEncodedFormat(firstBullet))#&width=#rv_newWidthOrHeight.originalWidth#&height=#rv_newWidthOrHeight.originalHeight#','win_invoice#RandRange( 1,  999999)#','#popupWidth#','#popupHeight#','0','0','no','no')" CLASS="viewLargerImage">view larger image</A>
            </CFIF></TD>
		<TD VALIGN="top">
            <SPAN CLASS="t5_subHeader">#debuggedDescription_thisOne#</SPAN><BR>
            <SPAN CLASS="header" STYLE="position:relative;top:3">#firstBullet#</SPAN>
            #remainingBullets#<!---
            <SPAN CLASS="t5_price">#fixPrice(dom_qty, each_cost, ace_retail)#</SPAN>--->
           
    <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
    <LI><B>Sold as: #rv_OMtext.OMtext#</B>
    
<UL CLASS="t5"><SPAN STYLE="color:navy;font-weight:bold">Additional Info:</SPAN> 
	<LI><B>manufacturer:</B> #titleCase(q_vendor.vendorname)#</LI>
<LI>
    <B>SKU ##:</B> #stk_num#</LI>
<LI>
    <B>made in:</B> #titleCase(abb_cntry_name)#</LI>
<LI>
    <B>cubic measure:</B> <CFIF TRIM(cubic_mea) IS ''>TBA<CFELSE>#DecimalFormat(cubic_mea)# ft.&sup3;</CFIF></LI>
<LI>
    <B>mfg ##:</B> #mfr_num#</LI>
<LI>
    <B>weight:</B> #wgt# lbs.</LI>
<LI>
    <B>UPC code:</B> #upc#</LI>
</UL></TD>
	</TR>

</TABLE>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
<TR>
	<TD ALIGN="right">This sold for</TD>
	<TD>#fixPrice(dom_qty, each_cost, ace_retail)#/unit&nbsp;&nbsp;</TD>
</TR>
<TR>
	<TD ALIGN="right">plus shipping</TD>
	<TD><CFSET shipping   = application.shippingStandard_flat + (Trim(WGT) * application.shippingStandard_lb)>#DollarFormat(shipping)#</TD>
</TR>
<TR>
	<TD ALIGN="right">for a total of</TD>
	<TD><CFSET total = cleanFormat(fixPrice(dom_qty, each_cost, ace_retail)) + shipping>#DollarFormat(total)#</TD>
</TR>
<TR>
	<TD ALIGN="right">on</TD>
	<TD>#DateFormat(q_returnedItemsDetail.dt_dateReceived,"m/d/y")#</TD>
</TR>
<TR>
	<TD ALIGN="right">1 Unit = </TD>
	<TD>#rv_OMtext.OMtext#</TD>
</TR>
<TR>
	<TD ALIGN="right" COLSPAN="2">&nbsp;</TD>
</TR>
<TR>
	<TD ALIGN="right">current condition</TD>
	<TD>#q_returnedItemsDetail.vc_condition#&nbsp;&nbsp;</TD>
</TR>
<TR>
	<TD ALIGN="right">qty</TD>
	<TD>#q_returnedItemsDetail.in_qty#</TD>
</TR>
<TR>
	<TD ALIGN="right">Recommended starting bid</TD>
	<TD><CFSET EACH_COST_HC = EACH_COST + EACH_COST * .10><CFSET OMcost = EACH_COST_HC * DOM_QTY>#DollarFormat(OMcost)#</TD>
</TR>
</TABLE>
<FORM METHOD="post">
<INPUT TYPE="radio" <!--- NAME="radio_hide"  --->VALUE="hide">Hide this item from this list<BR>    
<INPUT TYPE="radio" <!--- Name="radio_hide" ---> VALUE="hide">This item is being held by Jim<BR> 
<INPUT TYPE="radio" <!--- Name="radio_hide" ---> VALUE="hide">This item has already been sold by Jim<BR> 
<INPUT TYPE="submit" VALUE="Save" DISABLED>
</FORM>
</CFOUTPUT>
<CFSET counter = counter + 1>
</CFLOOP>

</BODY>