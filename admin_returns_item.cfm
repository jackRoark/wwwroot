<!--- ==========================================================================

Template:           admin_item.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="URL.oon" DEFAULT="0">

<CFPARAM NAME="FORM.text_aceNumber" DEFAULT="30272">
<CFIF IsDefined("FORM.hidden_aceNumber")>
    <CFSET FORM.text_aceNumber = FORM.hidden_aceNumber>
<CFELSEIF IsDefined("URL.aceNumber")>
    <CFSET FORM.text_aceNumber = URL.aceNumber>
</CFIF>
<DIV STYLE="position:absolute;left:400;top:1">
<CFIF IsDefined("URL.useOLD")>
    <CFSET databaseToUse = "bhs_inventory1_OLD">
    <CFSET param = "?useOLD">
    old db
<CFELSE>
    <CFSET databaseToUse = application.bhs_inventory1>
    <CFSET param = "?useNew"><!--- 
    live db --->
</CFIF>
</DIV>

<!---if price update coming from admin_orders.cim ---><!--- 
<CFIF IsDefined("URL.newCost")>
    <CFTRY>
        <CFSET costNoHC = URL.newCost / 1.1>
        <CFQUERY name="u_newCost" datasource="#databaseToUse#">
            UPDATE tb_detail
            SET EACH_COST = '#Left(costNoHC, "10")#'
            WHERE stk_num = '#URL.aceNumber#'
        </CFQUERY>
        price update coming from admin_orders
        <CFCATCH>
            <SPAN STYLE="color:red">this SKU is no longer live --  no update occurred</SPAN>
        </CFCATCH>
    </CFTRY>
<CFELSE>
not price update coming from admin_orders
</CFIF> --->
5




<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="trackMarketing.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">

<CFQUERY name="q_detail" datasource="#databaseToUse#">
    SELECT *
    FROM tb_detail
    WHERE stk_num = '#FORM.text_aceNumber#'
</CFQUERY>
<!--- for discontinued items --->
<CFIF q_detail.RecordCount IS 0>
    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail_newDeleted
        WHERE stk_num = <CFQUERYPARAM VALUE="#FORM.text_aceNumber#" CFSQLTYPE="CF_SQL_INT" MAXLENGTH="7">
    </CFQUERY>
    <CFSET itemDiscontinued = "yes">
    <CFIF q_detail.RecordCount IS 0>
        <CFSET itemNotIn_tb_detail_newDeleted = "#URL.itemNumber#">
    </CFIF>
</CFIF>
<CFSET debuggedDescription_thisOne = fixDescription(q_detail.description)>

<CFQUERY name="q_vendor" datasource="#databaseToUse#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT vendorName
    FROM tb_vendorNumNam
    WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
</CFQUERY>

<CFIF databaseToUse NEQ "bhs_inventory1_OLD"><!---this table doesn't exist in the old database--->
    <CFQUERY name="q_upsAble" datasource="#databaseToUse#" CACHEDWITHIN="#application.cacheQueries#">
        SELECT *
        FROM tb_upsAble
        WHERE ch_aceNumber = '#FORM.text_aceNumber#'
    </CFQUERY>
</CFIF>

<CFQUERY name="q_bullets" datasource="#databaseToUse#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM tb_longDesc
    WHERE ace_sku = '#FORM.text_aceNumber#'
    ORDER BY sequence_number
</CFQUERY>
                
<!---set these here to not call function (and run query more than once)--->
<CFSET bullets          = getBullets(Left(FORM.text_aceNumber,7))><!---yahoo is adding more shit--->
<CFSET firstBullet      = bullets.firstBullet>
<CFSET remainingBullets = bullets.remainingBullets>
                
<TITLE>Admin Item</TITLE>                
<LINK REL="StyleSheet" HREF="styleSheet.css" type="text/css">
<STYLE>
    BODY,TD{font-family:tahoma,arial;font-size:11px;padding-left:5<CFIF databaseToUse EQ "bhs_inventory1_OLD">;background-color:eeeeee</CFIF>}
    TD{white-space: nowrap}
    .t5_details_header{color:navy}
    INPUT{font-family:tahoma,arial;font-size:11px;}
    BODY{margin : 10 10 10 10}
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
<BODY <!---ONLOAD="document.getElementById('text_aceNumber').focus()"--->>

<DIV STYLE="position:absolute;left:300;top:10">
<FORM  METHOD="post" ACTION="<CFOUTPUT>#param#</CFOUTPUT>">
sku:
    <INPUT TYPE="text" NAME="text_aceNumber" ID="text_aceNumber" MAXLENGTH="50" STYLE="width:100;font-size:10px;font-family:verdana">
    <INPUT TYPE="Submit" VALUE="go"><!--- 
    <BR>
    <A HREF="<CFOUTPUT>#CGI.SCRIPT_NAME#</CFOUTPUT>">new number</A> --->
</FORM>
</DIV>
<CFOUTPUT>
<B>Item Lookup</B> <BR><BR>
<A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#FORM.text_aceNumber#" TARGET="_blank">view live: #FORM.text_aceNumber#</A>&nbsp;&nbsp;&nbsp;&nbsp;<A HREF="javascript:history.back(1)" STYLE="color:red">Back</A><BR><BR></CFOUTPUT>

<CFOUTPUT query="q_detail">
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
            #rv_OMtext.OMtext#&nbsp;&nbsp;&nbsp;(1 Unit = #rv_OMtext.OMtext#)</TD>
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
    	<TD CLASS="t5_details_headerTop" COLSPAN="5">
            additional details</TD>
    </TR>
    <TR>
    	<TD CLASS="t5_details_header">manufacturer:</TD>
    	<TD CLASS="t5_details_content">#titleCase(q_vendor.vendorname)#</TD>
    	<TD ROWSPAN="4">
            &nbsp;&nbsp;&nbsp;  </TD>
    	<TD CLASS="t5_details_header">SKU ##</TD>
    	<TD CLASS="t5_details_content"><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#stk_num#">#stk_num#</A></TD>
    </TR>
    <TR>
    	<TD CLASS="t5_details_header">made in:</TD>
    	<TD CLASS="t5_details_content">#titleCase(abb_cntry_name)#</TD>
    	<TD CLASS="t5_details_header">cubic measure&nbsp;&nbsp;</TD>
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
    	<TD CLASS="t5_details_header">UPC code</TD>
    	<TD CLASS="t5_details_content">#Left(upc, 1)# #Mid(upc, 2,5)# #Mid(upc, 7,5)# #Right(upc, 1)#</TD>
    </TR>
</TABLE>

<BR><BR>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
<FORM METHOD="post" ACTION="admin_returns_insertItem2.cfm">
    <TR>
    	<TD COLSPAN="2">
            Do the following match exactly?:</TD>
    </TR>
    <TR>
    	<TD>image?</TD>
    	<TD><INPUT TYPE="radio" NAME="radio_image" VALUE="1">yes &nbsp;&nbsp; <INPUT TYPE="radio" NAME="radio_image" VALUE="0">no</TD>
    </TR>
    <TR>
    	<TD>mfg ##?</TD>
    	<TD><INPUT TYPE="radio" NAME="radio_mfg" VALUE="1">yes &nbsp;&nbsp; <INPUT TYPE="radio" NAME="radio_mfg" VALUE="0">no</TD>
    </TR>
    <TR>
    	<TD>UPC code?</TD>
    	<TD><INPUT TYPE="radio" NAME="radio_upc" VALUE="1">yes &nbsp;&nbsp; <INPUT TYPE="radio" NAME="radio_upc" VALUE="0">no</TD>
    </TR>
</TABLE>
<input TYPE="Hidden" NAME="hidden_sku" VALUE="#FORM.text_aceNumber#">
<input TYPE="Hidden" NAME="hidden_oon" VALUE="#URL.oon#">
<INPUT TYPE="Submit" value="Next">
</FORM>         
            

</CFOUTPUT>


</BODY>