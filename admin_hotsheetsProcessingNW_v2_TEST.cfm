<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               10/16/2005

Description:        admin for processing new items not yet in tb_detail

Notes:              aka "nw" (new, waiting [for quantity to be > 0 to go live])
                    copied from admin_hotsheetsProcessingNW.cfm

                    remember, these are CURRENTLY NOT IN TB_DETAIL
                                        CURRENTLY ARE IN TB_DETAIL_NEWDELETED

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFPARAM NAME="leftToGo" DEFAULT="?">
<CFPARAM NAME="messageColor" DEFAULT="red">
<CFPARAM NAME="message" DEFAULT="">
<CFPARAM NAME="useOther" DEFAULT="no">
<CFPARAM NAME="formToShow" DEFAULT="admin_hotsheetsProcessingNW3_v2.inc">
<CFPARAM NAME="step" DEFAULT="1">
<CFPARAM name="SESSION.list_skipTheseSKUs" type="string" default="0000000">
    <CFIF IsDefined("URL.skipThisSKU")>
         <cfset SESSION.list_skipTheseSKUs = ListAppend(SESSION.list_skipTheseSKUs, URL.skipThisSKU)>
    </CFIF>

<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">


<!---process form3 (longDesc), show form4 (image)--->
<CFIF IsDefined("FORM.textArea_longDesc")>
    <!---grab textArea_longDesc contents and insert/update--->
    <CFSET array_bullets = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <CFLOOP FROM="1" TO="#ArrayLen(array_bullets)#" INDEX="i">
        <CFIF Len(i) IS 1>
            <CFSET thisSequenceNumber = "0" & i>
        <CFELSE>
            <CFSET thisSequenceNumber = i>
        </CFIF>
        <CFQUERY name="q_longDesc" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_longDesc
            WHERE ace_sku = '#FORM.hidden_aceNumber#'
            AND sequence_number = '#thisSequenceNumber#'
        </CFQUERY>
        <CFIF q_longDesc.RecordCount IS 0>
            <CFQUERY name="q_i" DATASOURCE="#application.bhs_inventory1#">
                INSERT tb_longDesc(
                    ace_sku,
                    sequence_number,
                    bullet_text
                )
                VALUES(
                    '#FORM.hidden_aceNumber#',
                    '#thisSequenceNumber#',
                    '#Trim(array_bullets[i])#'
                )
            </CFQUERY>
        <CFELSE>
            <CFQUERY name="q_u" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_longDesc
                SET bullet_text = '#Trim(array_bullets[i])#'
                WHERE ace_sku = '#FORM.hidden_aceNumber#'
                AND sequence_number = '#thisSequenceNumber#'
            </CFQUERY>
        </CFIF>
    </CFLOOP>
    <!---now delete leftover rows--->
    <CFQUERY name="q_longDesc_all" DATASOURCE="#application.bhs_inventory1#">
        SELECT *
        FROM tb_longDesc
        WHERE ace_sku = '#FORM.hidden_aceNumber#'
    </CFQUERY>
    <CFIF q_longDesc_all.RecordCount GT ArrayLen(array_bullets)>
        <CFSET lastSequenceNumber = ArrayLen(array_bullets)>
        <CFIF Len(lastSequenceNumber) IS 1>
            <CFSET lastSequenceNumber = "0" & i>
        <CFELSE>
            <CFSET thisSequenceNumber = i>
        </CFIF>
        <CFQUERY name="q_uLeftOver" DATASOURCE="#application.bhs_inventory1#">
            DELETE
            FROM tb_longDesc
            WHERE ace_sku = '#FORM.hidden_aceNumber#'
            AND sequence_number > '#lastSequenceNumber#'
        </CFQUERY>
        <CFSET bullets          = getBullets(FORM.hidden_aceNumber)>
        <CFSET firstBullet      = bullets.firstBullet>
    </CFIF>
    <!--- now update details --->
    status
    
    cubic
    OM
    countyr
    case pack
    <!---now show fresh query results--->
    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#FORM.hidden_aceNumber#'
    </CFQUERY>
    <CFSET udpated_debuggedDescription_thisOne = fixDescription(q_detail.description)>
    <CFSET udpated_bullets          = getBullets(q_detail.description)>
    <CFSET udpated_firstBullet      = bullets.firstBullet>
    <CFSET udpated_remainingBullets = bullets.remainingBullets><DIV style="border:1px solid blue">
    Previous update on <cfoutput>#FORM.hidden_aceNumber#</cfoutput>:
    <cfoutput>
        <SPAN CLASS="t5_subHeader">#udpated_debuggedDescription_thisOne#</SPAN><BR>
        <SPAN CLASS="header" STYLE="position:relative;top:3">#udpated_firstBullet#</SPAN>
        #udpated_remainingBullets#
    </cfoutput>
    <A HREF >edit</A>
</DIV>     
<br />  
</CFIF>









<!---DEFAULT ***************************************************************--->
    <CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#">
        SELECT *
        FROM  tb_canceledNew_admin
            WHERE in_qty IS NULL
            AND (ch_status = 'nw'<!---   OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi'OR ch_status = 'll' --->)<!--- why was I adding non-virgins? --->
            <!--- AND in_aceNumber IN (
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code = 923
                                ) ---><!---
                                AND dt_dateUpdated <  '2007-12-18 13:47:58.000' --->
            <CFIF IsDefined("URL.skipThisSKU")>
                AND in_aceNumber NOT IN (#SESSION.list_skipTheseSKUs#)
            </CFIF>
        <CFIF useOther IS "yes">
            AND in_aceNumber <> #FORM.hidden_aceNumber#
        </CFIF><!--- no need when status will change on the fly--->  <!---
        AND dt_dateUpdated < #DateAdd("D",-20 ,Now())# ---><!---
        AND dt_dateUpdated >  '2007-08-25 13:47:58.000' --->

        <!--- don't use anyone's current SKU, not even current user's, since it's set AFTER this --->
        AND in_aceNumber != #application.tonysSku#
        AND in_aceNumber != #application.gloriasSKU#
        AND in_aceNumber != #application.lalasSku#
        AND in_aceNumber != #application.jessikasSku#
        AND in_aceNumber != #application.rosasSku#

        <!---
        (AND not in merchClass AND not in prodGroup)---><!---
        AND in_aceNumber IN (
                            SELECT stk_num
                            FROM tb_detail
                            WHERE upc IS NULL OR upc = ''
                            )--->
        <!---classes not used--->
        AND in_aceNumber NOT IN (
                                SELECT stk_num
                                FROM tb_detail_newDeleted
                                WHERE merch_cls_code IN(
                                                        SELECT ch_classID
                                                        FROM tb_classesNotUsed
                                                        )
                                )
        ORDER BY dt_dateUpdated ASC
    </CFQUERY>


    <CFIF q_nw.in_aceNumber GT 0>
        <CFSWITCH EXPRESSION="#thisUser#">
            <CFCASE VALUE="Tony">
                <CFSET application.tonysSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Gloria">
                <CFSET application.gloriasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Lala">
                <CFSET application.lalasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Jessika">
                <CFSET application.jessikasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Rosa">
                <CFSET application.rosasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFDEFAULTCASE><!---
                <CFSET userSKU_NW[3][3] = q_nw.in_aceNumber>--->
            </CFDEFAULTCASE>
        </CFSWITCH>
    </CFIF>

    <CFSET aceNumber = q_nw.in_aceNumber>
    <CFSET leftToGo = q_nw.RecordCount>
    <CFSET lastUpdated = DateFormat(q_nw.dt_dateUpdated, "m/d/yy")>
    <CFSET status = "#q_nw.ch_status#">
    <CFSET thisQty = q_nw.in_qty>
    
    <CFSET debuggedDescription_thisOne = fixDescription(q_nw.description)>
    <CFSET bullets          = getBullets(aceNumber)>
    <CFSET firstBullet      = bullets.firstBullet>
    <CFSET remainingBullets = bullets.remainingBullets>



<CFINCLUDE TEMPLATE="#formToShow#">