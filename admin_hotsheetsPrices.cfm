<!--- ==========================================================================

Template:           admin_hotsheetsPrices.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/23/2004 

Description:        updating asdf only for now 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFPARAM NAME="URL.hotsheetFile" DEFAULT="09053J10.HSD" TYPE="string">
<CFSET thisFileName = URL.hotsheetFile>

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath = "C:\buyHardwareSupplies\acenet\hotsheets\" & thisFileName>
<CFELSE>
    <CFSET thisFullPath = "E:\sites\buyHardwareSupplies\acenet\hotsheets\" & thisFileName>
</CFIF>

<CFFILE ACTION="READ"
     FILE="#thisFullPath#"
     VARIABLE="entireFile">

<STYLE>BODY,TD{font-family:tahoma,arial;font-size:11px}TD{white-space: nowrap}</STYLE> 
<CFSET currentRow = 1>
<CFOUTPUT>
    Hotsheets Update Log #now()# <B>#Mid(thisFileName,6,3)#</B><BR>
</CFOUTPUT>
<TABLE>
    <CFLOOP LIST="#entireFile#" INDEX="currentLine" DELIMITERS="#chr(13)##chr(10)#">        
        <CFIF Left(currentLine,4) IS "EHTS">
            <CFSCRIPT>
                //page 18 ----------------------------------------------------------
                recordID                = Mid(currentLine,1,4);                     //01
                storeNumber             = Mid(currentLine,5,5);                     //02
                changeCentralWareHouse  = Mid(currentLine,10,1);                    //03
                aceNumber               = Mid(currentLine,11,8);                    //04
                commGroup               = Mid(currentLine,19,2);                    //05
                description             = Mid(currentLine,21,24);                   //06
                OMcostNoHC              = Mid(currentLine,45,7) / 100;              //07
                retailRegularMatrix     = Mid(currentLine,52,7) / 100;              //08 
                
                retailAce               = Mid(currentLine,59,7) / 100;              //09 
                unitsRetail             = Mid(currentLine,66,5);                    //10 
                mfgNum                  = Mid(currentLine,71,15);                   //11 
                vendorNum               = Mid(currentLine,86,5);                    //12
                warehousePageSuffix     = Mid(currentLine,91,6);                    //13 
                OMrsc                   = Mid(currentLine,97,5);                    //14 
                OMtext                  = Mid(currentLine,102,7);                   //15 
                Sblind                  = Mid(currentLine,109,1);                   //16 
                
                //page 19 ----------------------------------------------------------
                merchClass              = Mid(currentLine,110,3);                   //17
                priceStrategyCode       = Mid(currentLine,113,2);                   //18 
                shelfSequence           = Mid(currentLine,115,5);                   //19 
                exceptionMargin         = Mid(currentLine,120,3);                   //20 
                weightOrCubic           = Mid(currentLine,123,5);                   //21 
                
                retailTailored          = Mid(currentLine,128,7) / 100;             //22 
                pricingModeCode         = Mid(currentLine,135,1);                   //23 
                actualMargin            = Mid(currentLine,136,5) / 100;             //24 
                mCode                   = Mid(currentLine,141,1);                   //25 
                
                //page 20 ----------------------------------------------------------
                changeCode              = Mid(currentLine,142,1);                   //26
                bulletinCode            = Mid(currentLine,143,1);                   //27 
                changeFlag1             = Mid(currentLine,144,1);                   //28 
                changeFlag2             = Mid(currentLine,145,1);                   //29 
                changeFlag3             = Mid(currentLine,146,1);                   //30 
                changeFlag4             = Mid(currentLine,147,1);                   //31
                
                //page 21 ----------------------------------------------------------
                changeFlag5             = Mid(currentLine,148,1);                   //32
                changeFlag6             = Mid(currentLine,149,1);                   //33 
                changeFlag7             = Mid(currentLine,150,1);                   //34 
                changeFlag8             = Mid(currentLine,151,1);                   //35 
                changeFlag9             = Mid(currentLine,152,1);                   //36 
                
                changeFlag10                = Mid(currentLine,153,1);               //37 
                replacementStockNumber      = Mid(currentLine,154,8);               //38 
                descriptionChangeFlag       = Mid(currentLine,162,1);               //39 
                handlingChargeChangeFlag    = Mid(currentLine,163,1);               //40 
                defectiveGoodsChangeFlag    = Mid(currentLine,164,1);               //41 
                
                //page 22 ----------------------------------------------------------
                defectiveGoodsCode              = Mid(currentLine,165,2);           //42 
                EHTSrequestCode                 = Mid(currentLine,167,1);           //43 
                variableHandlingCharge          = Mid(currentLine,168,4);           //44 
                variableHandlingChargeFlag      = Mid(currentLine,172,1);           //45 
                pluggedRetail                   = Mid(currentLine,173,1);           //46 
                
                changeFlagPriceStrategyCode     = Mid(currentLine,174,1);           //47 
                changeFlagProductDefinitionCode = Mid(currentLine,175,1);           //48 
                productGroupCode                = Mid(currentLine,176,2);           //49 
                productDefinitionCode           = Mid(currentLine,178,1);           //50 
                centralWarehouseCode            = Mid(currentLine,179,1);           //51 
                
                //page 23 ----------------------------------------------------------
                releaseOfSoftware               = Mid(currentLine,180,1);           //52            
            </CFSCRIPT>
            <CFOUTPUT>
                <!---first update cost and retails no matter what **********--->
                <TR>
                    <TD>#currentRow#</TD>
                    <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                    <TD>update cost & retail</TD>
                    <TD>
                        <CFSET costNoHC = OMcostNoHC / OMrsc>
                        <CFSET highestRetail = Max(retailRegularMatrix, Max(retailAce, retailTailored))>
                        <CFTRY>
                            <CFQUERY NAME="q_updateCost" DATASOURCE="#application.bhs_inventory1#">
                                UPDATE tb_detail
                                SET each_cost = '#NumberFormat(costNoHC,9999.99)#', 
                                    ace_retail = '#NumberFormat(highestRetail,9999.99)#'
                                WHERE stk_num = '#aceNumber#'
                            </CFQUERY>
                            updated successful (see below)
                            <CFCATCH>
                            <SPAN STYLE="color:red">update DID NOT occur</SPAN>
                            </CFCATCH>
                        </CFTRY></TD>
               	</TR>
                
                
                <!---then check for other, less common updates *************--->
                                                
                                                <!---nothing being done on these----------------------------------------------------------------------->
                                                <!--- 26 cancelled (see 38 replacment aceNumber--->
                                                <CFIF changeCode IS "3">
                                                    <TR>
                                                       <TD>#currentRow#</TD>
                                                       <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                       <TD>cancelled 142</TD>
                                                       <TD>(no action taken) repl:<A HREF="admin_item.cfm?aceNumber=#replacementStockNumber#" TARGET="frame_item">#replacementStockNumber#</A></TD>
                                                   	</TR> 
                                                </CFIF>
                                                <!---also 33 canceled ---><!---
                                                <CFIF changeFlag6 IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>cancelled 149</TD>
                                                        <TD>(no action taken) repl:<A HREF="admin_item.cfm?aceNumber=#replacementStockNumber#" TARGET="frame_item">#replacementStockNumber#</A></TD>
                                                   	</TR> 
                                                </CFIF>--->
                                                
                                                
                                                <!---26 retail change ---><!---
                                                <CFIF changeCode IS "5">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>retail (dealer)</TD>
                                                        <TD>#retailRegularMatrix#,#retailAce#,#retailTailored#  (checklistMatix,ace,tailored)</TD>
                                                   	</TR> 
                                                </CFIF>--->
                                                <!---26 reinstated --->
                                                <CFIF changeCode IS "7">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>reinstated</TD>
                                                        <TD>is it there?</TD>
                                                   	</TR> 
                                                </CFIF>
                                                    
                                                <!--- 28 new item--------------------------------------------->
                                                <CFIF changeFlag1 IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>new item</TD>
                                                        <TD>is it there??</TD>
                                                   	</TR> 
                                                </CFIF>                    
                                                <!--- 29 cost ---><!---
                                                <CFIF changeFlag2 IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>cost</TD>
                                                        <TD>
                                                            <CFSET costNoHC = OMcostNoHC / OMrsc>
                                                            <CFSET OMcostYesHC = OMcostNoHC + OMcostNoHC * .10>
                                                            <CFSET costYesHC = OMcostYesHC / OMrsc>
                                                            #DecimalFormat(costNoHC)# (#DecimalFormat(OMcostNoHC)#),
                                                            <CFSET OMcostYesHC = OMcostNoHC + OMcostNoHC * .10>
                                                            #DecimalFormat(costYesHC)# (#DecimalFormat(OMcostYesHC)#)</TD>
                                                   	</TR> 
                                                </CFIF>--->
                    <!--- 30 OM --->
                    <CFIF changeFlag3 IS "Y">
                        <TR>
                            <TD>#currentRow#</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                            <TD>om</TD>
                            <TD>
                                <CFTRY>
                                    <CFQUERY NAME="q_updateOM" DATASOURCE="#application.bhs_inventory1#">
                                        UPDATE tb_detail
                                        SET dom_qty = '#NumberFormat(OMrsc)#'
                                        WHERE stk_num = '#aceNumber#'
                                    </CFQUERY>
                                    updated successful: OMrsc #OMrsc#, (unitsRetail #unitsRetail#)
                                    <CFCATCH>
                                    <SPAN STYLE="color:red">update DID NOT occur: OMrsc #OMrsc#, (unitsRetail #unitsRetail#)</SPAN>
                                    </CFCATCH>
                                </CFTRY></TD>
                       	</TR> 
                    </CFIF>
                    <!--- 31 mfg num  --->
                    <CFIF changeFlag4 IS "Y">
                        <TR>
                            <TD>#currentRow#</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                            <TD>mfg num</TD>
                            <TD>
                                <CFTRY>
                                    <CFQUERY NAME="q_updateMFR" DATASOURCE="#application.bhs_inventory1#">
                                        UPDATE tb_detail
                                        SET mfr_num = '#mfgNum#'
                                        WHERE stk_num = '#aceNumber#'
                                    </CFQUERY>
                                    updated successful: mfgNum #mfgNum#
                                    <CFCATCH>
                                    <SPAN STYLE="color:red">update DID NOT occur: mfgNum #mfgNum#</SPAN>
                                    </CFCATCH>
                                </CFTRY></TD>
                       	</TR> 
                    </CFIF>
                    
                                                <!--- 32 retail units  ---------------------------------------------><!---
                                                <CFIF changeFlag5 IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>retail units </TD>
                                                        <TD>OMrsc #OMrsc#, (unitsRetail #unitsRetail#)</TD>
                                                   	</TR> 
                                                </CFIF>
                                                <!--- 33 cancelled  (see 26 above )--->
                                                
                                                <!--- 34 retail --->
                                                <CFIF changeFlag7 IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>retail (ace buyer)</TD>
                                                        <TD>#retailRegularMatrix#,#retailAce#,#retailTailored#  (checklistMatix,ace,tailored)</TD>
                                                   	</TR> 
                                                </CFIF>--->
                    <!--- 35 merchClass  --->
                    <CFIF changeFlag8 IS "Y">
                        <TR>
                            <TD>#currentRow#</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                            <TD>merchClass</TD>
                            <TD>
                                <CFTRY>
                                    <CFQUERY NAME="q_updateCost" DATASOURCE="#application.bhs_inventory1#">
                                        UPDATE tb_detail
                                        SET merch_cls_code = '#merchClass#'
                                        WHERE stk_num = '#aceNumber#'
                                    </CFQUERY>
                                    updated successful: merchClass #merchClass#
                                    <CFCATCH>
                                    <SPAN STYLE="color:red">update DID NOT occur: merchClass #merchClass#</SPAN>
                                    </CFCATCH>
                                </CFTRY></TD>
                       	</TR> 
                    </CFIF>
                    
                    
                    <!--- 37 prodGroup  --------------------------------------------->
                    <CFIF changeFlag10 IS "Y">
                        <TR>
                            <TD>#currentRow#</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                            <TD>prodGroup</TD>
                            <TD>
                                <CFTRY>
                                    <CFQUERY NAME="q_updateCost" DATASOURCE="#application.bhs_inventory1#">
                                        UPDATE tb_detail
                                        SET prod_grp_cod = '#productGroupCode#'
                                        WHERE stk_num = '#aceNumber#'
                                    </CFQUERY>
                                    updated successful: productGroupCode #productGroupCode#
                                    <CFCATCH>
                                    <SPAN STYLE="color:red">update DID NOT occur: productGroupCode #productGroupCode#</SPAN>
                                    </CFCATCH>
                                </CFTRY></TD>
                       	</TR> 
                    </CFIF>
                    
                    <!--- 39 description  --------------------------------------------->
                    <CFIF descriptionChangeFlag IS "Y">
                        <TR>
                            <TD>#currentRow#</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                            <TD>description</TD>
                            <TD>
                                <CFTRY>
                                    <CFQUERY NAME="q_updateCost" DATASOURCE="#application.bhs_inventory1#">
                                        UPDATE tb_detail
                                        SET description = '#description#'
                                        WHERE stk_num = '#aceNumber#'
                                    </CFQUERY>
                                    updated successful: description #description#
                                    <CFCATCH>
                                    <SPAN STYLE="color:red">update DID NOT occur: description #description#</SPAN>
                                    </CFCATCH>
                                </CFTRY></TD>
                       	</TR> 
                    </CFIF>
                    
                                                <!--- 46 plugged retail  ---------------------------------------------><!---
                                                <CFIF pluggedRetail IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>pluggedRetail</TD>
                                                        <TD>#retailRegularMatrix#,#retailAce#,#retailTailored#  (checklistMatix,ace,tailored)</TD>
                                                   	</TR> 
                                                </CFIF>
                                                <!--- 47 price Strategy Code  (update retail) --->
                                                <CFIF changeFlagPriceStrategyCode IS "Y">
                                                    <TR>
                                                        <TD>#currentRow#</TD>
                                                        <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
                                                        <TD>price Strategy Code</TD>
                                                        <TD>#priceStrategyCode#</TD>
                                                   	</TR> 
                                                </CFIF>--->
                    
                                        
                    
            </CFOUTPUT>
        </CFIF>
    
        <CFSET currentRow = currentRow + 1>    
        <CFIF NOT currentRow MOD 1000>
            <CFFLUSH>
        </CFIF>
    </CFLOOP>
</TABLE>