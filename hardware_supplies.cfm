<!--- ==========================================================================

Template:           hardware_supplies.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:               7/23/2004

Description:        master template

Notes:              to replace 1.cfm - 5.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="superTop.inc">

<CFPARAM NAME="showContactUs" TYPE="boolean" DEFAULT="true">
<CFPARAM NAME="contact_boxContent" DEFAULT="" TYPE="string">
<CFPARAM NAME="thisOnload" DEFAULT="">
<CFPARAM NAME="itemDiscontinued" DEFAULT="no">
<CFPARAM NAME="itemNotIn_tb_detail_newDeleted" DEFAULT="">
<CFPARAM NAME="list_relatedSKUs" DEFAULT="">

<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="trackMarketing.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">

<CFPARAM NAME="URL.t" DEFAULT=1>
<CFSET thisTemplate = URL.t>

<CFPARAM NAME="thisView" DEFAULT="gridView">
<CFIF IsDefined("URL.view")>
    <CFSET SESSION.view = URL.view>
</CFIF>
<CFIF IsDefined("SESSION.view")>
    <CFSET thisView = SESSION.view>
</CFIF>

<CFPARAM NAME="thisSort" DEFAULT="description">
<CFIF IsDefined("URL.sort")>
    <CFSET SESSION.sort = URL.sort>
</CFIF>
<CFIF IsDefined("SESSION.sort")>
    <CFSET thisSort = SESSION.sort>
</CFIF>


<CFSWITCH EXPRESSION="#thisTemplate#">
    <CFCASE VALUE="1,content_shippingInfo,content_contactUs,content_returnPolicy">
                <CFQUERY NAME="q_commGroups" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT *
                    FROM tb_commGrp
                    ORDER BY commGrp_id
                </CFQUERY>
                <CFSET thisLeftNavHeader = "Browse by Department">
                <CFSET thisTitle = "Buy Hardware Supplies at BuyHardwareSupplies.com">
                <CFSET thisMeta_description = "Buy Hardware Supplies online including plumbing, electrical, hardware, fasteners, paint supplies and tools.">
                <CFSET thisMeta_keywords = "hardware supplies, plumbing, electrical, hardware, fasteners, paint supplies, tools, housewares, lawn & garden">
                <CFSET thisOnload   = ""><!--- preload();transformPicture() --->
    </CFCASE>
    <CFCASE VALUE="2">
                <!---leftNav--->
                <CFQUERY NAME="q_merchClass" DATASOURCE="#application.bhs_inventory1#">
                    SELECT merchCls_id, merchCls_desc
                    FROM tb_merchCls
                    WHERE merchCls_id IN (SELECT DISTINCT merch_cls_code
                                            FROM tb_detail
                                            WHERE comdtygrp_num = <CFQUERYPARAM VALUE="#URL.commGrp_id#" CFSQLTYPE="CF_SQL_SMALLINT" MAXLENGTH="2">
                                            AND prod_grp_cod <> ''
                                            )
                    ORDER BY merchCls_desc
                </CFQUERY>
                <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT commGrp_desc
                    FROM tb_commGrp
                    WHERE commGrp_id = '#commGrp_id#'
                </CFQUERY>
                <CFSET thisLeftNavHeader    = fixDescription(q_cookieCrumb.commGrp_desc)>
                <CFSET thisHeader           = thisLeftNavHeader>
                <CFSET thisTitle = "Buy " & thisHeader & " at BuyHardwareSupplies.com">
                <CFSET thisMeta_description = "Buy " & thisHeader & " and other hardware supplies at BuyHardwareSupplies.com.">
                <CFSET thisMeta_keywords = ValueList(q_merchClass.merchCls_desc, ",") &  "," & thisHeader>
                <CFSET thisMeta_keywords = makeKewordList(thisMeta_keywords)>
    </CFCASE>
    <CFCASE VALUE="3">
                <!---leftNav (same as 4)--->
                <CFQUERY NAME="q_productGroups" DATASOURCE="#application.bhs_inventory1#">
                    SELECT *
                    FROM tb_prodGrp
                    WHERE merchCls_id = <CFQUERYPARAM VALUE="#URL.merchCls_id#" CFSQLTYPE="CF_SQL_SMALLINT" MAXLENGTH="3">
                    <!---some prodGroups from tb_prodGrp don't have items in tb_detail, so don't show the prod desc in leftNav--->
                    AND prodGrp_id IN (SELECT DISTINCT prod_grp_cod
                                       FROM tb_detail
                                       WHERE merch_cls_code = '#merchCls_id#'
                                      )
                    ORDER BY prodGrp_desc
                </CFQUERY>
                <!---must be done using tb_detail to avoid blank prod_grp_cod in tb_detail---><!---
                <CFQUERY NAME="q_productGroups" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT DISTINCT tb_prodGrp.prodGrp_desc, tb_prodGrp.prodGrp_id
                    FROM tb_prodGrp, tb_detail
                    WHERE tb_prodGrp.prodGrp_id = tb_detail.prod_grp_cod
                    AND   tb_prodGrp.merchCls_id = tb_detail.merch_cls_code
                    AND   tb_detail.merch_cls_code = '#merchCls_id#'
                    ORDER BY prodGrp_desc
                </CFQUERY>--->
                <!---if only one prodGroup, skip 3 and go to 4--->
                <CFIF q_productGroups.RecordCount EQ 1>
                    <CFLOCATION URL="hardware_supplies.cfm?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#q_productGroups.prodGrp_id#" ADDTOKEN="No">
                </CFIF>
                <!---cookieCrumb
                comID, comDesc, merchDesc from merchID--->
                <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT commGrp_id,commGrp_desc, merchCls_desc
                    FROM tb_commGrp, tb_merchCls
                    WHERE commGrp_id IN (
                                        SELECT comdtygrp_num
                                        FROM tb_detail
                                        WHERE merch_cls_code = '#merchCls_id#'
                                        )
                    AND merchCls_id = '#merchCls_id#'
                </CFQUERY>
                <CFSET thisLeftNavHeader    = fixDescription(q_cookieCrumb.merchCls_desc)>
                <CFSET thisHeader           = thisLeftNavHeader>
                <CFSET thisTitle = "Buy " & thisHeader & " at BuyHardwareSupplies.com">
                <CFSET thisMeta_description = "Buy " & thisHeader & " and other hardware supplies at BuyHardwareSupplies.com.">
                <CFSET thisMeta_keywords = ValueList(q_productGroups.prodGrp_desc, ",") &  "," & thisHeader &  "," & q_cookieCrumb.commGrp_desc>
                <CFSET thisMeta_keywords = makeKewordList(thisMeta_keywords)>
    </CFCASE>
    <CFCASE VALUE="4">
                <!---left nav (same as 3)--->
                <CFQUERY NAME="q_productGroups" DATASOURCE="#application.bhs_inventory1#">
                    SELECT *
                    FROM tb_prodGrp
                    WHERE merchCls_id = <CFQUERYPARAM VALUE="#URL.merchCls_id#" CFSQLTYPE="CF_SQL_SMALLINT" MAXLENGTH="3">
                    <!---some prodGroups from tb_prodGrp don't have items in tb_detail, so don't show the prod desc in leftNav--->
                    AND prodGrp_id IN (SELECT DISTINCT prod_grp_cod
                                       FROM tb_detail
                                       WHERE merch_cls_code = '#merchCls_id#'
                                      )

                    ORDER BY prodGrp_desc
                </CFQUERY>

                <!---thumbs--->
                <CFQUERY NAME="q_aProductGroup" DATASOURCE="#application.bhs_inventory1#">
                    SELECT *
                    FROM tb_detail
                    WHERE merch_cls_code = '#merchCls_id#'
                    AND prod_grp_cod = <CFQUERYPARAM VALUE="#URL.prodGrp_id#" CFSQLTYPE="CF_SQL_SMALLINT" MAXLENGTH="2">
                    ORDER BY description
                </CFQUERY>

                <!---cookieCrumb
                comDesc, merchDesc, prodDesc from comID, merchID, prodID--->
                <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT commGrp_desc, merchCls_desc, prodGrp_desc
                    FROM tb_commGrp, tb_merchCls, tb_prodGrp
                    WHERE commGrp_id = '#q_aProductGroup.comdtygrp_num#'
                    AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
                    AND tb_prodGrp.merchCls_id = '#merchCls_id#'
                    AND prodGrp_id = '#prodGrp_id#'
                </CFQUERY>
                <CFSET thisLeftNavHeader    = fixDescription(q_cookieCrumb.merchCls_desc)>
                <CFSET thisHeader           = fixDescription(q_cookieCrumb.prodGrp_desc)>
                <CFSET thisTitle = "Buy " & thisHeader & " at BuyHardwareSupplies.com">
                <CFSET thisMeta_description = "Buy " & thisHeader & " and other hardware supplies at BuyHardwareSupplies.com."><!---
                <CFSET thisMeta_keywords = ListLeft(ValueList(q_aProductGroup.description, ","), "10")> --->
                <CFSET thisMeta_keywords = thisHeader & "," & thisLeftNavHeader &  "," & q_cookieCrumb.commGrp_desc>
                <CFSET thisMeta_keywords = makeKewordList(thisMeta_keywords)>

                <!---NEXT N ----------------------------------------------- --->
                <!--- Number of rows to display per Next/Back page  --->
                <CFSET RowsPerPage = 12>
                <CFIF thisView IS "listViewH">
                    <CFSET RowsPerPage = 30>
                </CFIF>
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
    </CFCASE>
    <CFCASE VALUE="5">
                <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
                    SELECT *
                    FROM tb_detail
                    WHERE stk_num = <CFQUERYPARAM VALUE="#Trim(Left(URL.itemNumber,7))#" CFSQLTYPE="CF_SQL_INT" MAXLENGTH="7">
                </CFQUERY>
                <CFIF q_detail.RecordCount IS 0>
                    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
                        SELECT *
                        FROM tb_detail_newDeleted
                        WHERE stk_num = <CFQUERYPARAM VALUE="#Trim(Left(URL.itemNumber,7))#" CFSQLTYPE="CF_SQL_INT" MAXLENGTH="7">
                    </CFQUERY>
                    <CFSET itemDiscontinued = "yes">
                    <CFIF q_detail.RecordCount IS 0>
                        <CFSET itemNotIn_tb_detail_newDeleted = "#URL.itemNumber#">
                    </CFIF>
                </CFIF>
                <!--- has to be outside of above IF because variable is checked in 5.inc --->
                <CFQUERY name="q_aceCraftsman" datasource="#application.bhs_inventory1#">
                    SELECT *
                    FROM tb_canceledNew_admin
                    WHERE in_aceNumber = <CFQUERYPARAM VALUE="#Trim(Left(URL.itemNumber,7))#" CFSQLTYPE="CF_SQL_INT" MAXLENGTH="7">
                </CFQUERY>
                <CFSET b_itemIsAceCraftsman = false>
                <CFIF q_aceCraftsman.ch_status IS "ac">
                    <CFSET b_itemIsAceCraftsman = true>
                </CFIF>

                <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT vendorName
                    FROM tb_vendorNumNam
                    WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
                </CFQUERY>

                <!---set these here to not call function (and run query more than once)--->
                <CFSET bullets          = getBullets(Left(URL.itemNumber,7))><!---yahoo is adding more shit--->
                <CFSET firstBullet      = bullets.firstBullet>
                <CFSET remainingBullets = bullets.remainingBullets>

                <!---cookieCrumb
                comDesc, merchDesc, prodDesc from comID, merchID, prodID--->
                <CFQUERY NAME="q_cookieCrumb" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT commGrp_desc, merchCls_desc, prodGrp_desc
                    FROM tb_commGrp, tb_merchCls, tb_prodGrp
                    WHERE commGrp_id = '#q_detail.comdtygrp_num#'
                    AND tb_merchCls.merchCls_id = '#q_detail.merch_cls_code#'
                    AND tb_merchCls.merchCls_id = tb_prodGrp.merchCls_id
                    AND prodGrp_id = '#q_detail.prod_grp_cod#'
                </CFQUERY>

                <!---leftNav --->
                <CFQUERY NAME="q_items" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT stk_num, description
                    FROM tb_detail
                    WHERE merch_cls_code = '#q_detail.merch_cls_code#'
                    AND prod_grp_cod = '#q_detail.prod_grp_cod#'
                    ORDER BY description
                </CFQUERY>

                <CFSET thisLeftNavHeader = TitleCase(Trim(q_cookieCrumb.prodGrp_desc))><!---leftNav--->
                <CFSET thisHeader = firstBullet>
                <CFSET thisTitle = "Buy " & thisHeader & " at BuyHardwareSupplies.com">
                <CFSET thisMeta_description = "Buy " & thisHeader & " and other hardware supplies at BuyHardwareSupplies.com.">
                <CFSET thisMeta_keywords = firstBullet & "," & remainingBullets>
                <CFSET thisMeta_keywords = makeKewordList(thisMeta_keywords)>
    </CFCASE>
</CFSWITCH>
<HTML>
<HEAD>
<meta name="description" content="<CFOUTPUT>#thisMeta_description#</CFOUTPUT>">
<meta name="keywords" content="<CFOUTPUT>#thisMeta_keywords#</CFOUTPUT>">
<meta http-equiv="imagetoolbar" content="no">
<meta name="google-site-verification" content="c3a7i-00P89boQOowZyE-4Ox-C9OcOH0uyqyWeBShV0" />
<TITLE><CFIF debug>TEST - </CFIF><CFOUTPUT>#ReplaceList(thisTitle,'"Ace" ,Ace ,"Craftsman" ,Craftsman ','')#</CFOUTPUT></TITLE>

<CFINCLUDE TEMPLATE="headCommonContents.inc"><!---
<CFIF thisTemplate IS "1"><SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="transition.js"></SCRIPT></CFIF> --->
<!--- Google Analytics  --->
<script type="text/javascript">

  var _gaq = _gaq || [];
  _gaq.push(['_setAccount', 'UA-5846656-1']);
  _gaq.push(['_trackPageview']);

  (function() {
    var ga = document.createElement('script'); ga.type = 'text/javascript'; ga.async = true;
    ga.src = ('https:' == document.location.protocol ? 'https://ssl' : 'http://www') + '.google-analytics.com/ga.js';
    var s = document.getElementsByTagName('script')[0]; s.parentNode.insertBefore(ga, s);
  })();

</script>
</HEAD>
<BODY BACKGROUND="images/bg_body.gif" BGCOLOR="eeeeee" onload="<CFOUTPUT>#thisOnload#</CFOUTPUT>">
<CFINCLUDE TEMPLATE="topNav.inc">
<!---cookieCrumb -------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <!---spacer--->
        <TD COLSPAN="2">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="5" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <!---spacer--->
        <TD WIDTH="10">
            <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0"></TD>
        <TD CLASS="cookieCrumb">
            <A HREF="hardware_supplies.cfm?t=1" CLASS="cookieCrumb">Home</A>
            <CFSWITCH EXPRESSION="#thisTemplate#">
                <CFCASE VALUE="1">

                </CFCASE>
                <CFCASE VALUE="2">
                            &nbsp;>&nbsp;
                            <B><CFOUTPUT>#thisHeader#</CFOUTPUT></B>
                </CFCASE>
                <CFCASE VALUE="3">
                            <CFOUTPUT QUERY="q_cookieCrumb">
                                &nbsp;>&nbsp;
                                <A HREF="hardware_supplies.cfm?t=2&commGrp_id=#commGrp_id#" CLASS="cookieCrumb">#Trim(TitleCase(commGrp_desc))#</A>&nbsp;&nbsp;>&nbsp;
                                <B>#thisHeader#</B>
                            </CFOUTPUT>
                </CFCASE>
                <CFCASE VALUE="4">
                            <CFOUTPUT QUERY="q_cookieCrumb">
                                &nbsp;>&nbsp;
                                <A HREF="hardware_supplies.cfm?t=2&commGrp_id=#q_aProductGroup.comdtygrp_num#" CLASS="cookieCrumb">#Trim(TitleCase(commGrp_desc))#</A>&nbsp;&nbsp;>&nbsp;
                                <A HREF="hardware_supplies.cfm?t=3&merchCls_id=#q_aProductGroup.merch_cls_code#" CLASS="cookieCrumb">#Trim(TitleCase(merchCls_desc))#</A>&nbsp;&nbsp;>&nbsp;
                                <B>#thisHeader#</B>
                            </CFOUTPUT>
                </CFCASE>
                <CFCASE VALUE="5">
                            <CFOUTPUT>
                                &nbsp;>&nbsp;
                                <A HREF="hardware_supplies.cfm?t=2&commGrp_id=#q_detail.comdtygrp_num#" CLASS="cookieCrumb">#Trim(TitleCase(q_cookieCrumb.commGrp_desc))#</A>&nbsp;&nbsp;>&nbsp;
                                <A HREF="hardware_supplies.cfm?t=3&merchCls_id=#q_detail.merch_cls_code#" CLASS="cookieCrumb">#Trim(TitleCase(q_cookieCrumb.merchCls_desc))#</A>&nbsp;&nbsp;>&nbsp;
                                <A HREF="hardware_supplies.cfm?t=4&merchCls_id=#q_detail.merch_cls_code#&prodGrp_id=#q_detail.prod_grp_cod#" CLASS="cookieCrumb">#Trim(TitleCase(q_cookieCrumb.prodGrp_desc))#</A>&nbsp;&nbsp;>&nbsp;
                                <CFSET debuggedDescription_thisOne = fixDescription(q_detail.description)><!--- 
                                <B>#debuggedDescription_thisOne#</B> --->
                                <B>#ReplaceList(debuggedDescription_thisOne,'Ace ,Cm , Ace, Cm','')#</B>
                            </CFOUTPUT>
                </CFCASE>
                <CFCASE VALUE="content_shippingInfo">
                            &nbsp;>&nbsp;
                            <B><CFOUTPUT>Shipping Info</CFOUTPUT></B>
                </CFCASE>
                <CFCASE VALUE="content_contactUs">
                            &nbsp;>&nbsp;
                            <B><CFOUTPUT>Contact Us</CFOUTPUT></B>
                </CFCASE>
                <CFCASE VALUE="content_returnPolicy">
                            &nbsp;>&nbsp;
                            <B><CFOUTPUT>Return Policy</CFOUTPUT></B>
                </CFCASE>
            </CFSWITCH></TD>
    </TR>
    <TR>
        <!---spacer--->
        <TD COLSPAN="2">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"></TD>
    </TR>
</TABLE>


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="1" BGCOLOR="White">
	<TR>
        <!---spacer--->
        <TD WIDTH="10">
            <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0"></TD>
        <!---left nav--->
        <TD VALIGN="top">
            <CFINCLUDE TEMPLATE="leftNav.inc"></TD>
        <!---spacer--->
        <TD WIDTH="10">
            <IMG SRC="images/blank.gif" WIDTH="12" HEIGHT="1" ALT="" BORDER="0"></TD>
        <!---main cell--->
        <TD VALIGN="top">
            <CFSET thisBodyTemplate = #thisTemplate# & ".inc">
            <CFINCLUDE TEMPLATE="#thisBodyTemplate#"></TD>
    <TR>
</TABLE>



<DIV ALIGN="center" STYLE="padding:20"></DIV>
<CFINCLUDE TEMPLATE="footer.inc">

<SCRIPT LANGUAGE="JavaScript1.2" SRC="HM_Loader.js" TYPE="text/javascript"></SCRIPT>
</BODY>
</HTML>