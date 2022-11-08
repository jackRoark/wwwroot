<!--- ==========================================================================

Template:           admin_hotsheetsResults.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/23/2004 

Description:        

Notes:              PART I   **EHTS** SKU changes (hotsheets)
                        ==>tb_GTINmfg
                        ==>tb_canceledNew_admin
                        ==>tb_detail2-----------------------------------------------------NEW
                    PART II  **ERTL** Brand, Consumer Unit, MSU 
                        ==>tb_detail2
                    PART III **EHT2** UPC changes
                        ==>tb_GTINmfg
                    PART IV  **EVND** Vendor Changes
                        deprecated vendors table
                     
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFSET SESSION.thisSKU = "none">
<CFSET SESSION.thisSKU2 = "none2">
<CFIF IsDefined("URL.hotsheetFile")>
    <CFSETTING requestTimeOut = "18000"><!---
    <CFPARAM NAME="URL.hotsheetFile" DEFAULT="blank.htm" TYPE="string">--->
    <CFSET thisFileName = URL.hotsheetFile>
    <CFSET thisFullPath = "C:\Z\hotsheets\received\HS\EHTS_EVND_EHT2_ERTL\" & thisFileName>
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
                    <!--- (from updateFrom_qtysDesc.cfm) --->
                    <!--- 3of5 tb_GTINmfg (only insert if sku-mfg pair don't exist)------------>
                    <CFQUERY NAME="q_existsGTINmfg" DATASOURCE="#application.bhs_inventory1#">
                        SELECT TOP 1 1
                        FROM  tb_GTINmfg
                        WHERE vc_sku = '#aceNumber#' 
                        AND   vc_mfg = '#mfgNum#'
                    </CFQUERY>
                    <CFIF q_existsGTINmfg.RecordCount EQ 0>
                        <CFQUERY NAME="i_GTINmfg" DATASOURCE="#application.bhs_inventory1#"> 
                            INSERT INTO tb_GTINmfg(                
                                vc_sku,
                                vc_mfg,
                                dt_updated,
                                vc_source
                                )
                            VALUES(
                                '#aceNumber#',
                                '#mfgNum#',
                                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                                'hotsheets EHTS'
                                )
                        </CFQUERY>
                        <TR  ONCLICK="this.style.backgroundColor = 'BurlyWood'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)#EHTSrow#</TD>
                            <TD colspan=3>
                                inserted sku-mfg in tb_GTINmfg</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                        </TR>                    
                    <CFELSE>
                        <TR  ONCLICK="this.style.backgroundColor = 'BurlyWood'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)#EHTSrow#</TD>
                            <TD colspan=3>
                                sku-mfg already existed in tb_GTINmfg</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                        </TR>                        
                    </CFIF>
                    <!--- 26 canceled & 33 canceled  --->
                    <CFIF changeCode IS "3" OR changeFlag6 IS "Y">
                        <CFSET status = "c2"><!--- deprectated: will get deleted in cn-cw ---><!--- also updates vc_lastHOTstatus --->
                        <CFIF changeCode IS "3">
                            <CFSET lastHOTstatus_reason = "changeCode IS 3 (26 canceled)">
                        <CFELSE>
                            <CFSET lastHOTstatus_reason = "changeFlag6 IS Y (33 canceled)">
                        </CFIF>             
                    <!--- 26 reinstated & 28 new  --->
                    <CFELSEIF changeCode IS "7" OR changeFlag1 IS "Y">
                        <CFSET status = "n2"><!--- also updates vc_lastHOTstatus --->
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
                        <CFSET status = "v2"><!--- also updates vc_lastHOTstatus --->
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
                        <CFSET status = "l2"><!--- also updates vc_lastHOTstatus --->
                        <CFSET lastHOTstatus_reason = "COST or LEVEL2, but NO CHANGE FLAGS">
                    </CFIF>

                    <!---222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222--->
                    <!---...now insert/update in tb_canceledNew_admin --->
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
                                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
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
                    <CFELSE>
                        <!--- don't update if it's already unshippable --->
                        <CFIF q_existsCanceledNew_admin.ch_status NEQ "br" AND
                              q_existsCanceledNew_admin.ch_status NEQ "Hh" AND
                              q_existsCanceledNew_admin.ch_status NEQ "Hr" AND
                              q_existsCanceledNew_admin.ch_status NEQ "Hs" AND
                              q_existsCanceledNew_admin.ch_status NEQ "ld" AND
                              q_existsCanceledNew_admin.ch_status NEQ "ud">
                            <CFQUERY NAME="u_status" DATASOURCE="#application.bhs_inventory1#">
                                UPDATE tb_canceledNew_admin
                                SET dt_dateUpdatedHOT       = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                                    ch_status               = '#status#',
                                    ch_lastHOTstatus        = '#status#',
                                    vc_lastHOTstatus_reason = '#lastHOTstatus_reason#',
                                    vc_reasonDeleted        = 'hotsheet update1'
                                WHERE in_aceNumber = '#aceNumber#'
                            </CFQUERY>
                            <TR ONCLICK="this.style.backgroundColor = 'yellow'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#EHTSrow#</TD>
                                <TD>#status#</TD>
                                <TD>#lastHOTstatus_reason#</TD>
                                <TD STYLE="color:red">was #q_existsCanceledNew_admin.ch_status#, now #status#</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                            </TR>
                        <CFELSE>                            
                            <TR ONCLICK="this.style.backgroundColor = 'yellow'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                <TD>(#currentRow#)#EHTSrow#</TD>
                                <TD>#status#</TD>
                                <TD>#lastHOTstatus_reason#</TD>
                                <TD STYLE="color:red">was #q_existsCanceledNew_admin.ch_status#, now #status#<BR>
                                    no update--was already un-ups-able</TD>
                                <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#aceNumber#</A></TD>
                            </TR>
                        </CFIF>
                    </CFIF>
                    <CFSET EHTSrow = EHTSrow + 1>
                    
                <!--- PART II **************************************************************************************************************************--->
                <!---**ERTL** Alternative Pricing System Data, Brand, Unit qty, txt *********************************************************************--->
                <CFELSEIF Left(currentLine,4) IS "ERTL">
                    <CFINCLUDE TEMPLATE="admin_hotsheets_ERTLvariables.inc">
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
                                si_MSURetailUnits       = #MSURetailUnits#,

                                vc_BrandName            = '#BrandName#',
                                de_ConsumerUnitQuantity = '#ConsumerUnitQuantity#',
                                vc_ConsumerUnittext     = '#ConsumerUnittext#',
                                dt_updatedHOT           = #CreateODBCDateTime(Now())#, 

                                vc_longTitle            = '#description#'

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
                                si_MSURetailUnits,

                                vc_BrandName,
                                de_ConsumerUnitQuantity,
                                vc_ConsumerUnittext,
                                dt_updatedHOT,  

                                vc_longTitle
                                )
                            VALUES(
                                '#AceStockNumber#',

                                #AceRetailAmount#, 
                                #Level1RetailAmount#, 
                                #Level2RetailAmount#, 
                                #MSURetailUnits#,

                                '#BrandName#',
                                '#ConsumerUnitQuantity#',
                                '#ConsumerUnittext#',
                                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">, 

                                '#description#'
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
                    <!--- (from updateFrom_qtysDesc.cfm) --->
                    <!--- 3of5 tb_GTINmfg (only insert if sku-mfg pair don't exist)------------>
                    <CFQUERY NAME="q_existsGTINmfg" DATASOURCE="#application.bhs_inventory1#">
                        SELECT TOP 1 1
                        FROM  tb_GTINmfg
                        WHERE vc_sku  = '#AceStockNumber#' 
                        AND   vc_GTIN = '#ean#'
                    </CFQUERY>
                    <CFIF q_existsGTINmfg.RecordCount EQ 0>
                        <CFQUERY NAME="i_GTINmfg" DATASOURCE="#application.bhs_inventory1#"> 
                            INSERT INTO tb_GTINmfg(                
                                vc_sku,
                                vc_GTIN,
                                dt_updated,
                                vc_source
                                )
                            VALUES(
                                '#AceStockNumber#',
                                '#ean#',
                                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                                'hotsheets EHT2'
                                )
                        </CFQUERY>
                        <TR  ONCLICK="this.style.backgroundColor = 'BurlyWood'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)EHT2</TD>
                            <TD colspan=3>
                                inserted sku-gtin in tb_GTINmfg</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                        </TR>                    
                    <CFELSE>
                        <TR  ONCLICK="this.style.backgroundColor = 'BurlyWood'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD>(#currentRow#)EHT2</TD>
                            <TD colspan=3>
                                sku-gtin already existed in tb_GTINmfg</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                        </TR>                        
                    </CFIF>
                    
                <!--- PART IV *************************************************************************************************************************--->
                <!--- **EVND** update vendorName, vendorNumber******************************************************************************************---> 
                <!--- (deleted) ---><!--- 
                <CFELSE>
                    #currentRow# nothing was read in the file (#Left(currentLine,4)#)<br /> --->
                </CFIF>
            </CFOUTPUT>
            <CFSET currentRow = currentRow + 1>
        </CFLOOP>
    </TABLE>
    </CFSAVECONTENT>

    <CFSET writeToFileName = "C:\Z\hotsheets\received\HS\EHTS_EVND_EHT2_ERTL\logs\log__" & thisFileName & ".html">
    
    <CFFILE ACTION="WRITE" FILE="#writeToFileName#" OUTPUT="#resultsContent#" ADDNEWLINE="yes">
    
    <CFFILE ACTION="READ" FILE="#writeToFileName#" VARIABLE="var_logFile">
    <CFOUTPUT>#var_logFile#</CFOUTPUT>
<br />done<!--- <br /><cfdump var="#SESSION#"> --->
<CFELSE>
    nothing was loaded here (URL.hotsheetFile is not defined    )
</CFIF>