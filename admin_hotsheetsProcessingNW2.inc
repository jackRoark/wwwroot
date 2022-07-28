<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW2.inc  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/17/2005 

Description:        include for step 2 for nw (enter detials)

Notes:              this is an include of which after it is a CFEXIT 
                                        
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFQUERY NAME="q_detail" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM  tb_detail
    WHERE stk_num = #FORM.hidden_aceNumber# 
</CFQUERY>
<CFIF q_detail.RecordCount IS 0>
    <CFABORT SHOWERROR="tony's custom error: This SKU doesn't exist in tb_detail.">
</CFIF>
<CFQUERY name="q_vendor" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_vendorNumNam
    WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
</CFQUERY>


<SCRIPT>
    desc        = false;
    eachCost    = false;
    om          = false;
    uom         = false;
    <CFIF Left(q_detail.ace_retail,1) NEQ "0">
        level2  = false;
    <CFELSE>
        level2  = true;
    </CFIF>
    level2      = false;
    mfg         = false;
    vendorName  = true;
    vendorNumber = false;
    omWgt       = false;
    cube        = false;
    merchClass  = false;
    prodGroup   = false;
    upc         = false;
    country     = false;
    
    function checkOff(thisElement){
        thisElement.style.color = '#BBBBBB';
    }
    function checkOn(thisElement){
        thisElement.style.color = 'black';
    }
    function checkOnID(thisID){
        document.getElementById(thisID).style.color = 'black';
    }
    function checkOffID(thisID){
        document.getElementById(thisID).style.color = '#BBBBBB';
    }

    function validateDetail(){
        if( desc == false || eachCost == false || om == false || uom == false || level2 == false || mfg == false || vendorName == false || vendorNumber == false || omWgt == false || cube == false || merchClass == false || prodGroup == false || upc == false || country == false){
            alert("You missed one!: \n\ndesc " + desc + "\neachCost " + eachCost + "\nom " + om + "\nuom " + uom + "\nlevel2 " + level2 + "\nmfg " + mfg + "\nvendorName " + vendorName + "\nvendorNumber " + vendorNumber + "\nomWgt " + omWgt + "\ncube " + cube + "\nmerchClass " + merchClass + "\nprodGroup " + prodGroup + "\nupc " + upc + "\ncountry " + country);
            //alert("You missed one!");
            return false;
        }else if(!isNotBlank(document.form2.text_description.value)){
            alert("Check 'Desc'.");
            return false;
        }else if(!isFloat(document.form2.text_eachCost.value) || !isNotBlank(document.form2.text_eachCost.value)){
            alert("Check 'Each Cost'.");  
            return false;
        }else if(!isWholeNumber(document.form2.text_domQty.value) || !isNotBlank(document.form2.text_domQty.value)){
            alert("Check 'Order Mult'.");  
            return false;
        }else if(!isFloat(document.form2.text_aceRetail.value) || !isNotBlank(document.form2.text_aceRetail.value)){
            alert("Check 'Level 2'.");                 
            return false;     
        }else if(!isNotBlank(document.form2.text_mfgNum.value)){
            alert("Check 'MFG #'.");
            return false;
        }else if(!isFloat(document.form2.text_wgt.value) || !isNotBlank(document.form2.text_wgt.value)){
            alert("Check 'OM Weight'.");                 
            return false;     

        }else if(!isNotBlank(document.form2.text_vendorName.value)){
            alert("Check 'Vndr Name'.");                 
            return false;     
        }else if(!isNotBlank(document.form2.text_vendorNumber.value) || !isWholeNumber(document.form2.text_vendorNumber.value)){
            alert("Check 'Vndr#'.");                 
            return false;     
        }else if(!isFloat(document.form2.text_cubicMea.value) || !isNotBlank(document.form2.text_cubicMea.value)){
            alert("Check 'Cube By OM'.");                 
            return false;     
        }else if(!isWholeNumber(document.form2.text_merchClsCode.value) || !isNotBlank(document.form2.text_merchClsCode.value) || document.form2.text_merchClsCode.value.length != 3){
            alert("Check 'Class'." + document.form2.text_merchClsCode.value); 
            return false; 
        }else if(!isWholeNumber(document.form2.text_prodGrpCod.value) || !isNotBlank(document.form2.text_prodGrpCod.value) || document.form2.text_prodGrpCod.value.length != 2){
            alert("Check 'Prod Group'."); 
            return false; 
        }else if(!isWholeNumber(document.form2.text_upc.value) || !isNotBlank(document.form2.text_upc.value) || document.form2.text_upc.value.length != 12){
            alert("Check 'UPC'.");  
            return false;
        }else if(!isNotBlank(document.form2.text_country.value)){
            alert("Check 'Country'.");  
            return false;
        }else{
            return true;
        }
    }
</SCRIPT>

<BR>
<FORM NAME="form2" METHOD="post" ONSUBMIT="return validateDetail()">

<CFOUTPUT>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR>
        	<TD COLSPAN="4" STYLE="color:#messageColor#;font-weight:bold">
                #message#<BR>
                Now do Step 2 below.</TD>
        </TR>
        <TR>
            <TD ALIGN="center" COLSPAN="4">
                <SPAN STYLE="FONT: bold 22pt 'Times New Roman'; HEIGHT: 24pt">#FORM.hidden_aceNumber#</SPAN><BR>
                <SPAN ID="desc" CLASS="detailUsed" ONCLICK="checkOff(this);desc = true;">Desc</SPAN>
                <INPUT TYPE="Text" NAME="text_description" VALUE="#HTMLEditFormat(Trim(q_detail.description))#" CLASS="detailUsedData_desc" ONCLICK="this.select()" ONFOCUS="checkOffID('desc');desc = true;" ONFOCUS="checkOffID('desc');desc = true;" MAXLENGTH="24"></TD>
        </TR>
        <TR>
            <TD CLASS="detailNotUsed">RSC Qty</TD>
            <TD CLASS="detailNotUsedData">&nbsp;</TD>
            <!--- costYesHC is displayed, not costNoHC (each_cost) --->
            <CFSET costYesHC = q_detail.each_cost * 1.1>            
            <TD ID="eachCost" CLASS="detailUsed" ONCLICK="checkOff(this);eachCost = true;">Each Cost</TD>
            <TD><INPUT TYPE="Text" NAME="text_eachCost" VALUE="#Trim(cleanFormat(costYesHC))#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('eachCost');eachCost = true;"></TD>
        </TR>
        <TR>
            <TD ID="om" CLASS="detailUsed" ONCLICK="checkOff(this);om = true;">Order Mult</TD>
            <TD><INPUT TYPE="Text" NAME="text_domQty" VALUE="#Trim(q_detail.dom_qty)#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('om');om = true;"></TD>
            <TD CLASS="detailNotUsed">Reg Each</TD>
            <TD>&nbsp;</TD>
        </TR>
        <TR>
            <TD CLASS="detailNotUsed">Retail Units</TD>
            <TD>&nbsp;</TD>
            <TD CLASS="detailNotUsed">Ace Retail</TD>
            <TD>&nbsp;</TD>
        </TR>
        <TR>
            <TD ID="uom" CLASS="detailUsed" ONCLICK="checkOff(this);uom = true;">UOM</TD>
            <TD><INPUT TYPE="Text" NAME="text_uomText" VALUE="#Trim(q_detail.uom_text)#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('uom');uom = true;">&nbsp;</TD>
            <TD CLASS="detailNotUsed">Level 1</TD>
            <TD>&nbsp;</TD>
        </TR>
        <TR>
            <TD CLASS="detailNotUsed">Status</TD>
            <TD CLASS="detailNotUsedData">#IIf(FORM.radio_status EQ "blank", DE("&nbsp;"), DE("#FORM.radio_status#"))#</TD><!--- 
        <CFIF Right(q_detail.ace_retail,1) EQ "9"> --->
            <TD ID="level2" CLASS="detailUsed" ONCLICK="checkOff(this);level2 = true;">Level 2</TD>
            <TD><INPUT TYPE="Text" NAME="text_aceRetail" VALUE="#Trim(cleanFormat(q_detail.ace_retail))#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('level2');level2 = true;" STYLE="color:green" >&nbsp;</TD>
       <!---  <CFELSE>
            <TD ID="level2" CLASS="detailUsed" ONCLICK="checkOff(this);level2 = true;">Level 2</TD>
            <TD><INPUT TYPE="Text" NAME="text_aceRetail" VALUE="#Trim(cleanFormat(q_detail.ace_retail))#" CLASS="detailUsedData" ONCLICK="this.select();alert('this is a custom-made price--do not lower it')" ONFOCUS="checkOffID('level2');level2 = true;" STYLE="color:blue" READONLY>&nbsp;</TD>
        </CFIF> --->
        </TR>
        <TR>
             <TD ID="mfg" CLASS="detailUsed" ONCLICK="checkOff(this);mfg = true;">MFG ##</TD>
             <TD><INPUT TYPE="Text" NAME="text_mfgNum" VALUE="#Trim(q_detail.mfr_num)#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('mfg');mfg = true;" STYLE="width:85"></TD>
             <TD CLASS="detailNotUsed">Your Retail&nbsp;&nbsp;&nbsp;</TD>
            <TD>&nbsp;</TD>
        </TR>    
        <TR>    
            <TD CLASS="detailNotUsed">RSC Fill</TD>
            <TD>&nbsp;</TD>     
            <TD ALIGN="center" CLASS="detailNotUsed" COLSPAN="2">MSDS</TD>
        </TR>
        <TR>
            <TD CLASS="detailNotUsed" STYLE="font-weight:normal">AVAILABLE CORP. INV.&nbsp;&nbsp;&nbsp;</TD>
            <TD CLASS="detailNotUsedData">#FORM.text_availableCorpInv#</TD>
            <TD CLASS="detailNotUsed">Ship UPS</TD>
            <TD CLASS="detailNotUsedData">#Ucase(FORM.radio_UPS)#</TD>
        </TR>
    </TABLE>
    <BR><BR>

	<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
		<TR>
			<TD ID="id_vendorName" CLASS="detailNotUsed" ONCLICK="vendorName = true;checkOff(this);"><A HREF="javascript:void(vendorName=true);" STYLE="text-decoration:none" CLASS="detailNotUsed" ID="id_vendorName3" ONCLICK="checkOff(this);">Vndr Name</A></TD>
			<TD COLSPAN="2"><INPUT ID="id_vendorName2" TYPE="Text" NAME="text_vendorName" VALUE="#q_vendor.vendorName#" CLASS="detailNotUsedData"  
                STYLE="width:200;border:0px;" READONLY="" 
                onClick="alert('You can only change the vendor name by changing the vendor number at Vndr##. If you already changed Vndr## and the vendor name is still incorrect, tell Tony.')" 
                ONFOCUS="vendorName = true;checkOffID('id_vendorName');" TABINDEX="100">&nbsp;</TD>
			<TD CLASS="detailNotUsed">VENDOR ITEMS</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">HC</TD>
			<TD CLASS="detailNotUsed" WIDTH="100">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Chk Page</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">OM w/o HC</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Margin</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">Temp Cost</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Valid Until</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">STOP Item</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Freight Free</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">On Order</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Available</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD><SPAN CLASS="detailNotUsed">Byr/</SPAN><SPAN ID="id_vendorNumber" CLASS="detailUsed" ONCLICK="checkOff(this);vendorNumber = true;">Vndr##</SPAN></TD>
			<TD><SPAN CLASS="detailNotUsed">XY</SPAN>&nbsp;<INPUT TYPE="Text" NAME="text_vendorNumber" VALUE="#q_vendor.vendorNumber#" CLASS="detailUsedData"  
                STYLE="width:50" READONLY="" 
                onClick=popWindow_writesToOpener('admin_hotsheetsProcessingNW2c.cfm?sku=#FORM.hidden_aceNumber#','win_vendor','350','200','203','590') 
                ONFOCUS="checkOffID('id_vendorNumber');vendorNumber = true;checkOnID('id_vendorName');checkOnID('id_vendorName2');vendorName = false;">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Case Pack</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD ID="omWgt" CLASS="detailUsed" ONCLICK="checkOff(this);omWgt = true;">OM Weight</TD>
			<TD><INPUT TYPE="Text" NAME="text_wgt" VALUE="#q_detail.wgt#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('omWgt');omWgt = true;"></TD>
			<TD ID="cube" CLASS="detailUsed" ONCLICK="checkOff(this);cube = true;">Cube By OM</TD>
			<TD><INPUT TYPE="Text" NAME="text_cubicMea" VALUE="#q_detail.cubic_mea#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('cube');cube = true;"></TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">Sub SKU</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Rpl SKU</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD ID="merchClass" CLASS="detailUsed" ONCLICK="checkOff(this);merchClass = true;">Class</TD>
			<TD><INPUT TYPE="Text" NAME="text_merchClsCode" VALUE="#q_detail.merch_cls_code#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('merchClass');merchClass = true;" MAXLENGTH="3"></TD>
			<TD ID="prodGroup" CLASS="detailUsed" ONCLICK="checkOff(this);prodGroup = true;">Prod Group</TD>
			<TD><INPUT TYPE="Text" NAME="text_prodGrpCod" VALUE="#q_detail.prod_grp_cod#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('prodGroup');prodGroup = true;" MAXLENGTH="2"></TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">Prod Def</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Def Policy</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">Price Strat</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">Velocity</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD CLASS="detailNotUsed">Dealer Notes</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD ID="upc" CLASS="detailUsed" ONCLICK="checkOff(this);upc = true;">UPC</TD>
			<TD colspan="2"><INPUT TYPE="Text" NAME="text_upc" VALUE="#q_detail.upc#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('upc');upc = true;" ONCHANGE="checkOffID('upc');upc = true;" STYLE="width:85" MAXLENGTH="12">
            <A HREF="javascript:onClick=popWindow_writesToOpener('admin_hotsheetsProcessingNW2b.cfm','win_upc','700','100','100','710')" STYLE="font-size:10px;font-family:tahoma">more than one?</A></TD>
			<TD CLASS="detailNotUsed">&nbsp;</TD>
		</TR>
		<TR>
			<TD ID="country" CLASS="detailUsed" ONCLICK="checkOff(this);country = true;">Cntry Origin</TD>
			<TD><INPUT TYPE="Text" NAME="text_country" VALUE="#Trim(q_detail.abb_cntry_name)#" CLASS="detailUsedData" ONCLICK="this.select()" ONFOCUS="checkOffID('country');country = true;" STYLE="width:100"></TD>
			<TD CLASS="detailNotUsed">Tariff</TD>
			<TD CLASS="detailNotUsedbbb">&nbsp;</TD>
		</TR>
	</TABLE>
    <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#FORM.hidden_aceNumber#">
    <INPUT TYPE="Submit" VALUE="save">
</CFOUTPUT>
</FORM>