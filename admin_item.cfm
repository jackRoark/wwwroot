<!--- ==========================================================================

Template:           admin_item.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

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
    <CFSET param = "?useNew">
    live db
</CFIF>
</DIV>

<!---if price update coming from admin_orders.cim --->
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
</CFIF>



<!---if form was submitted, update--->
<CFIF IsDefined("FORM.hidden_counter")>
    <CFIF FORM.text_desiredRetail EQ ''>
        <!---detail:--->
        <CFQUERY name="u_detail" datasource="#databaseToUse#">
            UPDATE tb_detail
            SET description     = '#FORM.text_description#',
                DOM_QTY         = '#FORM.text_DOM_QTY#',
                EACH_COST       = '#FORM.text_EACH_COST#',
                ACE_RETAIL      = '#FORM.text_ACE_RETAIL#',
                UOM_TEXT        = '#FORM.text_UOM_TEXT#',
                MFR_NUM         = '#FORM.text_MFR_NUM#',
                DEF_GDS_POLICY  = '#FORM.text_DEF_GDS_POLICY#',
                ITM_GRAPH_NUM   = '#FORM.text_ITM_GRAPH_NUM#',
                COMDTYGRP_NUM   = '#FORM.text_COMDTYGRP_NUM#',
                PROD_GRP_COD    = '#FORM.text_PROD_GRP_COD#',
                MERCH_CLS_CODE  = '#FORM.text_MERCH_CLS_CODE#',
                RSC             = '#FORM.text_RSC#',
                WGT             = '#FORM.text_WGT#',
                CUBIC_MEA       = '#FORM.text_CUBIC_MEA#',
                VENDOR_NO       = '#FORM.text_VENDOR_NO#',
                UPC             = '#FORM.text_UPC#',
                ABB_CNTRY_NAME  = '#FORM.text_ABB_CNTRY_NAME#'
            
            WHERE stk_num = '#FORM.hidden_aceNumber#'
        </CFQUERY>
        
        <!---upsAble--->
        <CFPARAM NAME="FORM.checkBox_hazardousMaterial" DEFAULT="N" TYPE="string">
        <CFPARAM NAME="FORM.checkBox_globalRestriction" DEFAULT="N" TYPE="string">
        <CFPARAM NAME="FORM.checkBox_localRestriction1" DEFAULT="N" TYPE="string">
        <CFPARAM NAME="FORM.checkBox_localRestriction2" DEFAULT="N" TYPE="string">
        <CFQUERY name="u_upsAble" datasource="#databaseToUse#">
            UPDATE tb_upsAble
            SET ch_upsQualify        = '#FORM.radio_upsQualify#',
                ch_hazardousMaterial = '#FORM.checkBox_hazardousMaterial#',
                ch_globalRestriction = '#FORM.checkBox_globalRestriction#',
                ch_localRestriction1 = '#FORM.checkBox_localRestriction1#',
                ch_localRestriction2 = '#FORM.checkBox_localRestriction2#'
            WHERE ch_aceNumber = '#FORM.hidden_aceNumber#'
        </CFQUERY>
        
        <!---bullets:--->
        <CFLOOP COLLECTION="#FORM#" ITEM="i">
            <CFIF FindNoCase("text_bulletText_",i) GT 0>
                <CFSET thisBullet = '#Evaluate("FORM.#i#")#'>
                <CFQUERY name="u_longDesc" datasource="#databaseToUse#">
                    UPDATE tb_longDesc
                    SET bullet_text = '#thisBullet#'
                    WHERE ace_sku = '#FORM.hidden_aceNumber#'
                    AND sequence_number = '#Right(i,2)#'
                </CFQUERY>
            </CFIF>
        </CFLOOP>   
    <CFELSE>
    
        <CFSET desiredLevel2plus3percent = FORM.text_desiredRetail / .97>
        <CFQUERY name="u_newLevel2" datasource="#databaseToUse#">
            UPDATE tb_detail
            SET ACE_RETAIL = '#Left(desiredLevel2plus3percent, "8")#'
            WHERE stk_num = '#FORM.hidden_aceNumber#'
        </CFQUERY>
        
    </CFIF>
</CFIF>

<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice_minUnits.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="trackMarketing.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">

<CFQUERY name="q_detail" datasource="#databaseToUse#">
    SELECT *
    FROM tb_detail
    WHERE stk_num = '#FORM.text_aceNumber#'
</CFQUERY>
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

<DIV STYLE="position:absolute;left:400;top:10">
<FORM  METHOD="post" ACTION="<CFOUTPUT>#param#</CFOUTPUT>">

    <INPUT TYPE="text" NAME="text_aceNumber" ID="text_aceNumber" MAXLENGTH="50" STYLE="width:100;font-size:10px;font-family:verdana">
    <INPUT TYPE="Submit" VALUE="go">
    <BR>
    <A HREF="<CFOUTPUT>#CGI.SCRIPT_NAME#</CFOUTPUT>">new number</A>
</FORM>
</DIV>
<CFOUTPUT>
<BR><BR>
<B><A HREF="?t=5&itemNumber=#FORM.text_aceNumber#" TARGET="_blank">view live: #FORM.text_aceNumber#</A></B>&nbsp;&nbsp;&nbsp;&nbsp;<A HREF="javascript:history.back(1)" STYLE="color:red;font-weight:bold">Back</A><BR><BR></CFOUTPUT>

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
            #rv_OMtext.OMtext#&nbsp;&nbsp;&nbsp;

            <HR>buildOMtext(dom_qty, uom_text)<BR>      
            rv_OMtext.OMtext          #rv_OMtext.OMtext#<BR>
            rv_OMtext.label           #rv_OMtext.label#<BR>
            rv_OMtext.explantoryText  {#rv_OMtext.explantoryText#}<BR>
            <HR>buildOMtext(dom_qty)<BR>
            <CFSET rv_OMtext = buildOMtext(dom_qty)>
            #rv_OMtext.OMtext#&nbsp;&nbsp;&nbsp;<br>
            rv_OMtext.OMtext          #rv_OMtext.OMtext#<BR>
            rv_OMtext.label           #rv_OMtext.label#<BR>
            rv_OMtext.explantoryText  {#rv_OMtext.explantoryText#}<BR>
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
      
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc"><TR>
            <TD COLSPAN="3" STYLE="background-color:eeeeee">
				<CFSET aceNumber = stk_num>
                <CFQUERY NAME="q_cna" DATASOURCE="#application.bhs_inventory1#">
                    SELECT *
                    FROM  tb_canceledNew_admin
                    WHERE in_aceNumber = '#aceNumber#'
                </CFQUERY>               
                <CFQUERY NAME="q_detail2" DATASOURCE="#application.bhs_inventory1#">
                    SELECT *
                    FROM  tb_detail2
                    WHERE vc_AceStockNumber = '#aceNumber#'
                </CFQUERY>                
                <SPAN CLASS="small">
                    last update: #DateFormat(q_cna.dt_dateUpdated, "m/d/yy")#, #q_cna.ch_status#
                    (#q_cna.vc_reasonDeleted#)
                    <HR SIZE="1" NOSHADE CLASS="small">
                    last HOT: #DateFormat(q_cna.dt_dateUpdatedHOT, "m/d/yy")#, #q_cna.ch_lastHOTstatus#
                    (#q_cna.vc_lastHOTstatus_reason#)
                    <HR SIZE="1" NOSHADE CLASS="small">                    
                    last HOT level2/upc/brand update: #DateFormat(q_detail2.dt_updatedHOT, "m/d/yy")#
                </SPAN></TD>
        </TR>
    </TABLE>      
            
            
<FORM NAME="form_detail" METHOD="post">
<TABLE BGCOLOR="ivory">
    <TR>
        <TD>
            <TABLE>
                <TR>
                    <TD COLSPAN="2">description<BR>
                    <INPUT TYPE="Text" NAME="text_description" VALUE="#HTMLEditFormat(Trim(description))#" STYLE="width:217" MAXLENGTH="24"></TD>
                </TR>
                <TR>
                    <TD>STK_NUM</TD>
                    <TD><INPUT TYPE="Text" NAME="text_STK_NUM" VALUE="#Trim(STK_NUM)#"  ONCLICK="copyToClipBoard(this)" READONLY=""></TD>
                </TR>
                <TR>
                    <TD>DOM_QTY</TD>
                    <TD><INPUT TYPE="Text" NAME="text_DOM_QTY" VALUE="#Trim(DOM_QTY)#"></TD>
                </TR>
                <TR>
                    <TD>EACH_COST</TD>
                    <TD STYLE="color:red"><INPUT TYPE="Text" NAME="text_EACH_COST" VALUE="#EACH_COST#" MAXLENGTH="10" onclick="alert('DEPRECATED');this.disabled=1"> <CFSET OMcost = EACH_COST * DOM_QTY>(#DecimalFormat(OMcost)#)
                    </TD>
                </TR>
                
                <CFSET EACH_COST_HC = EACH_COST + EACH_COST * .10>
                <TR>
                    <TD>EACH_COST_HC</TD>
                    <TD>#DecimalFormat(EACH_COST_HC)# <CFSET OMcost = EACH_COST_HC * DOM_QTY>(#DecimalFormat(OMcost)#)</TD>
                </TR>
                <TR>
                    <TD>Level 2</TD>
                    <TD STYLE="color:green"><INPUT TYPE="Text" NAME="text_ACE_RETAIL" VALUE="#Trim(DecimalFormat(ACE_RETAIL))#" STYLE="width:75"> <CFSET OMretail = ACE_RETAIL * DOM_QTY>(#DecimalFormat(OMretail)#)<INPUT TYPE="Text" NAME="text_desiredRetail" VALUE="" STYLE="width:75;border: solid 2px magenta"></TD>
                </TR>
                <TR>
                    <TD><B>fixed price</B></TD>
                    
                    <TD>
                    <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail,"yesFormat","bhs")>
                    <CFSET this_price = this_priceMinUnits.price>
                    <CFSET this_minUnits = this_priceMinUnits.minUnits>
                    <B>#this_price#</B>, #this_minUnits#</TD>
                </TR>
                <TR>
                    <TD>UOM_TEXT</TD>
                    <TD><INPUT TYPE="Text" NAME="text_UOM_TEXT" VALUE="#HTMLEditFormat(Trim(UOM_TEXT))#"></TD>
                </TR>
                <TR>
                    <TD>MFR_NUM</TD>
                    <TD><INPUT TYPE="Text" NAME="text_MFR_NUM" VALUE="#Trim(MFR_NUM)#"></TD>
                </TR>
                <TR>
                    <TD>DEF_GDS_POLICY</TD>
                    <TD><INPUT TYPE="Text" NAME="text_DEF_GDS_POLICY" VALUE="#Trim(DEF_GDS_POLICY)#"></TD>
                </TR>
                <TR>
                    <TD>ITM_GRAPH_NUM</TD>  
                    <TD><INPUT TYPE="Text" NAME="text_ITM_GRAPH_NUM" VALUE="#ITM_GRAPH_NUM#" MAXLENGTH="6"></TD>
                </TR>
            </TABLE></TD>
        <TD>
            <TABLE>
                <TR>
                    <TD>COMDTYGRP_NUM</TD>
                    <TD><INPUT TYPE="Text" NAME="text_COMDTYGRP_NUM" VALUE="#COMDTYGRP_NUM#"></TD>
                </TR>
                <TR>
                    <TD>PROD_GRP_COD</TD>
                    <TD><INPUT TYPE="Text" NAME="text_PROD_GRP_COD" VALUE="#PROD_GRP_COD#"></TD>
                </TR>
                <TR>
                    <TD>MERCH_CLS_CODE</TD>
                    <TD><INPUT TYPE="Text" NAME="text_MERCH_CLS_CODE" VALUE="#MERCH_CLS_CODE#"></TD>
                </TR>
                <TR>
                    <TD>RSC</TD>
                    <TD><INPUT TYPE="Text" NAME="text_RSC" VALUE="#RSC#"></TD>
                <TR>
                    <TD>WGT</TD>
                    <TD><INPUT TYPE="Text" NAME="text_WGT" VALUE="#Trim(WGT)#"></TD>
                </TR>
                <TR>
                    <TD>CUBIC_MEA</TD>
                    <TD><INPUT TYPE="Text" NAME="text_CUBIC_MEA" VALUE="#CUBIC_MEA#"></TD>
                </TR>
                <TR>
                    <TD>VENDOR_NO</TD>
                    <TD><INPUT TYPE="Text" NAME="text_VENDOR_NO" VALUE="#VENDOR_NO#"></TD>
                </TR>
                <TR>
                    <TD>vendorName</TD>
                    <TD>#q_vendor.vendorName#</TD>
                </TR>
                <TR>
                    <TD>UPC</TD>
                    <TD><INPUT TYPE="Text" NAME="text_UPC" VALUE="#UPC#" MAXLENGTH="12"></TD>
                </TR>
                <TR>
                    <TD>ABB_CNTRY_NAME</TD>
                    <TD><INPUT TYPE="Text" NAME="text_ABB_CNTRY_NAME" VALUE="#Trim(ABB_CNTRY_NAME)#"></TD>
                </TR>
            </TABLE></TD>
    </TR>
</TABLE>
</CFOUTPUT>

<!---can't loop in case q_upsAble.RecordCount = 0 --->
<CFOUTPUT>
<TABLE BGCOLOR="Mintcream">
<TR>
	<TD>
    <CFIF databaseToUse NEQ "bhs_inventory1_OLD"><!---this table doesn't exist in the old database--->
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="Y"<CFIF q_upsAble.ch_upsQualify IS "Y"> CHECKED</CFIF>>yes<BR>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="N"<CFIF q_upsAble.ch_upsQualify IS "N"> CHECKED</CFIF>>no<BR></TD>
	<TD>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="O"<CFIF q_upsAble.ch_upsQualify IS "O"> CHECKED</CFIF>>ovr<BR>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="L"<CFIF q_upsAble.ch_upsQualify IS "L"> CHECKED</CFIF>>ltl<BR></TD>
	<TD>
        <INPUT TYPE="checkbox" NAME="checkBox_hazardousMaterial" VALUE="Y"<CFIF q_upsAble.ch_hazardousMaterial IS "Y"> CHECKED</CFIF>>hazardousMaterial<BR>
        <INPUT TYPE="checkbox" NAME="checkBox_globalRestriction" VALUE="Y"<CFIF q_upsAble.ch_globalRestriction IS "Y"> CHECKED</CFIF>>globalRestriction<BR></TD>
	<TD>
        <INPUT TYPE="checkbox" NAME="checkBox_localRestriction1" VALUE="Y"<CFIF q_upsAble.ch_localRestriction1 IS "Y"> CHECKED</CFIF>>localRestriction1<BR>
        <INPUT TYPE="checkbox" NAME="checkBox_localRestriction2" VALUE="Y"<CFIF q_upsAble.ch_localRestriction2 IS "Y"> CHECKED</CFIF>>localRestriction2 <B>(canceled item)</B><BR></TD>
    </CFIF>
	<TD></TD>
</TR>
</TABLE>

</CFOUTPUT>
<DIV STYLE="background-color:mistyrose">
<CFSET counter = 0>
<CFOUTPUT QUERY="q_bullets">
    #sequence_number#<INPUT TYPE="Text" NAME="text_bulletText_#sequence_number#" VALUE="#HTMLEditFormat(Trim(bullet_text))#" STYLE="width:400" MAXLENGTH="42"><BR>
    <CFSET counter = counter + 1>
</CFOUTPUT>
<INPUT TYPE="hidden" NAME="hidden_counter" VALUE="<CFOUTPUT>#counter#</CFOUTPUT>">
</DIV>


<INPUT TYPE="hidden" NAME="hidden_aceNumber" VALUE="<CFOUTPUT>#FORM.text_aceNumber#</CFOUTPUT>">
<INPUT TYPE="Submit">
</FORM>

</BODY>