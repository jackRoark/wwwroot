<!--- ==========================================================================

Template:           admin_hotsheetsResults2.0_upcOnly.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               2/12/17 3:47P Sunday

Description:        

Notes:             
                     
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF IsDefined("URL.hotsheetFile")>
    <CFSETTING requestTimeOut = "18000">
    <CFSET thisFileName = URL.hotsheetFile>
    <CFSET thisFullPath = "Z:\hotsheets\received\HS\EHTS_EVND_EHT2_ERTL\" & thisFileName>
    <CFFILE ACTION="READ" FILE="#thisFullPath#" VARIABLE="entireFile">
         
        
        <CFLOOP LIST="#entireFile#" INDEX="currentLine" DELIMITERS="#chr(13)##chr(10)#">    
                <!--- PART III *************************************************************************************************************************--->
                <!--- **EHT2** UPC code changes *******************************************************************************************************--->                                                             
                <CFIF Left(currentLine,4) IS "EHT2">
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
                    </CFIF>
                </CFIF>
        </CFLOOP>
<CFELSE>
    nothing was loaded here (URL.hotsheetFile is not defined    )
</CFIF>
<br />done<!--- <br /><cfdump var="#SESSION#"> --->