<!--- ==========================================================================

Template:           admin_hotsheetsResults_UPConly.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/23/2004 

Description:        

Notes:              **EHTS** SKU changes (hotsheets)
                    **ERTL** Alternative Pricing System Data (for a constant level 2 in case it gets changed in EHTS)
                    **EHT2** UPC changes
                    **EVND** Vendor Changes
                    
                    apparently I wrote this to update a bunch of hotsheets, then
                    then to update a bunch of UPCs using admin_hotsheetsList.cfm
                     
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFSET SESSION.thisSKU = "none">
<CFSET SESSION.thisSKU2 = "none2">
<CFIF IsDefined("URL.hotsheetFile")>
    <CFSETTING requestTimeOut = "18000"><!---
    <CFPARAM NAME="URL.hotsheetFile" DEFAULT="blank.htm" TYPE="string">--->
    <CFSET thisFileName = URL.hotsheetFile>
    <CFSET thisFullPath = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\done\" & thisFileName>
    <CFFILE ACTION="READ" FILE="#thisFullPath#" VARIABLE="entireFile">
    <CFSET SESSION.thisUPC = "">
         
    <STYLE>BODY,TD{font-family:tahoma,arial;font-size:11px}TD{white-space: nowrap}</STYLE> 
    <CFSET currentRow = 1>
    <CFOUTPUT>
        <B>#thisFileName#</B> <BR>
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
            <!---**EHTS** SKU changes (hotsheets) --->
            <CFIF Left(currentLine,4) IS "EHTS">
                <CFINCLUDE TEMPLATE="admin_hotsheets_EHTSvariables.inc">
                    <!---1111111111111111111111111111111111111111111111111111111111111111111111111111111111111--->            
                    <!---check if in tb_detail --->
                    <CFQUERY NAME="q_existsDetail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0,12, 0, 0)#">
                        SELECT stk_num, ace_retail
                        FROM  tb_detail
                        WHERE stk_num = '#aceNumber#'
                    </CFQUERY>
                    <!---if already in tb_detail, update all; set statuses --->
                    <CFIF q_existsDetail.RecordCount GT 0>
                        <CFQUERY name="u_detail" datasource="#application.bhs_inventory1#">
                            UPDATE tb_detail
                            SET 
                                EACH_COST       = '#costNoHC_trimmed#',
                                WGT             = '#weightOrCubic_corrected#'
                            WHERE stk_num = '#aceNumber#'
                        </CFQUERY>
                    </CFIF>

                
                
            <!--- **EHT2** UPC code changes *******************************************************************************************************--->                                                             
            <CFELSEIF Left(currentLine,4) IS "EHT2">
                <CFINCLUDE TEMPLATE="admin_hotsheets_EHT2variables.inc">
                <CFQUERY NAME="q_existsDetail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0,12, 0, 0)#">
                    SELECT *
                    FROM  tb_detail
                    WHERE stk_num = '#AceStockNumber#'
                </CFQUERY>
                                                    
                <CFIF q_existsDetail.RecordCount GT 0>
                                                    
                    <!--- first do tb_detail --->
                     <!--- if first time --->
                     <CFIF SESSION.thisSKU NEQ '#AceStockNumber#'>
                         <CFSET SESSION.thisSKU = "#AceStockNumber#">
                         
                         <CFQUERY name="u_detailupc" datasource="#application.bhs_inventory1#">                        
                             UPDATE tb_detail
                             SET upc = '#upc#'
                             WHERE stk_num = '#AceStockNumber#'
                         </CFQUERY>
                         <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                             <TD>(a1)#upc#<!--- <B>#EHT2row#</B> ---></TD>
                             <TD>#ean#<!--- &nbsp; ---></TD>
                             <TD><!--- not in tb_detail2 ---></TD>
                             <TD>updated tb_detail</TD>
                             <TD><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                         </TR>
                     <!--- else flag db and skip update --->
                     <CFELSE>
                         <CFQUERY name="u_detail2" datasource="#application.bhs_inventory1#">                        
                             UPDATE tb_detail2
                             SET b_multipleUPCs         = 1,
                                 dt_updatedHOT           = #CreateODBCDateTime(Now())#
                             WHERE vc_AceStockNumber    = '#AceStockNumber#'
                         </CFQUERY>
                         <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                             <TD>(a2)#upc#<!--- <B>#EHT2row#</B> ---></TD>
                             <TD>#ean#<!--- &nbsp; ---></TD>
                             <TD><!--- not in tb_detail2 ---></TD>
                             <TD>was repeat: b_multipleUPCs = 1</TD>
                             <TD>#AceStockNumber#</TD>
                         </TR>
                     </CFIF>                   
                     
                     <!--- then do tb_detail2 --->
                     <CFQUERY NAME="q_exists_detail2" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0,12, 0, 0)#">
                         SELECT *
                         FROM  tb_detail2
                         WHERE vc_AceStockNumber = '#AceStockNumber#'
                     </CFQUERY>                             
                     <!--- if first time --->
                     <CFIF SESSION.thisSKU2 NEQ '#AceStockNumber#'>
                         <CFSET SESSION.thisSKU2 = "#AceStockNumber#">
                         <!--- then update/insert --->            
                         <CFIF q_exists_detail2.RecordCount GT 0>
                             <CFQUERY name="u_detail2upc" datasource="#application.bhs_inventory1#">
                                 UPDATE tb_detail2
                                 SET ch_upc             = '#upc#',
                                     ch_ean             = '#ean#',
                                     dt_updatedHOT      = #CreateODBCDateTime(Now())#
                                 WHERE vc_AceStockNumber = '#AceStockNumber#'
                             </CFQUERY>
                             <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                                 <TD>(b1)#upc#<!--- <B>#EHT2row#</B> ---></TD>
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
                                 <TD>(b2)#upc#<!--- <B>#EHT2row#</B> ---></TD>
                                 <TD>#ean#<!--- &nbsp; ---></TD>
                                 <TD><!--- not in tb_detail2 ---></TD>
                                 <TD><span style=color:red>inserted</span> tb_detail2</TD>
                                 <TD>#AceStockNumber#</TD>
                                </TR>
                         </CFIF>
                     </CFIF>
                              
                </CFIF><!--- CFIF q_existsDetail.RecordCount GT 0 --->
            </CFIF>
            </CFOUTPUT>
            <!---
            <CFSET currentRow = currentRow + 1>    
            <CFIF NOT currentRow MOD 1000>
                <CFFLUSH>
            </CFIF>
            b--->
        </CFLOOP>
    </TABLE>
<CFELSE>
    nothing was loaded here (URL.hotsheetFile is not defined    )
</CFIF>