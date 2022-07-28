<!--- ==========================================================================

Template:           admin_amzPriceUpdates_bottom.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/27/2005 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF NOT IsDefined("SESSION.employee")>
    <CFSET SESSION.isLoggedIn = false>
    <CFSET SESSION.employee = "none">
    <CFLOCATION URL="admin_amzPriceUpdates_framset.cfm" ADDTOKEN="No">
</CFIF>

<CFPARAM NAME="URL.aceNumber" DEFAULT="10024"><!---
<CFPARAM NAME="FORM.text_amzShippingCredit" DEFAULT="0">
<CFPARAM NAME="FORM.text_priceEntered" DEFAULT="0">--->
<CFPARAM NAME="FORM.actualBHSshipping" DEFAULT="0">
<CFPARAM NAME="FORM.checkbox_notFound" DEFAULT="0" TYPE="boolean">
<CFPARAM NAME="FORM.checkbox_listingMayNotBeEdited" DEFAULT="0" TYPE="boolean">
<CFPARAM NAME="showDiscontinuedForm" DEFAULT="0" TYPE="boolean">

<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFINCLUDE TEMPLATE="udf_fixPriceAmazon.inc">

<CFIF IsDefined("FORM.textArea_notes")>
    <CFQUERY Name="q_updateAMZpriceInfo" Datasource="#application.bhs_inventory1#">
        INSERT tb_amzUpdated(
            in_aceNumber,
            b_notFound,
            b_listingMayNotBeEdited,
            
            sm_newPrice,
            dt_updated,
            vc_employee,
            
            vc_notes,
            sm_amzShippingCredit
            
            )
        VALUES(
            #URL.aceNumber#,
            #FORM.checkbox_notFound#,
            #FORM.checkbox_listingMayNotBeEdited#,
            
            #FORM.text_priceEntered#,
            #CreateODBCDateTime(Now())#,
            '#SESSION.employee#',
            
            '#FORM.textArea_notes#',
            #FORM.text_amzShippingCredit#
            )
    </CFQUERY>
</CFIF>


<HEAD>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="formValidation.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="trimWhitespace.js"></SCRIPT>
<STYLE>
    .TD_topTable{padding:2}
    .TD_formTable{padding:5}
    .gray{color:gray}
    .formElements{font-size:11px;font-family:tahoma;width:50}
</STYLE>
<SCRIPT>
    function highLight(textBoxName){    
       // formObject[textBoxName].select();
        document.getElementById(textBoxName).select();
    }

    function validateAMZshippingCredit(formObject){
        thisString = formObject.text_amzShippingCredit.value;
        if(isFloat(thisString)){    // && (isNotBlank(thisString)) wasn't working 
            return true;
        }else{
            alert("You entered \"" + (thisString) + " \" for AMZ shipping credit.  FIX IT!\n\n(Example: 2.56)");
            return false;
        }
    }
    function validatePriceEntered(formObject){
        thisString = formObject.text_priceEntered.value;
        if(isFloat(thisString)){
            return true;
        //}else if(!(form_priceEntered.text_yourCut.value > 0)){
        //    alert("How do you know what price to enter if you don't know the Minumum BHS Price?\n\nFIND Minumum BHS Price FIRST!");
        //  return false;
        //}else if(!(thisString > 0)){
        //alert("How do you know what price to enter if you don't know the Minumum BHS Price?\n\nFIND Minumum BHS Price FIRST!");
        //return false;
        }else{
            alert("You entered \" " + (thisString) + " \" for price entered.\n\nPAY ATTENTION!");
            return false;
        }
    }
    function amzShippingCreditWasChanged(){
        form_minBHSprice.text_minBHSprice.value = '?';
        form_priceEntered.text_yourCut.value = '?';
        form_minBHSprice.submit_getMinimumBHSprice.disabled = false;
    }
    function priceEnteredWasChanged(){
        if(form_minBHSprice.text_minBHSprice.value > 0 || form_minBHSprice.text_minBHSprice.value < 0 ){
            form_priceEntered.text_yourCut.value = '?';
            form_priceEntered.submit_yourCut.disabled = false;    
        }else{    
            alert("How do you know what price to enter if you don't know the Minumum BHS Price?\n\nFIND Minumum BHS Price FIRST!")
        }
    }
    function chageNumber(){
        newAceNumber = Trim(form_changeNumber.text_changedNumber.value);
        if( ! (isWholeNumber(newAceNumber)) ){
            alert("You tried to change the number to  \"" + (newAceNumber) + "\" \n\nPAY ATTENTION!");
        }else{
            top.frame_right.location.href = "http://www.amazon.com/gp/seller-account/inventory/list-inventory.html/?isSearch=1&skuSearchTerm=" + newAceNumber;
            location.href = "?aceNumber=" + newAceNumber;
        }
    }
    function relistNumber(){
        thisRelistNumber = Trim(form_changeNumber.text_changedNumber.value);
        if( ! (isWholeNumber(thisRelistNumber)) ){
            alert("You tried to relist this number: \"" + (thisRelistNumber) + "\" \n\nPAY ATTENTION!");
        }else{
            top.frame_right.location.href = "http://www.amazon.com/gp/seller-account/inventory/list-inventory.html/?isSearch=1&showClosedListings=1&skuSearchTerm=" + thisRelistNumber;
            location.href = "?aceNumber=" + thisRelistNumber;
        }
    }

</SCRIPT>
</HEAD>


<CFQUERY NAME="q_costWeight" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num = '#URL.aceNumber#'
</CFQUERY>
<CFIF q_costWeight.RecordCount IS 0>
    <SPAN STYLE="color:red;font-family:verdana">Item # <CFOUTPUT>#URL.aceNumber#</CFOUTPUT> is either 
    new and needs to be added to the BHS database or has been discontinued and was 
    removed from the BHS database. </SPAN>
    <BR><BR>
    
    <TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1">
        <TR>
            <TD COLSPAN="4"><B>Changes History</B></TD>	
        </TR>
        <TR>
        	<TD>date</TD>
        	<TD>amz shipping credit</TD>
        	<TD>price entered</TD>
        	<TD>employee</TD>
        </TR>
        <CFQUERY NAME="q_updatedInfo" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_amzUpdated
            WHERE in_aceNumber = '#URL.aceNumber#'
            ORDER BY dt_updated DESC
        </CFQUERY>
        <CFOUTPUT QUERY="q_updatedInfo">
            <TR>
            	<TD ALIGN="center">#DateFormat(dt_updated,"mm/dd/yy")#</TD>
            	<TD ALIGN="center">#cleanFormat(sm_amzshippingcredit)#</TD>
            	<TD ALIGN="center">#cleanFormat(sm_newprice)#</TD>
            	<TD ALIGN="center">#vc_employee#</TD>
            </TR>
        </CFOUTPUT>
    </TABLE>
    <CFABORT>
</CFIF>

<!---S   T   A   R   T       H   E   R  E  ---  - - - - -- - - - --- -   - - - - - - - - - - - -- - - - - - - - - - - - - - -- ----->
<CFQUERY NAME="q_updatedInfo" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_amzUpdated
    WHERE in_aceNumber = '#URL.aceNumber#'
    ORDER BY dt_updated DESC
</CFQUERY>

<CFIF q_updatedInfo.sm_newPrice IS "">
    <CFSET thisNewPrice = 0>
<CFELSE>
    <CFSET thisNewPrice = q_updatedInfo.sm_newPrice>
</CFIF>

<CFIF IsDefined("FORM.text_amzShippingCredit")>
    <CFSET thisAMZshippingCredit = FORM.text_amzShippingCredit>
<CFELSEIF q_updatedInfo.sm_amzShippingCredit GT 0>
    <CFSET thisAMZshippingCredit = q_updatedInfo.sm_amzShippingCredit>
<CFELSE>
    <CFSET thisAMZshippingCredit = 0>
</CFIF>

<CFSCRIPT>
    OMcost              = q_costWeight.each_cost * (1 + .10) * q_costWeight.dom_qty;
    lineCharge          = 2.00;
    weight              = q_costWeight.wgt;
    if(weight LT 10){
        bhsShipping = 6.00;
    }else if(weight LT 20){
        bhsShipping = weight * .6;
    }else{
        FORM.bhsShipping = weight * .5;
    }
    if (actualBHSshipping GT 0){
        bhsShipping = #FORM.actualBHSshipping#;
    }
    BHScost             = OMcost + lineCharge + bhsShipping;
    //amzShippingCredit   = #FORM.text_amzShippingCredit#;
    
    
    if(OMcost LT 15){
        minimumProfit = 3.00;
    }else{
        minimumProfit = 5.00;
    }
    
    maximumProfit       = OMcost * 1;
    amzCommision        = 0.15;
    BHSretail           = (BHScost - thisAMZshippingCredit + minimumProfit) / (1 - amzCommision);
    maxRetail           = (BHScost - thisAMZshippingCredit + maximumProfit) / (1 - amzCommision);
    
    //yourCut             = (#FORM.text_priceEntered# - BHScost) / 2;    
    yourCut             = ((thisNewPrice * (1 - amzCommision) )- BHScost + thisAMZshippingCredit);
    //yourCut             = amzShippingCredit;//#FORM.text_priceEntered# - (#FORM.text_priceEntered# * .15) + amzShippingCredit;
</CFSCRIPT>


<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="TD_topTable">
    <FORM METHOD="post" NAME="form_changeNumber">
	<TR>
        <TD>
            <INPUT NAME="text_changedNumber" STYLE="font-size:16px;font-weight:bold;width:80" VALUE="#URL.aceNumber#" ONCLICK="this.select()"><SPAN STYLE="color:gray">  (Merchant SKU) </SPAN><BR>
            <A HREF="javascript:chageNumber()">change number</A></TD>
        <TD VALIGN="top">
            <A HREF="javascript:relistNumber()">relist a closed listing</A></TD>
    </TR>
    </FORM>
</TABLE>


</CFOUTPUT>

<HR>
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="TD_formTable" BGCOLOR="aliceblue">
<FORM METHOD="post" NAME="form_minBHSprice" ONSUBMIT="return validateAMZshippingCredit(this)">
    <TR>
        <TD>
            ace number</TD>
        <TD>
            #URL.aceNumber#</TD>
    </TR>
    <TR>
        <TD>
            estimated BHS shipping</TD>
        <TD>
            <!---displayed as estimated but actual can be inputted --->
            <INPUT TYPE="Text" NAME="actualBHSshipping" VALUE="#cleanFormat(bhsShipping)#" CLASS="formElements" STYLE="color:gray" 
                ONCLICK="this.select();amzShippingCreditWasChanged()""></TD>
    </TR>
    <TR>
        <TD>
            AMZ shipping credit</TD>
        <TD>
            <INPUT TYPE="Text" NAME="text_amzShippingCredit" VALUE="#cleanFormat(thisAMZshippingCredit)#" CLASS="formElements" 
                ONCLICK="this.select();amzShippingCreditWasChanged()"><SPAN STYLE="color:gray">  (Standard Shipping: Required) </SPAN></TD>
    </TR>
	<TR>
        <TD>
            <!---BHSretail--->
            <B>minimum BHS price</B><BR>
            <CFIF OMcost LT 15>
                <B STYLE="color:red">If you can't beat the competition, <BR>
                price this at $9.99, <U>IF,&nbsp;AND ONLY IF</U>,<BR>another company is selling it LOWER than $9.99.</B>
            </CFIF></TD>
        <TD VALIGN="top">
            <INPUT NAME="text_minBHSprice" VALUE="<CFIF thisAMZshippingCredit EQ 0>?<CFELSE>#cleanFormat(BHSretail)#</CFIF>" STYLE="border:none;background-color:aliceblue;font-family:tahoma;font-size:11px;font-weight:bold;width:50" READONLY="">
            
            <CFINCLUDE TEMPLATE="udf_titleCase.inc">
            <CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
            <CFSET rv_OMtext = buildOMtext(q_costWeight.dom_qty, q_costWeight.uom_text)>
            #rv_OMtext.OMtext#</TD>
    </TR>
	<TR>
        <TD STYLE="color:gray">
            ace_retail</TD>
        <TD STYLE="color:gray">
            #DollarFormat(q_costWeight.ace_retail)#</TD>
    </TR>
	<TR>
        <TD>
            bhs preferred price</TD>
        <TD>
            <CFSET preferredPrice = fixPrice(q_costWeight.dom_qty, q_costWeight.each_cost, q_costWeight.ace_retail) * 1.15 + 2>
            #DollarFormat(preferredPrice)#</TD>
    </TR>
    <TR>
        <TD COLSPAN="2">
            <INPUT TYPE="Submit" NAME="submit_getMinimumBHSprice" VALUE="get minimum BHS price" DISABLED></TD>
    </TR>
</FORM>
</TABLE>
</CFOUTPUT>
<BR>
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="TD_formTable" STYLE="border:2px solid green">
</TABLE>
</CFOUTPUT>

<HR>
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="TD_formTable" STYLE=";background-color:eeeeee">
<FORM METHOD="post" NAME="form_priceEntered" ONSUBMIT="return validatePriceEntered(this)">
    <TR>
        <TD>
            <B>price entered</B></TD>
        <TD>
            <INPUT TYPE="Text" NAME="text_priceEntered" VALUE="#cleanFormat(thisNewPrice)#" CLASS="formElements"  ONCLICK="this.select();priceEnteredWasChanged()"></TD>
    </TR>
    <TR>
        <TD>
            <B>the new cut</B></TD>
        <TD>
            <INPUT NAME="text_yourCut" VALUE="<CFIF yourCut GT 0>#cleanFormat(yourCut)#<CFELSE>?</CFIF>" STYLE="border:none;background-color:eeeeee;font-family:tahoma;font-size:11px;font-weight:bold;width:50" READONLY=""></TD>
    </TR>
    <TR STYLE="background-color:bbbbbb">
        <TD>
            ERROR: Action Required<BR>
            <SPAN STYLE="color:navy">(The search parameters you provided did not yield any valid results.)</SPAN></TD>
        <TD>
            <INPUT TYPE="checkbox" NAME="checkbox_notFound" VALUE="1"<CFIF q_updatedInfo.b_notFound EQ 1> CHECKED</CFIF>></TD>
    </TR>
    <TR STYLE="background-color:cccccc">
        <TD>
            Listing may not be edited<BR>
            <SPAN STYLE="color:navy">(Just enter 4.50 for amz ship. and update the price. Don't close it.)</SPAN></TD>
        <TD>
            <INPUT TYPE="checkbox" NAME="checkbox_listingMayNotBeEdited" VALUE="1"<CFIF q_updatedInfo.b_listingMayNotBeEdited EQ 1> CHECKED</CFIF>></TD>
    </TR>
    <TR>
        <TD>
            notes</TD>
        <TD>
            <TEXTAREA NAME="textArea_notes" CLASS="notes" WRAP="soft" STYLE="font-size:11px;font-family:tahoma">#q_updatedInfo.vc_notes#</TEXTAREA></TD>
    </TR>
    <TR>
        <TD COLSPAN="2" ALIGN="center">
            <INPUT TYPE="Hidden" NAME="text_amzShippingCredit" VALUE="#thisAMZshippingCredit#">
            <INPUT TYPE="Hidden" NAME="actualBHSshipping" VALUE="#FORM.actualBHSshipping#">
            <INPUT TYPE="Submit" NAME="submit_yourCut" VALUE="calculate your cut and save" DISABLED></TD>
        <TD>
            </TD>
    </TR>
</FORM>
</TABLE>
</CFOUTPUT>
<HR>



<CFOUTPUT>
<A HREF="http://buyhardwaresupplies.com/?t=5&itemNumber=#URL.aceNumber#" TARGET="_blank">view this live</A>
<CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_costWeight.stk_num,q_costWeight.itm_graph_num,"300","200")>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="TD_topTable">
    <TR>
        <TD>
            <CFIF rv_newWidthOrHeight.newHeight IS "none">
                <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR><BR><BR><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
            <CFELSE>
                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#" ALT="" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
            </CFIF></TD>
        <TD VALIGN="top" STYLE="padding-left:20">
            <B>#q_costWeight.description#</B><BR><BR>
            <CFSET EACH_COST_HC = q_costWeight.EACH_COST + q_costWeight.EACH_COST * .10>
            <B>Each Cost:</B> #cleanFormat(EACH_COST_HC)#<BR>
            <B>MFG:</B> #q_costWeight.mfr_num#<BR>
            <B>UPC:</B> #q_costWeight.upc# <BR>
        </TD>	
        <TD VALIGN="top" STYLE="padding-left:20">
            <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessingNW.cfm?text_changedNumber=#q_costWeight.stk_num#" TARGET="_blank">update this info</A>
        </TD>	
    </TR>
</TABLE>



</CFOUTPUT>

<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" CLASS="TD_topTable">

	<TR><TD>OMcost</TD><TD>#cleanFormat(OMcost)#</TD></TR>
	<TR><TD>lineCharge</TD><TD>#cleanFormat(lineCharge)#</TD></TR>
	<TR><TD>weight</TD><TD>#cleanFormat(weight)#</TD></TR>
	<TR><TD>bhsShipping</TD><TD>#cleanFormat(bhsShipping)#</TD></TR>
	<TR><TD>BHScost</TD><TD>#cleanFormat(BHScost)#</TD></TR>
	<TR><TD>minimumProfit</TD><TD>#cleanFormat(minimumProfit)#</TD></TR>
</TABLE>


</CFOUTPUT>

<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1">
    <TR>
        <TD COLSPAN="4"><B>Changes History</B></TD>	
    </TR>
    <TR>
    	<TD>date</TD>
    	<TD>amz shipping credit</TD>
    	<TD>price entered</TD>
    	<TD>employee</TD>
    </TR>
<CFOUTPUT QUERY="q_updatedInfo">
    <TR>
    	<TD ALIGN="center">#DateFormat(dt_updated,"mm/dd/yy")#</TD>
    	<TD ALIGN="center">#cleanFormat(sm_amzshippingcredit)#</TD>
    	<TD ALIGN="center">#cleanFormat(sm_newprice)#</TD>
    	<TD ALIGN="center">#vc_employee#</TD>
    </TR>
</CFOUTPUT>
</TABLE>
<BR><BR>
            <INPUT TYPE="Text" ID="comments" VALUE="Sorry, we cannot ship to P.O. Boxes, APOs, FPOs, Alaska nor Hawaii.  Thank you and have a great day!" CLASS="formElements" onClick="highLight('comments')" STYLE="width:100"><SPAN STYLE="color:gray">  (Your comments:)</SPAN>
        