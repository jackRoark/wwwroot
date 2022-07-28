<!--- ==========================================================================

Template:           admin_hotsheetsResults.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/23/2004 

Description:        

Notes:              PART I   **EHTS** SKU changes (hotsheets)
                    PART II  **ERTL** Alternative Pricing System Data (for a constant level 2 in case it gets changed in EHTS)
                    PART III **EHT2** UPC changes
                    PART IV  **EVND** Vendor Changes
                     
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFSET SESSION.thisSKU = "none">
<CFSET SESSION.thisSKU2 = "none2">
<CFIF IsDefined("URL.hotsheetFile")>
    <CFSETTING requestTimeOut = "18000"><!---
    <CFPARAM NAME="URL.hotsheetFile" DEFAULT="blank.htm" TYPE="string">--->
    <CFSET thisFileName = URL.hotsheetFile>
    <CFSET thisFullPath = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\" & thisFileName>
    <CFFILE ACTION="READ" FILE="#thisFullPath#" VARIABLE="entireFile">
    <CFSET SESSION.thisUPC = "">
         
    <CFSAVECONTENT variable="resultsContent">
    <STYLE>BODY,TD{font-family:tahoma,arial;font-size:11px}TD{white-space: nowrap}</STYLE> 
    <CFSET currentRow = 1>
    <CFOUTPUT>
        #thisFullPath#<B> #thisFileName#</B> <BR>
    </CFOUTPUT>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
           <TD>row</TD>
           <TD>flag</TD>
           <TD>found</TD>
           <TD>action</TD>
           <TD>sku</TD>
           </TR>
        
        <CFSET EHTSrow = 1>
        <CFSET ERTLrow = 1>
        <CFLOOP LIST="#entireFile#" INDEX="currentLine" DELIMITERS="#chr(13)##chr(10)#">
            <CFOUTPUT>
                <!--- PART I **************************************************************************************************************************--->
                <!---**EHTS** SKU changes (hotsheets) *************************************************************************************************--->
                <CFIF Left(currentLine,4) IS "EHTS">
                    <CFINCLUDE TEMPLATE="admin_hotsheets_EHTSvariables.inc">
                    <!---1111111111111111111111111111111111111111111111111111111111111111111111111111111111111--->            
                    <!---check if in tb_detail --->
                    <CFQUERY NAME="q_existsDetail" DATASOURCE="#application.bhs_inventory1#">
                        SELECT stk_num, ace_retail
                        FROM  tb_detail
                        WHERE stk_num = '#aceNumber#'
                    </CFQUERY>
                    <!---if already in tb_detail, update all; set statuses --->
                    <CFIF q_existsDetail.RecordCount GT 0>
                        <CFQUERY name="u_detail" datasource="#application.bhs_inventory1#">
                            UPDATE tb_detail
                            SET description     = '#description#',
                                DOM_QTY         = '#OMrsc#',
                                EACH_COST       = '#costNoHC_trimmed#',
                                <!--- level2 for bhs (now comes from ERTL)
                                ACE_RETAIL      = '#level2_trimmed#', --->
                                UOM_TEXT        = '#OMtext#',
                                MFR_NUM         = '#mfgNum#',
                                DEF_GDS_POLICY  = '#defectiveGoodsCode#',
                                <!--- no because not there and we use getNew 
                                ITM_GRAPH_NUM   = '#text_ITM_GRAPH_NUM#',--->
                                COMDTYGRP_NUM   = '#commGroup#',
                                PROD_GRP_COD    = '#productGroupCode#',
                                MERCH_CLS_CODE  = '#merchClass#',
                                <!--- not in hot
                                RSC             = '#text_RSC#',--->
                                WGT             = '#weightOrCubic_corrected#',
                                <!--- not in hot 
                                CUBIC_MEA       = '#text_CUBIC_MEA#',--->
                                VENDOR_NO       = '#vendorNum#'
                                <!--- neither in hot 
                                UPC             = '#text_UPC#',
                                ABB_CNTRY_NAME  = '#text_ABB_CNTRY_NAME#'--->
                            
                            WHERE stk_num = '#aceNumber#'
                        </CFQUERY>
                        
                        <!---set statuses when already in tb_detail (insert/update in tb_canceledNew_admin later in step 2) --->                    
                        <!---
                        for canceled that were already in tb_detail, status: canceled-waiting (cw) --delete when qty=0 
                        for new      that were already in tb_detail, status: new-need info (ni)    --get info that's missing !!but what about the ones that have already been processed in cn-NW?!!!
                        for cost     that were already in tb_detail, status: now-live (ll)         --live, normal (nothing more needed)
                        for other    that were already in tb_detail, status: verify-info (vi)      --check longDesc
                        --->
                        <!--- 26 canceled & 33 canceled  --->
                        <CFIF changeCode IS "3" OR changeFlag6 IS "Y">
                            <CFSET status = "cw"><!--- deprectated: will get deleted in cn-cw ---><!--- also updates vc_lastHOTstatus --->
                            <CFIF changeCode IS "3">
                                <CFSET lastHOTstatus_reason = "changeCode IS 3 (26 canceled)">
                            <CFELSE>
                                <CFSET lastHOTstatus_reason = "changeFlag6 IS Y (33 canceled)">
                            </CFIF>             
                        <!--- 26 reinstated & 28 new  --->
                        <CFELSEIF changeCode IS "7" OR changeFlag1 IS "Y">
                            <CFSET status = "ni"><!--- also updates vc_lastHOTstatus --->
                            <CFIF changeCode IS "7">
                                <CFSET lastHOTstatus_reason = "changeCode IS 7 (26 reinstated)">
                            <CFELSE>
                                <CFSET lastHOTstatus_reason = "changeFlag1 IS Y (28 new)">
                            </CFIF>             
                        <!--- OTHER DETAILS --->
                        <CFELSEIF   changeFlag3 IS "Y" OR   <!--- OMrsc --->
                                    changeFlag4 IS "Y" OR   <!--- mfgNum --->
                                    changeFlag5 IS "Y" OR   <!--- OMtext --->
                                    changeFlag8 IS "Y" OR   <!--- merchClass --->
                                    changeFlag10 IS "Y" OR  <!--- productGroupCode --->
                                    descriptionChangeFlag      IS "Y" OR <!---39 description--->
                                    variableHandlingChargeFlag IS "Y" OR <!---40 handling Charge--->
                                    defectiveGoodsChangeFlag   IS "Y" <!---41 defective Goods--->
                                    >
                            <CFSET status = "vi"><!--- also updates vc_lastHOTstatus --->
                            <CFIF     changeFlag3 IS "Y">
                                <CFSET lastHOTstatus_reason = "changeFlag3 IS Y (OMrsc)">
                            <CFELSEIF changeFlag4 IS "Y">
                                <CFSET lastHOTstatus_reason = "changeFlag4 IS Y (mfgNum)">
                            <CFELSEIF changeFlag5 IS "Y">
                                <CFSET lastHOTstatus_reason = "changeFlag5 IS Y (OMtext)">
                            <CFELSEIF changeFlag8 IS "Y">
                                <CFSET lastHOTstatus_reason = "changeFlag8 IS Y (merchClass)">
                            <CFELSEIF changeFlag10 IS "Y">
                                <CFSET lastHOTstatus_reason = "changeFlag10 IS Y (productGroupCode)">
                            <CFELSEIF descriptionChangeFlag IS "Y">
                                <CFSET lastHOTstatus_reason = "descriptionChangeFlag IS Y (39 description)">
                            <CFELSEIF variableHandlingChargeFlag IS "Y">
                                <CFSET lastHOTstatus_reason = "variableHandlingChargeFlag IS Y (40 handling Charge)">
                            <CFELSE>
                                <CFSET lastHOTstatus_reason = "defectiveGoodsChangeFlag IS Y (41 defective Goods)">
                            </CFIF>             
                        <CFELSE>
                            <!--- COST LEVEL2, NO CHANGE FLAGS --->
                            <CFSET status = "ll"><!--- also updates vc_lastHOTstatus --->
                            <CFSET lastHOTstatus_reason = "COST or LEVEL2, but NO CHANGE FLAGS">
                        </CFIF>
                        
                        <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)#EHTSrow#</TD>
                            <TD>#status#</TD>
                            <TD>already in tb_detail</TD>
                            <TD>updated in tb_detail
                                <!--- 
                                <CFIF Right(cleanFormat(q_existsDetail.ace_retail),1) IS "0">
                                    <SPAN STYLE="color:red">ace_retail ended in 0, no update (#level2_trimmed#)</SPAN>
                                <CFELSEIF level2_trimmed LT q_existsDetail.ace_retail>
                                    <SPAN STYLE="color:red">level2 (#level2_trimmed#) LT ace_retail (#q_existsDetail.ace_retail#) and updated</SPAN>
                                <CFELSE>
                                    all
                                </CFIF> ---></TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                        </TR>
                        
                    <!---if not in tb_detail, set statuses, insert in tb_detail_newDeleted (because later it will be copied from 
                          from tb_detail_newDeleted and inserted into tb_detail)--->
                    <CFELSE>
                        <!---set statuses for when not in tb_detail (insert/update in tb_canceledNew_admin later in step 2) --->
                        <!---
                        for canceled that weren't in tb_detail, status: canceled-deleted (cd)   --delete(d) permanently 
                        for new      that weren't in tb_detail,         new-waiting (nw)        --add to tb_detail when qty>0
                        for cost     that weren't in tb_detail,         new-now (nn)            --add to tb_detail now 
                        for other    that weren't in tb_detail,         new-now (nn)            --add to tb_detail now 
                        if canc, cd 
                        elseif new, nw 
                        else nn
                        --->                        
                        <!--- 26 canceled & 33 canceled  --->
                        <CFIF changeCode IS "3" OR changeFlag6 IS "Y">
                            <CFSET status = "cd"><!--- also updates vc_lastHOTstatus --->                          
                            <CFIF changeCode IS "3">
                                <CFSET lastHOTstatus_reason = "changeCode IS 3 (26 canceled)--was NOT in tb_detail">
                            <CFELSE>
                                <CFSET lastHOTstatus_reason = "changeFlag6 IS Y (33 canceled)--was NOT in tb_detail">
                            </CFIF>                       
                        <!--- 26 reinstated & 28 new  --->
                        <CFELSEIF changeCode IS "7" OR changeFlag1 IS "Y">
                            <CFSET status = "nw"><!--- also updates vc_lastHOTstatus --->
                            <CFIF changeCode IS "7">
                                <CFSET lastHOTstatus_reason = "changeCode IS 7 (26 reinstated)--was NOT in tb_detail">
                            <CFELSE>
                                <CFSET lastHOTstatus_reason = "changeFlag1 IS Y (28 new)--was NOT in tb_detail">
                            </CFIF>                  
                        <!--- COST LEVEL2, OTHER DETAILS, NO CHANGE FLAGS --->
                        <CFELSE>
                            <CFSET status = "nn"><!--- also updates vc_lastHOTstatus --->
                            <CFSET lastHOTstatus_reason = "COST LEVEL2, NO CHANGE FLAGS--was NOT in tb_detail">
                        </CFIF>
                        <!---check if already in tb_detail_newDeleted --->
                        <CFQUERY NAME="q_exists_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#">
                            SELECT stk_num
                            FROM  tb_detail_newDeleted
                            WHERE stk_num = '#aceNumber#'
                        </CFQUERY>
                        <!---...if not in tb_detail_newDeleted, insert in tb_detail_newDeleted --->
                        <CFIF q_exists_detail_newDeleted.RecordCount EQ 0>
                            <CFQUERY NAME="i_all_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#"> 
                                INSERT tb_detail_newDeleted(
                                    stk_num,
                                    COMDTYGRP_NUM,
                                    description,
                                    DOM_QTY,
                                    EACH_COST,<!--- 
                                    ACE_RETAIL,--->
                                    UOM_TEXT,
                                    MFR_NUM,<!--- 
                                    DEF_GDS_POLICY,
                                    ITM_GRAPH_NUM,--->
                                    PROD_GRP_COD,
                                    MERCH_CLS_CODE,
                                    WGT,<!---
                                    CUBIC_MEA,--->
                                    VENDOR_NO<!---,
                                    UPC,
                                    ABB_CNTRY_NAME --->           
                                    )
                                VALUES(
                                    '#aceNumber#',
                                    '#commGroup#',
                                    '#description#',
                                    '#OMrsc#',
                                    '#costNoHC_trimmed#',<!--- 
                                    '#level2_trimmed#', --->
                                    '#OMtext#',
                                    '#mfgNum#',<!---
                                    DEF_GDS_POLICY,
                                    ITM_GRAPH_NUM,--->
                                    '#productGroupCode#',
                                    '#merchClass#',
                                    '#weightOrCubic_corrected#',<!---
                                    CUBIC_MEA,--->
                                    '#vendorNum#'<!---,
                                    UPC,
                                    ABB_CNTRY_NAME---> 
                                    )
                            </CFQUERY>
                            <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#EHTSrow#</TD>
                                <TD>#status#</TD>
                                <TD>not in tb_detail nor tb_detail_newDeleted</TD>
                                <TD>inserted in tb_detail_newDeleted</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                               </TR>
                        <CFELSE>
                            <!--- update for WOF ---><!--- why wasn't this here before? --->
                            <CFQUERY name="i_all_detail_newDeleted" datasource="#application.bhs_inventory1#">
                                UPDATE tb_detail_newDeleted
                                SET description     = '#description#',
                                    DOM_QTY         = '#OMrsc#',
                                    EACH_COST       = '#costNoHC_trimmed#',<!---
                                    ACE_RETAIL      = '#level2_trimmed#', --->
                                    UOM_TEXT        = '#OMtext#',
                                    MFR_NUM         = '#mfgNum#',
                                    DEF_GDS_POLICY  = '#defectiveGoodsCode#',<!---
                                    ITM_GRAPH_NUM   = '#text_ITM_GRAPH_NUM#',--->
                                    COMDTYGRP_NUM   = '#commGroup#',
                                    PROD_GRP_COD    = '#productGroupCode#',
                                    MERCH_CLS_CODE  = '#merchClass#',<!---
                                    RSC             = '#text_RSC#',--->
                                    WGT             = '#weightOrCubic_corrected#',<!---
                                       CUBIC_MEA       = '#text_CUBIC_MEA#',--->
                                    VENDOR_NO       = '#vendorNum#'<!---
                                    UPC             = '#text_UPC#',
                                    ABB_CNTRY_NAME  = '#text_ABB_CNTRY_NAME#'--->                                
                                WHERE stk_num = '#aceNumber#'
                            </CFQUERY>
                            <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#EHTSrow#</TD>
                                <TD>#status#</TD>
                                <TD>not in tb_detail but already in tb_detail_newDeleted</TD>
                                <TD>updated in tb_detail_newDeleted</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                               </TR>
                        </CFIF>
                    </CFIF>

                    <!---222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222--->
                    <!---...now insert/update/DELETE in tb_canceledNew_admin --->
                    <!---...but not if it was a simple update (ll)----!@#$ why not? BECAUSE THIS IS tb_canceledNew_admin, NOT tb_detail, 
                            AND IT DOESN'T NEED TO BE PROCESSED IN CN 
                            --but it won't be processed in CN because it's LL so update anyway just in case, and for date ---><!--- 
                    <CFIF status NEQ "ll"> --->
                        <CFQUERY NAME="q_existsCanceledNew_admin" DATASOURCE="#application.bhs_inventory1#">
                            SELECT *
                            FROM  tb_canceledNew_admin
                            WHERE in_aceNumber = '#aceNumber#'
                        </CFQUERY>
                        <CFIF q_existsCanceledNew_admin.RecordCount EQ 0>
                            <!---if not in tb_canceledNew_admin, insert and set status --->
                            <CFQUERY NAME="i_canceledNew_admin" DATASOURCE="#application.bhs_inventory1#"> 
                                INSERT tb_canceledNew_admin(
                                    in_aceNumber,
                                    dt_dateUpdatedHOT,
                                    ch_status,
                                    ch_lastHOTstatus,
                                    vc_lastHOTstatus_reason        
                                    )
                                VALUES(
                                    '#aceNumber#',
                                    #CreateODBCDateTime(Now())#,
                                    '#status#', 
                                    '#status#',
                                    '#lastHOTstatus_reason#'
                                    )
                            </CFQUERY>
                            <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#EHTSrow#</TD>
                                <TD>#status#</TD>
                                <TD>not in tb_canceledNew_admin</TD>
                                <TD>inserted in tb_canceledNew_admin</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                               </TR>  
                        <!---if yes in tb_canceledNew_admin, update date, status accordingly --->
                        <CFELSE><!---
                            update if:
                            if was cw and now ni
                            if was ni and now cw 
                            if was ll and now cw 
                            if was ll and now vi 
                            if was vi and now cw 
                            
                            if was cd and now nw 
                            if was nw and now cd 
                            if was nn and now cd 
                            if was nw and now nn 
                            if was ll and now ll --new
                            
                            NOT if already 
                            ud, ld, 

                            what about was cd now nn --no, it'll get reinstated if it comes back
                            --->                    
                            <CFIF   (q_existsCanceledNew_admin.ch_status IS "cw" AND status IS "ni") OR<!--- deprecated, because you won't find any "was cw" because the all would've been deleted in CN_cw --->
                                    (q_existsCanceledNew_admin.ch_status IS "ni" AND status IS "cw") OR
                                    (q_existsCanceledNew_admin.ch_status IS "ll" AND status IS "cw") OR
                                    (q_existsCanceledNew_admin.ch_status IS "ll" AND status IS "vi") OR
                                    (q_existsCanceledNew_admin.ch_status IS "vi" AND status IS "cw") OR
                                    
                                    (q_existsCanceledNew_admin.ch_status IS "cd" AND status IS "nw") OR
                                    (q_existsCanceledNew_admin.ch_status IS "nw" AND status IS "cd") OR
                                    (q_existsCanceledNew_admin.ch_status IS "nn" AND status IS "cd") OR
                                    (q_existsCanceledNew_admin.ch_status IS "nw" AND status IS "nn") OR<!--- 
                                    (q_existsCanceledNew_admin.ch_status IS "cd" AND status IS "nn")  ---><!--- new ---><!--- no, it'll get reinstated if it comes back --->
                                    (q_existsCanceledNew_admin.ch_status IS "ll" AND status IS "ll")<!--- new --->
                                    >
                                <CFQUERY NAME="u_status" DATASOURCE="#application.bhs_inventory1#">
                                    UPDATE tb_canceledNew_admin
                                    SET dt_dateUpdatedHOT = #CreateODBCDateTime(Now())#,
                                        ch_status = '#status#',
                                        ch_lastHOTstatus = '#status#',
                                        vc_lastHOTstatus_reason = '#lastHOTstatus_reason#',
                                        vc_reasonDeleted = 'hotsheet update1'
                                    WHERE in_aceNumber = '#aceNumber#'
                                </CFQUERY>
                                <TR ONCLICK="this.style.backgroundColor = 'yellow'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                    <TD>(#currentRow#)#EHTSrow#</TD>
                                    <TD>#status#</TD>
                                    <TD>already in tb_canceledNew_admin</TD>
                                    <TD STYLE="color:red">was #q_existsCanceledNew_admin.ch_status#, now #status#</TD>
                                    <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                                   </TR>
                              <CFELSE>
                                <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                    <TD>(#currentRow#)#EHTSrow#</TD>
                                    <TD>#status#</TD>
                                    <TD>already in tb_canceledNew_admin</TD>
                                    <TD STYLE="color:lime">was #q_existsCanceledNew_admin.ch_status#, now #status#, no update</TD>
                                    <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                                   </TR>
                            </CFIF>
                        </CFIF><!--- 
                    <CFELSE>  
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'eeeeee'" STYLE="this.style.backgroundColor = 'eeeeee'">
                            <TD>#EHTSrow#</TD>
                            <TD>#status#</TD>
                            <TD>NOT needed in tb_canceledNew_admin (ll)</TD>
                            <TD>NOT updated nor inserted in tb_canceledNew_admin (ll)</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                           </TR>
                    </CFIF> --->
                    <CFSET EHTSrow = EHTSrow + 1>
                    
                <!--- PART II **************************************************************************************************************************--->
                <!---**ERTL** Alternative Pricing System Data, Brand, Unit qty, txt *********************************************************************--->
                <CFELSEIF Left(currentLine,4) IS "ERTL">
                    <CFINCLUDE TEMPLATE="admin_hotsheets_ERTLvariables.inc"><!--- 
                    see if exsit in tb_detail
                        update level2
                    else see if exsit in tb_detail_newDeleted
                        update level2
                    else ERROR

                    see if exist in tb_detail2
                        update all
                    else
                        insert all --->
                    <!--- tb_detail --->
                    <CFQUERY NAME="q_existsDetail" DATASOURCE="#application.bhs_inventory1#">
                        SELECT *
                        FROM  tb_detail
                        WHERE stk_num = '#AceStockNumber#'
                    </CFQUERY>
                    <CFIF q_existsDetail.RecordCount GT 0>
                        <CFQUERY name="u_detail" datasource="#application.bhs_inventory1#">
                            UPDATE tb_detail
                            SET ace_retail = '#Level2RetailAmount#'
                            WHERE stk_num = '#AceStockNumber#'
                        </CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)#ERTLrow#</TD>
                            <TD>&nbsp;</TD>
                            <TD>already in tb_detail</TD>
                            <TD>udpated level2 in tb_detail</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#">#AceStockNumber#</A></TD>
                           </TR>
                    <CFELSE>
                        <CFQUERY NAME="q_exists_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#">
                            SELECT stk_num
                            FROM  tb_detail_newDeleted
                            WHERE stk_num = '#AceStockNumber#'
                        </CFQUERY>
                        <CFIF q_exists_detail_newDeleted.RecordCount GT 0>
                            <CFQUERY name="u_detail" datasource="#application.bhs_inventory1#">
                                UPDATE tb_detail_newDeleted
                                SET ace_retail = '#Level2RetailAmount#'
                                WHERE stk_num = '#AceStockNumber#'
                            </CFQUERY>
                            <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#ERTLrow#</TD>
                                <TD>&nbsp;</TD>
                                <TD>not in tb_detail but already in tb_detail_newDeleted</TD>
                                <TD>udpated level2 in tb_detail_newDeleted</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                               </TR>
                        <CFELSE><!--- 
                            <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#upc#<!--- <B>#EHT2row#</B> ---></TD>
                                <TD>#ean#<!--- &nbsp; ---></TD>
                                <TD><!--- not in tb_detail2 ---></TD>
                                <TD STYLE="color:brown">NOT IN tb_detail_newDeleted</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                               </TR> ---><!--- 
                                <CFABORT SHOWERROR="ERTL sku in neither tb_detail nor tb_detail_newDeleted"> --->
                        </CFIF>
                    </CFIF>
                    <!--- tb_detail2 --->
                    <CFQUERY NAME="q_exists_detail2" DATASOURCE="#application.bhs_inventory1#">
                        SELECT *
                        FROM  tb_detail2
                        WHERE vc_AceStockNumber = '#AceStockNumber#'
                    </CFQUERY>
                    <CFIF q_exists_detail2.RecordCount GT 0>
                        <CFQUERY name="u_detail2" datasource="#application.bhs_inventory1#">
                            UPDATE tb_detail2
                            SET sm_AceRetailAmount      = #AceRetailAmount#,
                                sm_Level1RetailAmount   = #Level1RetailAmount#,
                                sm_Level2RetailAmount   = #Level2RetailAmount#,
                                vc_BrandName            = '#BrandName#',
                                de_ConsumerUnitQuantity = '#ConsumerUnitQuantity#',
                                vc_ConsumerUnittext     = '#ConsumerUnittext#',
                                dt_updatedHOT           = #CreateODBCDateTime(Now())#
                            WHERE vc_AceStockNumber = '#AceStockNumber#'
                        </CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)#ERTLrow#</TD>
                            <TD>&nbsp;</TD>
                            <TD>already in tb_detail2</TD>
                            <TD>udpated all in tb_detail2</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                           </TR>
                    <CFELSE>
                        <CFQUERY NAME="i_detail2" DATASOURCE="#application.bhs_inventory1#"> 
                            INSERT tb_detail2(
                                vc_AceStockNumber,
                                sm_AceRetailAmount,
                                sm_Level1RetailAmount,
                                sm_Level2RetailAmount,
                                vc_BrandName,
                                de_ConsumerUnitQuantity,
                                vc_ConsumerUnittext,
                                dt_updatedHOT
                                )
                            VALUES(
                                '#AceStockNumber#',
                                #AceRetailAmount#, 
                                #Level1RetailAmount#, 
                                #Level2RetailAmount#, 
                                '#BrandName#',
                                '#ConsumerUnitQuantity#',
                                '#ConsumerUnittext#',
                                #CreateODBCDateTime(Now())#
                                )
                        </CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)#ERTLrow#</TD>
                            <TD>blank</TD>
                            <TD>not in tb_detail2</TD>
                            <TD>inserted all in tb_detail2</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                           </TR>
                    </CFIF>        
                    <CFSET ERTLrow = ERTLrow + 1>
                    
                    
                <!--- PART III *************************************************************************************************************************--->
                <!--- **EHT2** UPC code changes *******************************************************************************************************--->                                                             
                <CFELSEIF Left(currentLine,4) IS "EHT2">
                    <CFINCLUDE TEMPLATE="admin_hotsheets_EHT2variables.inc">
    			    <!--- if first time --->
    			    <CFIF SESSION.thisSKU NEQ '#AceStockNumber#'>
    			        <CFSET SESSION.thisSKU = "#AceStockNumber#">
    			                  
    			        <!--- first do tb_detail --->         
    			        <CFQUERY NAME="q_existsDetail" DATASOURCE="#application.bhs_inventory1#">
    			            SELECT *
    			            FROM  tb_detail
    			            WHERE stk_num = '#AceStockNumber#'
    			        </CFQUERY>
    			        <CFIF q_existsDetail.RecordCount GT 0>                                                          
    			            <CFQUERY name="u_detailupc" datasource="#application.bhs_inventory1#">                        
    			                UPDATE tb_detail
    			                SET upc = '#upc#'
    			                WHERE stk_num = '#AceStockNumber#'
    			            </CFQUERY>
    			            <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
    			                <TD>(#currentRow#)(a1)#upc#<!--- <B>#EHT2row#</B> ---></TD>
    			                <TD>#ean#<!--- &nbsp; ---></TD>
    			                <TD><!--- not in tb_detail2 ---></TD>
    			                <TD>updated tb_detail</TD>
    			                <TD><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
    			            </TR>
    			        <!--- else, tb_detail_newDeleted --->
    			        <CFELSE>
    			            <CFQUERY NAME="q_exists_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#">
    			                SELECT stk_num
    			                FROM  tb_detail_newDeleted
    			                WHERE stk_num = '#AceStockNumber#'
    			            </CFQUERY>
    			            <CFIF q_exists_detail_newDeleted.RecordCount EQ 0>
    			                <CFQUERY NAME="i_all_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#"> 
    			                    INSERT tb_detail_newDeleted(
    			                        stk_num,
    			                        UPC         
    			                        )
    			                    VALUES(
    			                        '#AceStockNumber#',
    			                        '#upc#'
    			                        )
    			                </CFQUERY>
    			                <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
    			                    <TD>(#currentRow#)EHT2</TD>
    			                    <TD></TD>
    			                    <TD>not in tb_detail nor tb_detail_newDeleted</TD>
    			                    <TD>inserted in tb_detail_newDeleted</TD>
    			                    <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
    			                   </TR>
    			            <CFELSE>
    			                <CFQUERY name="i_all_detail_newDeleted" datasource="#application.bhs_inventory1#">
    			                    UPDATE tb_detail_newDeleted
    			                    SET UPC = '#upc#'                          
    			                    WHERE stk_num = '#AceStockNumber#'
    			                </CFQUERY>
    			                <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
    			                    <TD>(#currentRow#)EHT2</TD>
    			                    <TD></TD>
    			                    <TD>not in tb_detail but already in tb_detail_newDeleted</TD>
    			                    <TD>updated in tb_detail_newDeleted</TD>
    			                    <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
    			                   </TR>
    			            </CFIF>
    			        </CFIF>
    			                         
    			        <!--- then do tb_detail2 --->
    			        <CFQUERY NAME="q_exists_detail2" DATASOURCE="#application.bhs_inventory1#">
    			            SELECT *
    			            FROM  tb_detail2
    			            WHERE vc_AceStockNumber = '#AceStockNumber#'
    			        </CFQUERY>                                   
    			        <CFIF q_exists_detail2.RecordCount GT 0>
    			            <CFQUERY name="u_detail2upc" datasource="#application.bhs_inventory1#">
    			                UPDATE tb_detail2
    			                SET ch_upc             = '#upc#',
    			                    ch_ean             = '#ean#',
    			                    dt_updatedHOT      = #CreateODBCDateTime(Now())#
    			                WHERE vc_AceStockNumber = '#AceStockNumber#'
    			            </CFQUERY>
    			            <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
    			                <TD>(#currentRow#)(b1)#upc#<!--- <B>#EHT2row#</B> ---></TD>
    			                <TD>#ean#<!--- &nbsp; ---></TD>
    			                <TD><!--- not in tb_detail2 ---></TD>
    			                <TD>updated tb_detail2</TD>
    			                <TD>#AceStockNumber#</TD>
    			               </TR>
    			        <CFELSE>
    			            <CFQUERY NAME="i_detail2" DATASOURCE="#application.bhs_inventory1#"> 
    			                INSERT tb_detail2(
    			                    vc_AceStockNumber,
    			                    ch_upc,
    			                    ch_ean,
    			                    dt_updatedHOT)
    			                VALUES(
    			                    '#AceStockNumber#',
    			                    '#upc#',
    			                    '#ean#',
    			                    #CreateODBCDateTime(Now())#
    			                    )
    			            </CFQUERY>
    			            <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
    			                <TD>(#currentRow#)(b2)#upc#<!--- <B>#EHT2row#</B> ---></TD>
    			                <TD>#ean#<!--- &nbsp; ---></TD>
    			                <TD><!--- not in tb_detail2 ---></TD>
    			                <TD><span style=color:red>inserted</span> tb_detail2</TD>
    			                <TD>#AceStockNumber#</TD>
    			               </TR>
    			        </CFIF>
    			                    
    			                    
    			     <!--- else flag db and skip update --->
    			     <CFELSE>
    			         <CFQUERY name="u_detail2" datasource="#application.bhs_inventory1#">                        
    			             UPDATE tb_detail2
    			             SET b_multipleUPCs         = 1,
    			                 dt_updatedHOT           = #CreateODBCDateTime(Now())#
    			             WHERE vc_AceStockNumber    = '#AceStockNumber#'
    			         </CFQUERY>
    			         <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
    			             <TD>(#currentRow#)(a2)#upc#<!--- <B>#EHT2row#</B> ---></TD>
    			             <TD>#ean#<!--- &nbsp; ---></TD>
    			             <TD><!--- not in tb_detail2 ---></TD>
    			             <TD>was repeat: b_multipleUPCs = 1</TD>
    			             <TD>#AceStockNumber#</TD>
    			         </TR>
    			     </CFIF>    
                    
                <!--- PART IV *************************************************************************************************************************--->
                <!--- **EVND** update vendorName, vendorNumber******************************************************************************************--->  
    			<!--- not update tb_detail here because it prolly already was in EHST --->       
                <CFELSEIF Left(currentLine,4) IS "EVND">

                    <CFINCLUDE TEMPLATE="admin_hotsheets_EVNDvariables.inc">
                    <!--- see if vendor number there already --->
                    <CFQUERY NAME="q_exists_vendor" DATASOURCE="#application.bhs_inventory1#">
                        SELECT *
                        FROM  tb_vendorNumNam
                        WHERE vendorNumber = '#vendorNumber#'
                    </CFQUERY>
                    <CFIF q_exists_vendor.RecordCount GT 0>
                        <CFQUERY name="u_vendor" datasource="#application.bhs_inventory1#">
                            UPDATE tb_vendorNumNam
                            SET vendorName = '#vendorName#'
                            WHERE vendorNumber = '#vendorNumber#'
                        </CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)<!--- <B>#EVNDrow#</B> --->#vendorNumber#</TD>
                            <TD>#vendorName#<!--- &nbsp; ---></TD>
                            <TD><!--- not in tb_detail2 ---></TD>
                            <TD>updated in tb_vendorNumNam</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                           </TR>
                    <CFELSE>
                        <CFQUERY NAME="i_vendor" DATASOURCE="#application.bhs_inventory1#"> 
                            INSERT tb_vendorNumNam(
                                vendorName,
                                vendorNumber)
                            VALUES(
                                '#vendorName#',
                                '#vendorNumber#')
                        </CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)<!--- <B>#EVNDrow#</B> --->#vendorNumber#</TD>
                            <TD>#vendorName#<!--- &nbsp; ---></TD>
                            <TD><!--- not in tb_detail2 ---></TD>
                            <TD><SPAN STYLE=color:blue>inserted</SPAN> in tb_vendorNumNam</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                           </TR>
                    </CFIF>
    			<CFELSE>
    				#currentRow# nothing was read in the file (#Left(currentLine,4)#)<br />
                </CFIF>
            </CFOUTPUT>
            <CFSET currentRow = currentRow + 1><!---  
            <CFIF NOT currentRow MOD 1000>
                <CFFLUSH>
            </CFIF> --->
        </CFLOOP>
    </TABLE>
    </CFSAVECONTENT>

    <CFSET writeToFileName = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\logs\log__" & thisFileName & ".html">
    
    <CFFILE ACTION="WRITE" FILE="#writeToFileName#" OUTPUT="#resultsContent#" ADDNEWLINE="yes">
    
    <CFFILE ACTION="READ" FILE="#writeToFileName#" VARIABLE="var_logFile">
    <CFOUTPUT>#var_logFile#</CFOUTPUT>
<CFELSE>
    nothing was loaded here (URL.hotsheetFile is not defined    )
</CFIF>
<br />done<!--- <br /><cfdump var="#SESSION#"> --->