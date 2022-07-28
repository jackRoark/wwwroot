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
<CFPARAM NAME="formToShow" DEFAULT="admin_hotsheetsProcessingNW1.inc">
<CFPARAM NAME="step" DEFAULT="1">
<CFPARAM name="SESSION.list_skipTheseSKUs" type="string" default="0000000">
<!--- this should be an APPLICATION variable so ALL users can skip
        no, what if *I* wanna use it? --->
    <CFIF IsDefined("URL.skipThisSKU")>
         <cfset SESSION.list_skipTheseSKUs = ListAppend(SESSION.list_skipTheseSKUs, URL.skipThisSKU)>
    </CFIF>
            
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">

<CFIF IsDefined("URL.oldImages")>
    <CFSET bodyBackgroundColor = "moccasin">
    <CFSET title               = "OI">
    <CFSET projectMessage      = "If bhs image matches acenet image, leave as is. <SPAN STYLE=color:red>If NOT, use acenet's image.</SPAN></SPAN>">
    <CFSET thisURLstring       = "oldImages">
<CFELSEIF IsDefined("URL.oneQuote")>
    <CFSET bodyBackgroundColor = "LemonChiffon">
    <CFSET title               = "OQ">
    <CFSET projectMessage      = "These have something wrong with the title as far as quotes">
    <CFSET thisURLstring       = "oneQuote">
<CFELSEIF IsDefined("URL.lowestSellable")>
    <CFSET bodyBackgroundColor = "honeydew">
    <CFSET title               = "LS">
    <CFSET projectMessage      = "Lowest sellable unit: If Level 2 is lower than &quot;OM w/o HC&quot; AND the &quot;Order Mult&quot; is 1, &quot;Each Cost&quot; = &quot;OM w/o HC&quot; x 1.1">
    <CFSET thisURLstring       = "lowestSellable">
<CFELSEIF IsDefined("URL.verifyInfo")>
    <CFSET bodyBackgroundColor = "Linen">
    <CFSET title               = "VI">
    <CFSET projectMessage      = "Verify all info because at least one of the following has changed: OMrsc mfgNum OMtext merchClass productGroupCode description, image ">
    <CFSET thisURLstring       = "verifyInfo">
<CFELSEIF IsDefined("URL.newWaitingNonVirgin")>
    <CFSET bodyBackgroundColor = "paleturquoise">
    <CFSET title               = "NW (non-virgins)">
    <CFSET projectMessage      = "New, Waiting for qty in at least 1 of the 4 RSCs.">
    <CFSET thisURLstring       = "newWaitingNonVirgin"> 
<CFELSEIF IsDefined("URL.newNow")>
    <CFSET bodyBackgroundColor = "burlywood">
    <CFSET title               = "NN">
    <CFSET projectMessage      = "These are not brand new so they should be able to go live now.">
    <CFSET thisURLstring       = "newNow">
<CFELSEIF IsDefined("URL.ebayLive")>
    <CFSET bodyBackgroundColor = "palegreen">
    <CFSET title               = "Ebay Live">
    <CFSET projectMessage      = "These are live on ebay and have to make sure there's qty!">
    <CFSET thisURLstring       = "ebayLive">
<CFELSE><!--- NW,virgins --->
    <CFSET bodyBackgroundColor = "aliceblue">
    <CFSET title               = "NW (virgins)">
    <CFSET projectMessage      = "New, Waiting - new items to be added if enough qty in 4 RSCs.">
    <CFSET thisURLstring       = "">
</CFIF>

<!---ON SUBMIT - radios ****************************************************--->
<!---submits from otherStatus, otherUPS or submitButton.  If otherStatus was
    clicked, let pass, otherwise, require both --->
<CFIF IsDefined("FORM.radio_status") AND IsDefined("FORM.radio_ups")><!---text_availableCorpInv is checked client-side --->
    <!---do nothing--->
    <CFIF FORM.radio_UPS IS "other">a
            <CFSET message = "Tell Tony that <SPAN STYLE=color:navy>" & FORM.hidden_aceNumber & "</SPAN> has a <I>Ship UPS</I> of &quot;other&quot;!  The next number is ready below.">
            <CFSET useOther = "yes">
    <!---"delete" (no longer nw)--->
    <CFELSEIF FORM.radio_UPS IS "ltl" OR FORM.radio_UPS IS "N">b
            <CFIF FORM.radio_status NEQ "canceled" AND FORM.radio_UPS IS "N" AND FORM.radio>|1|
                <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, hazmat, ud)">
                <CFSET messageColor = "green">
                <CFSET ltlUPSstatus = "ud">
                <CFSET reason = "hazMat">
            <CFELSEIF FORM.radio_UPS IS "ltl">|2|
                <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, ltl, ld)">
                <CFSET messageColor = "green">
                <CFSET ltlUPSstatus = "ld">
                <CFSET reason = "LTL">
            <CFELSEIF FORM.radio_UPS IS "N"><!---canceled, not hazmat--->|3|
                <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, canceled, cd">
                <CFSET messageColor = "green">
                <CFSET ltlUPSstatus = "cd">
                <CFSET reason = "canceled,no ups">
            <CFELSE>|4|
                <CFSET message = "Tell Tony the <I>Status</I> and </I>Ship UPS of " & FORM.hidden_aceNumber & ". The next number is ready below. (" & FORM.hidden_aceNumber & FORM.radio_status & FORM.radio_UPS & " , deleted, canceled, cd">
                <CFSET ltlUPSstatus = "cd">
            </CFIF>
            <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                INSERT INTO tb_detail_newDeleted
                SELECT *
                FROM  tb_detail
                WHERE stk_num = #FORM.hidden_aceNumber#
                <!--- and delete from tb_detail if it's there for some reason --->
                DELETE
                FROM  tb_detail
                WHERE stk_num = #FORM.hidden_aceNumber#

                UPDATE tb_canceledNew_admin
                SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                    vc_reasonDeleted = '#reason#',
                    ch_status = '#ltlUPSstatus#',
                    in_qty = #text_availableCorpInv#,
                            vc_reasonDeleted = 'NW1'
                WHERE in_aceNumber = #FORM.hidden_aceNumber#

		        DELETE
		        FROM bhs_cart1.dbo.tb_orders
		        WHERE in_item_id = #FORM.hidden_aceNumber#
                AND in_status_id = 1
            </CFQUERY>
            <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & RADIO_STATUS & ", " & ltlUPSstatus & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &")">
            <CFSET messageColor = "green">
    <!---update, stay nw, or make ll --->
    <CFELSE>
            <CFIF FORM.radio_status EQ "blank" OR FORM.radio_status EQ "futureItm" OR FORM.radio_status EQ "paintDiv">
                <!---if qty = 0, it's still nw, --->
                <CFIF FORM.text_availableCorpInv EQ 0>c
    				<CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                        UPDATE tb_canceledNew_admin
                        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                        in_qty = 0,
                        ch_status = 'nw',
                            vc_reasonDeleted = 'NW2'
                        WHERE in_aceNumber = #FORM.hidden_aceNumber#
    				</CFQUERY>
                    <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", 0) updated, nw">
                    <CFSET messageColor = "green">
                <!---if qty > 0, insert into tb_detail, delete from tb_detail_newDeleted, insert UPS, update status as ll, BUT FIRST
                    check if desc. avail. --->
                <CFELSE>d
                    <CFIF FORM.radio_descAvail IS "no_descAvail">e
                        <!--- update only, go to next number  --->
        				<CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
                            UPDATE tb_canceledNew_admin
                            SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                            in_qty = #FORM.text_availableCorpInv#,
                            ch_status = 'nw',
                            vc_reasonDeleted = 'NW3,no desc avail'
                            WHERE in_aceNumber = #FORM.hidden_aceNumber#
        				</CFQUERY>
                        <CFSET message = "We'll wait until there's a description available. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &") update, still nw">
                        <CFSET messageColor = "green">
                    <CFELSE>f
                        <!---insert into tb_detail, other 3 steps, then go to STEP 2--->
        				<CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
                            <!---1 insert--->
                            INSERT INTO tb_detail
        					SELECT *
        					FROM  tb_detail_newDeleted
        					WHERE stk_num = #FORM.hidden_aceNumber#

                            <!---2 delete--->
                            DELETE
        					FROM  tb_detail_newDeleted
        					WHERE stk_num = #FORM.hidden_aceNumber#

                            <!---3 ups---><!---
                            <CFSET thisUPS = IIf(FORM.RADIO_UPS EQ "yes", DE("Y"), DE("N"))>---><!---WHAT ABOUT OVR?--->
                            <CFQUERY name="q_upsAble" datasource="#application.bhs_inventory1#">
                                SELECT *
                                FROM tb_upsAble
                                WHERE ch_aceNumber = '#FORM.hidden_aceNumber#'
                            </CFQUERY>
                            <CFIF q_upsAble.RecordCount GT 0>
                                <CFQUERY name="u_upsAble" datasource="#application.bhs_inventory1#">
                                    UPDATE tb_upsAble
                                    SET ch_upsQualify = '#RADIO_UPS#'
                                    WHERE ch_aceNumber = '#FORM.hidden_aceNumber#'
                                </CFQUERY>
                            <CFELSE><!---  h  (this "h" was causing an error)--->
                                <CFQUERY name="i_upsAble" datasource="#application.bhs_inventory1#">
                                    INSERT tb_upsAble(
                                        ch_aceNumber,
                                        ch_upsQualify
                                    )
                                    VALUES(
                                        '#FORM.hidden_aceNumber#',
                                        '#RADIO_UPS#'
                                    )
                                </CFQUERY>
                            </CFIF>

                            <!---4 update--->
                            UPDATE tb_canceledNew_admin
                            SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                            in_qty = #FORM.text_availableCorpInv#,
                            ch_status = 'll',
                            vc_reasonDeleted = 'NW4'
                            WHERE in_aceNumber = #FORM.hidden_aceNumber#
        				</CFQUERY>
                        <CFSET message = "Update in Step 1 OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &") updated, ll">
                        <CFSET messageColor = "green">
                        <CFSET formToShow = "admin_hotsheetsProcessingNW2.inc">
                        <CFSET step = 2>
                    </CFIF>
                </CFIF>
            <CFELSEIF FORM.radio_status EQ "canceled">i
                <!---if canceled, just update status whether there are some left or not--->
    				<CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                        UPDATE tb_canceledNew_admin
                        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                        ch_status = 'cd',
                            vc_reasonDeleted = 'NW5'
                        WHERE in_aceNumber = #FORM.hidden_aceNumber#
    				</CFQUERY>
                    <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") updated, cd">
                    <CFSET messageColor = "green">
            <CFELSE>
                zz
            </CFIF>

    </CFIF>
<!---if coming with aceStatus only --->
<CFELSEIF IsDefined("FORM.radio_status")>j
    <CFIF FORM.radio_status IS "other">k
        <CFSET message = "Tell Tony that <SPAN STYLE=color:olive>" & FORM.hidden_aceNumber & "</SPAN> has a <I>Status</I> of &quot;other&quot;!  The next number is ready below.">
        <CFSET useOther = "yes">
    <CFELSE>l
        <CFSET message = "You didn't select anything for Ship UPS!">
    </CFIF>
<!---if coming with shipUPS only --->
<CFELSEIF IsDefined("FORM.radio_UPS")>m
        <CFSET message = "You didn't select anything for Status!">
<!---if coming with availableCorpInv only --->
<CFELSEIF IsDefined("FORM.text_availableCorpInv")>n
    <CFSET message = "You didn't select anything for neither Status nor Ship UPS!">
<CFELSE>
    00
</CFIF>
<!---just form1 processing above =========================================--->


<CFIF IsDefined("FORM.text_changedNumber") OR IsDefined("URL.text_changedNumber")>
    <!---when coming from amzPriceUpdates_bottom--->
    <CFIF IsDefined("URL.text_changedNumber")>
        <CFSET aceNumber_passedIn = URL.text_changedNumber>
    <CFELSE>
        <CFSET aceNumber_passedIn = FORM.text_changedNumber>
    </CFIF>
    <CFQUERY NAME="q_allStatuses" DATASOURCE="#application.bhs_inventory1#">
    	SELECT *
    	FROM  tb_canceledNew_admin
    	WHERE in_aceNumber = '#aceNumber_passedIn#'
        AND in_aceNumber != #dontUseSKU1#
        AND in_aceNumber != #dontUseSKU2#
    </CFQUERY>
    <CFIF q_allStatuses.RecordCount GT 0>
        <CFSET aceNumber = q_allStatuses.in_aceNumber>
        <CFSET lastUpdated = DateFormat(q_allStatuses.dt_dateUpdated, "m/d/yy")>
        <CFSET status = q_allStatuses.ch_status>
        <CFSET thisQty = q_allStatuses.in_qty>
    <CFELSE>
        <CFIF application.tonysSKU IS FORM.text_changedNumber>
            <CFSET activeUser = "Tony">
        <CFELSEIF application.mamsSKU IS FORM.text_changedNumber>
            <CFSET activeUser = "Gloria">
        <CFELSEIF application.hopesSKU IS FORM.text_changedNumber>
            <CFSET activeUser = "Jessica">
        <CFELSE>
            <CFSET activeUser = "None">
        </CFIF>

        <CFIF activeUser IS "None">
            <CFSET message = FORM.text_changedNumber & " doesn't exist in the Canceled/New database. A new number is ready below.">
        <CFELSE>
            <CFSET message = "<SPAN STYLE=color:blue>" & activeUser & "</SPAN> is currently working on <SPAN STYLE=color:blue>" & FORM.text_changedNumber & "</SPAN>. A new number is ready below.">
        </CFIF>

        <CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#">
        	SELECT *
        	FROM  tb_canceledNew_admin
        	WHERE ch_status = 'nw'
            AND dt_dateUpdated < #DateAdd("D",-3 ,Now())#<!---
            AND in_qty IS NULL--->
            AND in_aceNumber != #dontUseSKU1#
            AND in_aceNumber != #dontUseSKU2#
        </CFQUERY>
        <CFSET aceNumber = q_nw.in_aceNumber>
        <CFSET leftToGo = q_nw.RecordCount>
        <CFSET lastUpdated = DateFormat(q_allStatuses.dt_dateUpdated, "m/d/yy")>
        <CFSET status = q_allStatuses.ch_status>
        <CFSET thisQty = q_nw.in_qty>
    </CFIF>
    <CFSWITCH EXPRESSION="#thisUser#">
        <CFCASE VALUE="tony">
            <CFSET application.tonysSKU = aceNumber>
        </CFCASE>
        <CFCASE VALUE="mam">
            <CFSET application.mamsSKU = aceNumber>
        </CFCASE>
        <CFCASE VALUE="hope">
            <CFSET application.hopesSKU = aceNumber>
        </CFCASE>
        <CFDEFAULTCASE><!---
            <CFSET userSKU_NW[3][3] = q_nw.in_aceNumber>--->
        </CFDEFAULTCASE>
    </CFSWITCH>
<!---process form2 (details), show form3 (longDesc)--->
<CFELSEIF IsDefined("FORM.text_eachCost")>
    <!--- costNoHC is updated, not costYesHC ("Each Cost" from acenet) --->
    <CFSET costNoHC = Left(FORM.text_eachCost / 1.1, "10")>
    <CFQUERY name="u_detail" datasource="#application.bhs_inventory1#">
        UPDATE tb_detail
        SET description     = '#FORM.text_description#',
            DOM_QTY         = '#FORM.text_domQty#',
            EACH_COST       = '#costNoHC#',
            ACE_RETAIL      = '#FORM.text_aceRetail#',
            UOM_TEXT        = '#FORM.text_uomText#',
            MFR_NUM         = '#FORM.text_mfgNum#',<!---
            DEF_GDS_POLICY  = '#FORM.text_DEF_GDS_POLICY#',
            ITM_GRAPH_NUM   = '#FORM.text_ITM_GRAPH_NUM#',
            COMDTYGRP_NUM   = '#FORM.text_COMDTYGRP_NUM#',--->
            PROD_GRP_COD    = '#FORM.text_prodGrpCod#',
            MERCH_CLS_CODE  = '#FORM.text_merchClsCode#',<!---
            RSC             = '#FORM.text_RSC#',--->
            WGT             = '#FORM.text_wgt#',
            CUBIC_MEA       = '#FORM.text_cubicMea#',<!---
            VENDOR_NO       = '#FORM.text_VENDOR_NO#',--->
            UPC             = '#FORM.text_upc#',
            ABB_CNTRY_NAME  = '#FORM.text_country#'
        WHERE stk_num = '#FORM.hidden_aceNumber#'
    </CFQUERY>
    <CFSET step = 3>
    <CFSET formToShow = "admin_hotsheetsProcessingNW3.inc">
<!---process form3 (longDesc), show form4 (image)--->
<CFELSEIF IsDefined("FORM.textArea_longDesc")>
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
    <CFSET step = 4>
    <CFSET formToShow = "admin_hotsheetsProcessingNW4.inc">
<!---process form3 (longDesc), NO CHANGES show form4 (image)--->
<CFELSEIF IsDefined("FORM.hidden_noChangesLongDesc")>
    <CFSET step = 4>
    <CFSET formToShow = "admin_hotsheetsProcessingNW4.inc">
<CFELSEIF IsDefined("FORM.submit_uploadImages")>
    <CFSET dir_write = "e:\sites\buyHardwareSupplies\testSite\images\products\newJPGs\">
    <CFSET thisImageName = FORM.hidden_aceNumber>
    <CFSET fullDirectoryUpload = dir_write & Mid(thisImageName, "1", "2") & "\" & thisImageName & ".jpg">

    <CFFILE ACTION="UPLOAD" FILEFIELD="file_image" DESTINATION="#fullDirectoryUpload#" NAMECONFLICT="OVERWRITE">

    <CFIF CFFILE.FileWasSaved EQ "YES">
        <CFQUERY NAME="u_imageNumber" DATASOURCE="#application.bhs_inventory1#">
            UPDATE tb_detail
            SET itm_graph_num = 'getNew'
            WHERE stk_num = '#FORM.hidden_aceNumber#'
        </CFQUERY>
    <CFELSE>
        error uploading image
    </CFIF>
    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#FORM.hidden_aceNumber#'
    </CFQUERY>
    <CFSET debuggedDescription_thisOne = fixDescription(q_detail.description)>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
    </CFQUERY>
    <CFSET bullets          = getBullets(FORM.hidden_aceNumber)>
    <CFSET firstBullet      = bullets.firstBullet>
    <CFSET remainingBullets = bullets.remainingBullets>
    <CFSET step = 5>
    <CFSET formToShow = "admin_hotsheetsProcessingNW5.inc">
<CFELSEIF IsDefined("FORM.hidden_noChangesImage")>
    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#FORM.hidden_aceNumber#'
    </CFQUERY>
    <CFSET debuggedDescription_thisOne = fixDescription(q_detail.description)>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#">
        SELECT vendorName
        FROM tb_vendorNumNam
        WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
    </CFQUERY>
    <CFSET bullets          = getBullets(FORM.hidden_aceNumber)>
    <CFSET firstBullet      = bullets.firstBullet>
    <CFSET remainingBullets = bullets.remainingBullets>
    <CFSET step = 5>
    <CFSET formToShow = "admin_hotsheetsProcessingNW5.inc">






<!---DEFAULT ***************************************************************--->
<CFELSE>2
    <CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#">
    	SELECT *
    	FROM  tb_canceledNew_admin <!---

        <CFIF IsDefined("URL.oldImages")>
            WHERE in_aceNumber IN (
                                    SELECT stk_num
                                    FROM tb_detail
                                    WHERE itm_graph_num != 'getNew'
                                    AND (merch_cls_code NOT IN (477 <!--- plastic fittings ---><!--- ,401 Faucet Parts --->))
                                    )<!---
            AND (in_aceNumber NOT LIKE '4%' OR in_aceNumber LIKE '9%'   ORin_aceNumber LIKE '2%'  )  --->
            AND (ch_status = 'll')
            AND dt_dateUpdated <  '2007-09-01 13:47:58.000'
 --->

        <CFIF IsDefined("URL.oldImages")>
            WHERE in_aceNumber IN (
									SELECT stk_num
									FROM         tb_detail
									WHERE LEFT(itm_graph_num, 1) IS NULL
									OR LEFT(itm_graph_num, 1) = '1' <!--- --gif --->
									OR LEFT(itm_graph_num, 1) = '2' <!--- --gif --->
									AND vendor_no != '05746' <!--- --primeline --->
					                )
            <!--- no plumbing fittings until 773 items @ 20/day from today (11/20) are done --->
			<CFIF DateFormat(Now(),"mm/dd/yy") LTE "12/25/10">
			     AND (in_aceNumber NOT LIKE '4%')
			</CFIF>
            AND (ch_status = 'll')
            AND dt_dateUpdated < #DateAdd("D",-180 ,Now())#

        <CFELSEIF IsDefined("URL.oneQuote")>
            WHERE in_aceNumber IN (
					SELECT ace_sku
					FROM tb_longDesc
					WHERE sequence_number = '01'
					AND (bullet_text LIKE '*%')
					OR  (bullet_text LIKE '"%' AND CHARINDEX ('"',bullet_text, 2) = 0)
                    )


            AND (ch_status = 'll')

        <CFELSEIF IsDefined("URL.lowestSellable")>
            WHERE in_aceNumber IN <!--- (
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code  IN(
                                                        '310',
                                                        '311',
                                                        '341',
                                                        '369',
                                                        '762',
                                                        '150',
                                                        '575',
                                                        '577',
                                                        '682',
                                                        '887',
                                                        '466',
                                                        '475',
                                                        '570',
                                                        '586',
                                                        '679',
                                                        '463',
                                                        '478',
                                                        '488',
                                                        '490',
                                                        '546' <!--- wasn't on ace's list (5408810) --->
                                                        )
                                )
            AND (ch_status = 'nw' OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi' OR ch_status = 'll')
            <!---  AND in_qty = 0 ---><!---
            AND (in_aceNumber LIKE '6%'  OR in_aceNumber LIKE '9%'  <!--- OR in_aceNumber LIKE '2%' ---> ) --->
            AND dt_dateUpdated <  '2007-10-19 13:47:58.000' --->
			                         (2136968,2136976,2136984,2137057,2137065,2137073,2137081,2137099,2137107,2137115,2295079,2295087,2295095,2295103,2295111,2295129,2295137,2295194,2295202,2295251,2295533,2295673,2295806,2295814,2295830,2298107,2298396,2301166,2301331,2301778,2301786,2301794,2301802,2301810,2302560,2302610,2302636,2302685,2305530,3301934,3301975,3302502,3314119,8292823,8292831,8292849,8292856,8292864,8292872)
            AND (ch_status != 'll')
            AND dt_dateUpdated < #DateAdd("D",-5 ,Now())#

        <CFELSEIF IsDefined("URL.verifyInfo")>
            WHERE ch_status = 'vi'<!---
            WHERE in_qty IS NULL
            AND (ch_status = 'nw' OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi' --->

        <!--- non-virgins --->
        <CFELSEIF IsDefined("URL.newWaitingNonVirgin")>
            WHERE ch_status = 'nw'
            AND dt_dateUpdated < #DateAdd("D",-33 ,Now())#<!---
            AND in_aceNumber NOT LIKE '9%' --->

        <!--- NN --->
        <CFELSEIF IsDefined("URL.newNow")>
            WHERE ch_status = 'nn'<!---
            this isn't working
            AND in_aceNumber NOT IN(
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code = 955
                                )   ---> <!---
            no because 0 qty in NN turn into NW --or does it? --->
            AND dt_dateUpdated < #DateAdd("D",-7 ,Now())# <!---
            AND in_aceNumber NOT LIKE '9%' --->
            
        <!--- EL --->
        <CFELSEIF IsDefined("URL.newNow")>
            WHERE ch_status = 'll'
            AND in_aceNumber  IN(
                                SELECT Custom
                                FROM tb_ebay
                                WHERE merch_cls_code = 955
                                ) 
            AND dt_dateUpdated < #DateAdd("D",-7 ,Now())#

        <!--- virgins --->
        <CFELSE>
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
        </CFIF>


<!---   add to admin to always...:

USE bhs_inventory1
SELECT *
    	FROM  tb_canceledNew_admin
WHERE in_aceNumber IN(
SELECT stk_num
FROM tb_detail
WHERE  (upc IS NULL OR upc = '' OR  LEN(upc) < 12 OR upc = '000000000000')
) --->

        <!--- double UPCs ---><!---
        WHERE in_aceNumber IN (
                                    SELECT stk_num
                                    FROM tb_detail
                                    WHERE upc IN (
                                                SELECT upc
                                                FROM tb_detail
                                                GROUP BY upc
                                                HAVING ( COUNT(upc) > 1 )
                                                )

                                )        --->

        <!--- (upc IS NULL OR upc = '' OR  LEN(upc) < 12 OR upc = '000000000000') --->

        <!---
        WHERE
        (
            in_aceNumber IN(
                SELECT stk_num
                FROM tb_detail
                WHERE merch_cls_code = '722'
            )
        )--->
        <!--- grills
        WHERE in_aceNumber IN(
                SELECT stk_num
                FROM tb_detail
                WHERE merch_cls_code = '868'
                AND prod_grp_cod = '01'
            )--->
        <!--- coffeemakers---><!---
        WHERE in_aceNumber IN(
                SELECT stk_num
                FROM tb_detail_newDeleted
                WHERE merch_cls_code = '604'
                AND prod_grp_cod = '04'
            )---><!---
        WHERE in_aceNumber IN(
            SELECT stk_num
            FROM tb_detail
            WHERE (CAST(wgt AS real) < 0.1)
            ) --->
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
</CFIF>
<HR>
<CFOUTPUT>
this user is #thisUser#<BR>
tonysSKU #application.tonysSKU#<BR>
gloriasSKU #application.gloriasSKU#<BR>
lalasSKU #application.lalasSKU#<BR>
jessikasSKU #application.jessikasSKU#<BR>
rosasSKU #application.rosasSKU#<BR>
dontUseSKU1 #dontUseSKU1#<BR>
dontUseSKU2 #dontUseSKU2#<BR>
</CFOUTPUT> 
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="formValidation.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="trimWhitespace.js"></SCRIPT>
<SCRIPT>
    self.resizeTo(614,1010);
    self.moveTo(0,0);
    function openAcenet(){
        window.open('http://www.acehardware-acenet.com','windowNameRight','width=660,height=850,screenX=515,screenY=0,top=0,left=611,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
    }
<CFIF formToShow IS "admin_hotsheetsProcessingNW1.inc">
    function changeNumber(){
        newAceNumber = Trim(form_changeNumber.text_changedNumber.value);
        if(  (!isWholeNumber(newAceNumber))  || (newAceNumber.length < 5 ) || (newAceNumber.length == 6 )   ){
            alert("You tried to change the number to  \"" + (newAceNumber) + "\" \n\nPAY ATTENTION!");
            return false;
        }else{
            //alert("ok, should submit");
            //location.href = 'admin_hotsheetsProcessing.cfm?message=<CFOUTPUT>#aceNumber#</CFOUTPUT>&other=<CFOUTPUT>#aceNumber#</CFOUTPUT>&what=' + what;
            return true ;
        }
    }
    function validateRadios(thisRadioValue){
        if (numberWasCopied==true){
            newAceNumber = Trim(form_changeNumber.text_changedNumber.value);
            if(newAceNumber == '<CFOUTPUT>#aceNumber#</CFOUTPUT>'){
                if(thisRadioValue.value == 'other' || thisRadioValue.value == 'ltl' || thisRadioValue.value == 'no' || thisRadioValue.value == 'no_descAvail' || thisRadioValue.value == 'yes_descAvail' && validateQty()==true){
                    form_radios.submit();
                }else{
                    return false;
                }
            }else{
                alert("Whoa!  What are you doing?  You changed the number but you didn't hit Enter!  Which number are you working on?");
                return false;
            }
        }else{
            alert("You didn't copy and paste the number first.  Make sure your're have <CFOUTPUT>#aceNumber#</CFOUTPUT> open in Acenet.");
        }
    }
</CFIF>
    function validateQty(){
            thisQty = Trim(form_radios.text_availableCorpInv.value);
            if(    (!isWholeNumber(thisQty)) || (!isNotBlank(thisQty))){
                alert("You entered \"" + thisQty + "\" for Available Corp Inv!\nDid you have your coffee this morning?");
                return false;
            }else{
                return true;
            }
    }
    function copyToClipBoard(thisObject){
        thisObject.innerText = thisObject.value;
        thisValue = thisObject.createTextRange();
        thisValue.execCommand("Copy");
        thisObject.style.backgroundColor = 'FFFFCC';
        thisObject.select();
    }

    var numberWasCopied = false;

    function popWindow_writesToOpener(url,windowName,width,height,left,top,location,toolbar){
        msgWindow=open(url,windowName,'menubar=no,toolbar=' + toolbar + ',location=' + location + ',directories=0,titlebar=no,width=' + width + ',height=' + height + ',scrollbars=yes,resizable=yes,left=' + left + ',top=' + top + '');
        msgWindow.focus();
        if (msgWindow.opener == null)
            msgWindow.opener = self;
    }


</SCRIPT>
<CFOUTPUT>
<HEAD>
    <STYLE>
        BODY,TD,INPUT{font-family:verdana;font-size:11px;margin:10,10,5,10}
        BODY{background-color:#bodyBackgroundColor#}
        .small{font-size:10px;color:gray}
        .smallBlack{font-size:10px;}
        .detailUsed         {font:8pt "MS Sans Serif";font-weight:bold;padding:1}
        .detailUsedData     {font:8pt "MS Sans Serif";                 padding:1;border:0px;background-color:white;width:60;margin:0,0,0,0}
        .detailUsedData_desc{font: 8pt 'Arial Narrow';                 padding:1;border:0px;background-color:white;width:150;margin:0,0,0,0}
        .detailNotUsed      {font:8pt "MS Sans Serif";font-weight:bold;padding:1;color:BBBBBB}
        .detailNotUsedData  {font:8pt "MS Sans Serif";                ;padding:1;color:BBBBBB;margin:0,0,0,0}
    </STYLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <TITLE>CN - NW - Step #step#</TITLE>
</HEAD>
<BR>
<SPAN CLASS="header">Canceled/New Admin - <SPAN STYLE="background-Color:yellow">#title#</SPAN> - Step #step#</SPAN><BR>
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingCW.cfm">CW</A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?"><CFIF title IS "NW"><B STYLE=color:red></CFIF>NW (virgins)</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?newWaitingNonVirgin"><CFIF title IS "NW"><B STYLE=color:red></CFIF>NW (non-virgins)</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?oldImages"><CFIF title IS "OI"><B STYLE=color:red></CFIF>OI</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?oneQuote" ><CFIF title IS "OQ"><B STYLE=color:red></CFIF>OQ</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?lowestSellable"><CFIF title IS "LS"><B STYLE=color:red></CFIF>LS</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?verifyInfo"><CFIF title IS "VI"><B STYLE=color:red></CFIF>VI</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?newNow"><CFIF title IS "NN"><B STYLE=color:red></CFIF>NN</B></A>&nbsp;
<A Xstyle="color:C3C3C3" HREF="x"><CFIF title IS "EL"><B STYLE=color:red></CFIF>EL</B></A>&nbsp;
<DIV STYLE="padding:2"></DIV>
<DIV STYLE="border:solid 1px ##green;padding:2;background-color:white">#projectMessage#</DIV>
</CFOUTPUT>


<CFINCLUDE TEMPLATE="#formToShow#">