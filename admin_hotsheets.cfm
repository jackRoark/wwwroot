<!--- ==========================================================================

Template:           admin_hotsheets.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/10/2004 

Description:        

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
     <!---
     <CFOUTPUT>#REReplace(entireFile, "\r",  "<HR>" ,  "all" )#</CFOUTPUT>--->
     
     <!---
     <CFOUTPUT>#entireFile#</CFOUTPUT>--->
     
     
<STYLE>
TD{font-family:tahoma,arial;font-size:11px;padding:3}
.header{text-align:center}
.retails{text-align:right;background-color:FFFFD9}
</STYLE>     
<B><CFOUTPUT>#thisFileName#</CFOUTPUT></B>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
     
<CFINCLUDE TEMPLATE="admin_hotsheetsHeaders.inc">

<CFSET currentRow = 1>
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
        <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF>  ONCLICK="this.style.backgroundColor = 'FFFFE1'">
            <!---page 18 --->
        	<TD>               #currentRow#</TD>
            
        	<TD>               #recordID#</TD>
        	<TD>               #storeNumber#</TD>
        	<TD ALIGN="center">#changeCentralWareHouse#</TD>
        	<TD>               <A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
        	<TD ALIGN="center">#commGroup#</TD>
        	<TD NOWRAP>               #description#</TD>
            
            
            <CFSET costNoHC = OMcostNoHC / OMrsc>
            <CFSET OMcostYesHC = OMcostNoHC + OMcostNoHC * .10>
            <CFSET costYesHC = OMcostYesHC / OMrsc>
        	<TD ALIGN="right" STYLE="color:navy"> #DecimalFormat(costNoHC)#</TD>
        	<TD ALIGN="right" STYLE="color:navy"> #DecimalFormat(costYesHC)#</TD>
        	<TD ALIGN="right"> #DecimalFormat(OMcostNoHC)#</TD>
        	<TD ALIGN="right"> #DecimalFormat(OMcostYesHC)#</TD>
            
        	<TD ALIGN="right"> #retailRegularMatrix#</TD>
            
        	<TD CLASS="retails"> #DecimalFormat(retailAce)#</TD>
        	<TD ALIGN="center">#NumberFormat(unitsRetail)#</TD>
            <CFSET OMaceRetail = retailAce * OMrsc>
        	<TD ALIGN="right" BGCOLOR="aliceblue">#DecimalFormat(OMaceRetail)#</TD>
        	<TD ALIGN="center" NOWRAP>#mfgNum#</TD>
        	<TD>               #vendorNum#</TD>
        	<TD>               #warehousePageSuffix#</TD>
        	<TD ALIGN="center">#NumberFormat(OMrsc)#</TD>
        	<TD>               #OMtext#</TD>
        	<TD>               #Sblind#</TD>
            
            <!---page 19 --->
            <TD ALIGN="center">#merchClass#</TD>
            <TD ALIGN="center">#priceStrategyCode#</TD>
            <TD ALIGN="center">#shelfSequence#</TD>
            <TD ALIGN="center">#exceptionMargin#</TD>
            <TD ALIGN="center">#NumberFormat(weightOrCubic,"99.9")#,#weightOrCubic#</TD>
            
            <TD CLASS="retails"> #DecimalFormat(retailTailored)#</TD>
            <CFSET OMtailoredRetail = retailTailored * OMrsc>
        	<TD ALIGN="right" BGCOLOR="aliceblue">#DecimalFormat(OMtailoredRetail)#</TD>
            <TD ALIGN="center">#pricingModeCode#</TD>
            <TD ALIGN="center">#NumberFormat(actualMargin,"99.9")#</TD>
            <TD ALIGN="center">#mCode#</TD>
    
            <!---page 20 --->
            <TD ALIGN="center">#changeCode#<BR>
            <TD ALIGN="center">#bulletinCode#<BR>
            <TD ALIGN="center"<CFIF changeFlag1 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag1#<BR>
            <TD ALIGN="center" BGCOLOR="aliceblue"<CFIF changeFlag2 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag2#<BR>
            <TD ALIGN="center"<CFIF changeFlag3 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag3#<BR>
            <TD ALIGN="center"<CFIF changeFlag4 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag4#<BR>
            
            <!---page 21 --->
            <TD ALIGN="center"<CFIF changeFlag5 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag5#<BR>
            <TD ALIGN="center"<CFIF changeFlag6 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag6#<BR>
            <TD ALIGN="center" BGCOLOR="aliceblue"<CFIF changeFlag7 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag7#<BR>
            <TD ALIGN="center"<CFIF changeFlag8 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag8#<BR>
            <TD ALIGN="center"<CFIF changeFlag9 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag9#<BR>
            <TD ALIGN="center"<CFIF changeFlag10 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag10#<BR>
            <TD ALIGN="center">#replacementStockNumber#<BR>
            <TD ALIGN="center">#descriptionChangeFlag#<BR>
            <TD ALIGN="center">#handlingChargeChangeFlag#<BR>
            <TD ALIGN="center">#defectiveGoodsChangeFlag#<BR>
            
            <!---page 22 --->
            <TD ALIGN="center">#defectiveGoodsCode#<BR>
            <TD ALIGN="center">#EHTSrequestCode#<BR>
            <TD ALIGN="center">#variableHandlingCharge#<BR>
            <TD ALIGN="center">#variableHandlingChargeFlag#<BR>
            <TD ALIGN="center">#pluggedRetail#<BR>
            <TD ALIGN="center">#changeFlagPriceStrategyCode#<BR>
            <TD ALIGN="center">#changeFlagProductDefinitionCode#<BR>
            <TD ALIGN="center">#productGroupCode#<BR>
            <TD ALIGN="center">#productDefinitionCode#<BR>
            <TD ALIGN="center">#centralWarehouseCode#<BR>
            
            <!---page 23 --->
            <TD ALIGN="center">#releaseOfSoftware#<BR>
    
        </TR>
        </CFOUTPUT>
        <CFIF NOT currentRow MOD 40>
            <CFINCLUDE TEMPLATE="admin_hotsheetsHeaders.inc">
            <CFFLUSH INTERVAL="5000">
        </CFIF>
    </CFIF>

    <CFSET currentRow = currentRow + 1>    
</CFLOOP>
     
</TABLE>