<!--- ==========================================================================

Template:           admin_hotsheetsDisplay.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               10/10/2004

Description:

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">

<CFPARAM NAME="URL.hotsheetFile" DEFAULT="" TYPE="string">

<CFIF URL.hotsheetFile NEQ "">


<CFSET thisFileName = URL.hotsheetFile>
<!--- <CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath = "C:\buyHardwareSupplies\acenet\hotsheets\" & thisFileName>
<CFELSE> ---><!---
    <CFSET thisFullPath = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\" & thisFileName> --->
    <CFSET thisFullPath = "C:\Z\hotsheets\received\HS\EHTS_EVND_EHT2_ERTL\done\" & thisFileName><!---
    <CFSET thisFullPath = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\done\" & thisFileName> --->
<!--- </CFIF> --->

<CFFILE ACTION="READ"
     FILE="#thisFullPath#"
     VARIABLE="entireFile">
     <!---
     <CFOUTPUT>#REReplace(entireFile, "\r",  "<HR>" ,  "all" )#</CFOUTPUT>--->

     <!---
     <CFOUTPUT>#entireFile#</CFOUTPUT>--->
<STYLE>
    TD{font-family:tahoma,arial;font-size:11px;padding:3}
    .header{text-align:center;vertical-align:top}
    .retails{text-align:right;background-color:FFFFD9}

        .couponcode:hover .coupontooltip {display: inline;}
        .coupontooltip{
            display: none;  /* NEW */
            background: yellow;
            position: absolute;
            z-index: 1000;
            width:150;
            text-align: left;
            padding:5px;
            cursor: hand;
        }

</STYLE>
<SCRIPT>
    function toggleColor(rowObject){
        currentColor = rowObject.style.backgroundColor;
        if(currentColor == '#ffffc0'){
            rowObject.style.backgroundColor = 'FFFFFF';
        }else{
            rowObject.style.backgroundColor = 'ffffc0';
        }
    }
</SCRIPT>
<B><CFOUTPUT>#thisFileName#</CFOUTPUT></B>
<TABLE CELLPADDING="0" CELLSPACING="0" CELLPADDING="0" CELLSPACING="0" BORDER="1"<!---  BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" ---> STYLE="border-right: 1px solid white;border-top: 1px solid white;border-bottom: 1px solid #cccccc; border-left: 1px solid #cccccc;">
     <!---
<CFINCLUDE TEMPLATE="admin_hotsheetsDisplayHeaders_EHTS.inc"> --->

<CFSET currentRow = 1>
<CFSET EHTSrow    = 1>
<CFLOOP LIST="#entireFile#" INDEX="currentLine" DELIMITERS="#chr(13)##chr(10)#">

    <CFIF Left(currentLine,4) IS "EHTS">
        <CFINCLUDE TEMPLATE="admin_hotsheets_EHTSvariables.inc">
        <CFOUTPUT>
            <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF>  ONCLICK="this.style.backgroundColor = 'yellow'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                <!---page 18 --->
            	<TD NOWRAP>        #currentRow#(#EHTSrow#)</TD>

            	<TD>               #recordID#</TD>
            	<TD>               #storeNumber#</TD>
            	<TD ALIGN="center"<CFIF changeCentralWareHouse IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeCentralWareHouse#</TD>
            	<TD>               <A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item" ONCLICK="parent.frame_itemOLD.location.href='admin_item.cfm?aceNumber=#aceNumber#&useOLD'">#aceNumber#</A></TD>
            	<TD ALIGN="center">#commGroup#</TD>
      <!---6---><TD NOWRAP>        #description#</TD>

            	<TD ALIGN="right" STYLE="color:navy"> #DecimalFormat(costNoHC)#</TD>
            	<TD ALIGN="right" STYLE="color:navy"> #DecimalFormat(costYesHC)#</TD>
      <!---7---><TD ALIGN="right"> #DecimalFormat(OMcostNoHC)#</TD>
            	<TD ALIGN="right"> #DecimalFormat(OMcostYesHC)#</TD>
      <!---8---><TD CLASS="retails" ALIGN="right" STYLE="color:green"> #retailRegularMatrix#</TD>

      <!---9---><TD CLASS="retails" STYLE="color:green"> #DecimalFormat(retailAce)#</TD>
            	<TD ALIGN="center">#NumberFormat(unitsRetail)#</TD>
            	<TD ALIGN="right" BGCOLOR="aliceblue">#DecimalFormat(OMaceRetail)#</TD>
            	<TD ALIGN="center" NOWRAP>#mfgNum#</TD>
            	<TD>               #vendorNum#</TD>
            	<TD>               #warehousePageSuffix#</TD>
            	<TD ALIGN="center">#OMrsc#</TD>
            	<TD>               #OMtext#</TD>
            	<TD>               #Sblind#</TD>

                <!---page 19 --->
                <TD ALIGN="center">#merchClass#</TD>
                <TD ALIGN="center">#priceStrategyCode#</TD>
                <TD ALIGN="center">#shelfSequence#</TD>
                <TD ALIGN="center">#exceptionMargin#</TD>
     <!---21---><TD ALIGN="center">#weightOrCubic_corrected#</TD>

     <!---22---><TD CLASS="retails" STYLE="color:green"> #DecimalFormat(retailTailored)#</TD>
            	<TD ALIGN="right" BGCOLOR="aliceblue">#DecimalFormat(OMtailoredRetail)#</TD>
                <TD ALIGN="center">#pricingModeCode#</TD>
                <TD ALIGN="center">#NumberFormat(actualMargin,"99.9")#</TD>
                <TD ALIGN="center">#mCode#</TD>

                <!---page 20 --->
                <TD ALIGN="center">#changeCode#<BR>
                <TD ALIGN="center">#bulletinCode#<BR>
                <TD ALIGN="center" BGCOLOR="ivory"<CFIF changeFlag1 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag1#<BR>
                <TD ALIGN="center" BGCOLOR="aliceblue"<CFIF changeFlag2 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag2#<BR>
                <TD ALIGN="center"<CFIF changeFlag3 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag3#<BR>
                <TD ALIGN="center"<CFIF changeFlag4 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag4#<BR>

                <!---page 21 --->
                <TD ALIGN="center"<CFIF changeFlag5 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag5#<BR>
                <TD ALIGN="center" BGCOLOR="ivory"<CFIF changeFlag6 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag6#<BR>
                <TD ALIGN="center" BGCOLOR="aliceblue"<CFIF changeFlag7 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag7#<BR>
                <TD ALIGN="center"<CFIF changeFlag8 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag8#<BR>
                <TD ALIGN="center"<CFIF changeFlag9 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag9#<BR>
                <TD ALIGN="center"<CFIF changeFlag10 IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlag10#<BR>
                <TD ALIGN="center">#replacementStockNumber#<BR>
                <TD ALIGN="center"<CFIF descriptionChangeFlag IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#descriptionChangeFlag#<BR>
                <TD ALIGN="center"<CFIF handlingChargeChangeFlag IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#handlingChargeChangeFlag#<BR>
                <TD ALIGN="center">#defectiveGoodsChangeFlag#<BR>

                <!---page 22 --->
                <TD ALIGN="center">#defectiveGoodsCode#<BR>
                <TD ALIGN="center">#EHTSrequestCode#<BR>
                <TD ALIGN="center">#variableHandlingCharge#<BR>
                <TD ALIGN="center">#variableHandlingChargeFlag#<BR>
                <TD ALIGN="center">#pluggedRetail#<BR>
                <TD ALIGN="center"<CFIF changeFlagPriceStrategyCode IS "Y"> STYLE="color:red;font-weight:bold"</CFIF>>#changeFlagPriceStrategyCode#<BR>
                <TD ALIGN="center">#changeFlagProductDefinitionCode#<BR>
                <TD ALIGN="center">#productGroupCode#<BR>
                <TD ALIGN="center">#productDefinitionCode#<BR>
                <TD ALIGN="center">#centralWarehouseCode#<BR>

                <!---page 23 --->
                <TD ALIGN="center">#releaseOfSoftware#<BR>

            </TR>
        </CFOUTPUT>
        <CFIF currentRow MOD 20>
            <CFINCLUDE TEMPLATE="admin_hotsheetsDisplayHeaders_EHTS.inc">
            <CFFLUSH INTERVAL="100">
        </CFIF>
        <CFSET EHTSrow = EHTSrow + 1>

    <CFELSEIF Left(currentLine,4) IS "ERTL">
        <CFINCLUDE TEMPLATE="admin_hotsheets_ERTLvariables.inc">
        <CFOUTPUT>
            <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF>  ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            	<TD ALIGN="center">#RecordID#</TD>
            	<TD ALIGN="center">#StoreNumber#</TD>
            	<TD ALIGN="center">#ERTLRequestFlag#</TD>
            	<TD ALIGN="center">#ACEStockNumber#</TD>
            	<TD ALIGN="center">#AceRetailAmount#</TD>
            	<TD ALIGN="center">#AceRetailChangeFlag#</TD>
            	<TD ALIGN="center">#Level1RetailAmount#</TD>
            	<TD ALIGN="center">#Level1RetailChangeFlag#</TD>
            	<TD ALIGN="center" style="color:green">#Level2RetailAmount#</TD>
            	<TD ALIGN="center">#Level2RetailChangeFlag#</TD>
            	<TD ALIGN="center">#MRURetailPrice#</TD>
            	<TD ALIGN="center">#MRURetailChangeFlag#</TD>
            	<TD ALIGN="center">#RetailLevelDeptCode#</TD>
            	<TD ALIGN="center">#StockItemDept#</TD>
            	<TD ALIGN="center">#MSURetailUnits#</TD>
            	<TD ALIGN="center">#BrandName#</TD>
            	<TD ALIGN="center">#Brandnamechangeflag#</TD>
            	<TD ALIGN="center">#ConsumerUnitQuantity#</TD>
            	<TD ALIGN="center">#ConsumerUnittext#</TD>
            	<TD ALIGN="center">#Consumerunitchangeflag#</TD>
                <TD CLASS="header" COLSPAN="38" STYLE="background-color:##cccccc">&nbsp;</TD>
            </TR>
        </CFOUTPUT>
        <CFIF NOT currentRow MOD 20>
            <CFINCLUDE TEMPLATE="admin_hotsheetsDisplayHeaders_ERTL.inc">
            <CFFLUSH INTERVAL="100">
        </CFIF>
        <CFSET EHTSrow = EHTSrow + 1>

    <CFELSEIF Left(currentLine,4) IS "EHT2">
        <CFINCLUDE TEMPLATE="admin_hotsheets_EHT2variables.inc">
        <CFOUTPUT>
            <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF>  ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            	<TD ALIGN="center">#RecordID#</TD>
            	<TD ALIGN="center">#StoreNumber#</TD>
            	<TD ALIGN="center"><A HREF="admin_item.cfm?aceNumber=#ACEStockNumber#" TARGET="frame_item">#ACEStockNumber#</A></TD>
            	<TD ALIGN="center">#upc#</TD>
            	<TD ALIGN="center">#ean#</TD>
                <TD CLASS="header" COLSPAN="38" STYLE="background-color:##cccccc">&nbsp;</TD>
            </TR>
        </CFOUTPUT>
    <CFELSEIF Left(currentLine,4) IS "EVND">
        <CFOUTPUT>
        <CFINCLUDE TEMPLATE="admin_hotsheets_EVNDvariables.inc">
            <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF>  ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            	<TD ALIGN="center">#RecordID#</TD>
            	<TD ALIGN="center">#StoreNumber#</TD>
            	<TD ALIGN="center"><A HREF="admin_item.cfm?aceNumber=#ACEStockNumber#" TARGET="frame_item">#ACEStockNumber#</A></TD>

            	<TD ALIGN="center">#vendorNumber#</TD>
            	<TD ALIGN="center">#vendorName#</TD>
                <TD CLASS="header" COLSPAN="38" STYLE="background-color:##cccccc">&nbsp;</TD>
            </TR>
        </CFOUTPUT>
    <CFELSE>
            <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF>  ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            	<TD ALIGN="center">#Left(currentLine,4)#</TD>
            </TR>
    </CFIF>

    <CFSET currentRow = currentRow + 1>
</CFLOOP>

</TABLE>
<BR>
<DIV ALIGN="center">end</DIV>
<CFELSE>
URL.hotsheetFile NEQ "" is true
</CFIF>