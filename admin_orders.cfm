<!--- ==========================================================================

Template:           admin_orders.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwaresupplies.com
Date:               3/26/2004

Description:        main order processing page

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFIF IsDefined("FORM.newOrderNumber")>
    <CFIF Find("@",FORM.newOrderNumber) GT 0>
	    <SCRIPT>
            top.frame_local.location.href = 'http://buyhardwaresupplies.com/admin_searchOrdersBHSbyEmail.cfm?bhsBuyerEmail=<cfoutput>#FORM.newOrderNumber#</cfoutput>&dontLoad&dontLoad2';
            top.frame_admin.location.href = 'http://buyhardwaresupplies.com/admin_orders_home.cfm';
	    </SCRIPT>
	<CFELSE>
        <SCRIPT>alert('<cfoutput>#Find("@",FORM.newOrderNumber)#</cfoutput>')</SCRIPT>
        <CFIF Len(Trim(FORM.newOrderNumber)) EQ 4>
            <CFSET this_newOrderNumber = "5003" & Trim(FORM.newOrderNumber)>
	    <CFELSE>
            <CFSET this_newOrderNumber = Trim(FORM.newOrderNumber)>
		</CFIF>
	    <CFSET newURL = "http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=" & this_newOrderNumber>
	    <CFLOCATION URL="#newURL#" ADDTOKEN="No">
	</CFIF>
</CFIF>

<CFINCLUDE TEMPLATE="admin_orders.inc">

<!--- <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm"> --->
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">

<CFINCLUDE TEMPLATE="udf_makeTitleCase.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_phoneFormat.inc">
<CFPARAM NAME="URL.thisInvoiceNumber" DEFAULT="50001149">
<CFPARAM NAME="bhs" DEFAULT="true">
<CFPARAM NAME="URL.showInvestigate" DEFAULT="false" TYPE="boolean">
<CFPARAM NAME="URL.showInvoiceTony" DEFAULT="false" TYPE="boolean">
<CFPARAM NAME="CUST_TOTALPAID" DEFAULT="0">
<CFPARAM NAME="CUST_TOTALPAIDWITHOUTSHIPPING" DEFAULT="0">
<CFPARAM NAME="blockSaveButton" DEFAULT="no">
<CFPARAM NAME="skuIsAreturn" DEFAULT="false">
<!---
<CFSET list_returnedItems = "7048853,96981,3102167,6126437,8113813,7137193">
7048853 seeds
96981 santaSuit
3102167 Bead Chain Bell End
6126437 elecTeaLight
8113813 baseBallGlove
7137193 windmill

<cfset list_returnedItems = ValueList(getProductId.productId)>
 ---><!---
<CFQUERY NAME = "q_returnedItems" datasource = "#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#">
    SELECT vc_sku
    FROM tb_returnedItems
</CFQUERY>
<CFSET list_returnedItems = ValueList(q_returnedItems.vc_sku)> --->

<CFIF application.tonysOrderNumber IS thisInvoiceNumber>
    <CFSET invoiceOwner = "Tony">
<CFELSEIF application.laurensOrderNumber IS thisInvoiceNumber>
    <CFSET invoiceOwner = "Lala">
<CFELSEIF application.jessikasOrderNumber IS thisInvoiceNumber>
    <CFSET invoiceOwner = "Jessika">
<CFELSEIF application.donnasOrderNumber IS thisInvoiceNumber>
    <CFSET invoiceOwner = "Donna">
<CFELSEIF application.rosasOrderNumber IS thisInvoiceNumber>
    <CFSET invoiceOwner = "Rosa">
<CFELSE>
    <CFSET invoiceOwner = "None">
</CFIF>
<CFIF invoiceOwner IS "None">
    <CFSWITCH EXPRESSION="#thisUser#">
        <CFCASE VALUE="Tony">
            <CFSET application.tonysOrderNumber = thisInvoiceNumber>
        </CFCASE>
        <CFCASE VALUE="Emily">
            <CFSET application.emilysOrderNumber = thisInvoiceNumber>
        </CFCASE>
        <CFCASE VALUE="Jessika">
            <CFSET application.jessikasOrderNumber = thisInvoiceNumber>
        </CFCASE>
        <CFCASE VALUE="Lala">
            <CFSET application.laurensOrderNumber = thisInvoiceNumber>
        </CFCASE>
        <CFCASE VALUE="Donna">
            <CFSET application.donnasOrderNumber = thisInvoiceNumber>
        </CFCASE>
        <CFCASE VALUE="Rosa">
            <CFSET application.rosasOrderNumber = thisInvoiceNumber>
        </CFCASE>
    </CFSWITCH>
<CFELSEIF invoiceOwner NEQ thisUser>
    <CFSET blockSaveButton = "yes">
    <DIV ID="id_blockDiv" STYLE="position:absolute;top:0;left:0;width:450;height:600;border:1px solid red;filter:alpha(opacity=30);z-index:100;background-color:gray;padding-top:200">
    </DIV>
    <DIV ID="id_blockDiv2"  STYLE="font-size:11px;font-family:verdana;color:red;text-align:center;z-index:101;position:absolute;top:200;left:150;width:150;height:50;background-color:white;padding:5" onclick="this.style.visibility='hidden';document.getElementById('id_blockDiv').style.visibility='hidden';" >
        <CFOUTPUT>#invoiceOwner#</CFOUTPUT> is editing<BR><BR>
        <A HREF="#">override</A>
    </DIV>
</CFIF>

<!--- **************************************************************************
S T A R T    query which orders database according to format of invoice number
*************************************************************************** --->

<!---B H S 11111111111111111111111111111111111111111111111111111111111111111--->
<CFIF Len(thisInvoiceNumber) EQ 8>
    <CFSET bhs = true>
    <CFSET ebay = false>
    <CFSET amzSC = false>
    <CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhs_cart1#">
    	SELECT *
    	FROM tb_customers, tb_invoices, tb_payments, tb_orders

    	WHERE tb_invoices.pk_invoice_id         = '#thisInvoiceNumber#'
    	AND   tb_invoices.in_customer_id        = tb_customers.pk_customer_id
    	AND   tb_invoices.pk_invoice_id         = tb_orders.in_invoice_id
    	AND   tb_customers.pk_customer_id       = tb_payments.in_customer_id
        ORDER BY pk_line_id
    </CFQUERY>
    <CFQUERY NAME="q_invoiceInstance" DATASOURCE="#application.bhs_cart1#">
        SELECT *
        FROM tb_invoiceInstance
        WHERE in_invoice_id = #thisInvoiceNumber#
    </CFQUERY>
    <CFIF q_invoiceInstance.RecordCount IS 0>
        <CFSCRIPT>
                vc_firstName    = "invoiceInstanceBlank";
            	vc_lastName     = "invoiceInstanceBlank";
            	vc_phone        = "invoiceInstanceBlank";
            	vc_fax          = "invoiceInstanceBlank";
            	vc_email        = "invoiceInstanceBlank";
            	vc_b_nameFirst  = "invoiceInstanceBlank";
            	vc_b_nameLast   = "invoiceInstanceBlank";
            	vc_b_company    = "invoiceInstanceBlank";
            	vc_b_address1   = "invoiceInstanceBlank";
            	vc_b_address2   = "invoiceInstanceBlank";
            	vc_b_city       = "invoiceInstanceBlank";
            	vc_b_state      = "invoiceInstanceBlank";
            	vc_b_zipcode    = "invoiceInstanceBlank";
            	vc_s_namefirst  = "invoiceInstanceBlank";
            	vc_s_namelast   = "invoiceInstanceBlank";
            	vc_s_company    = "invoiceInstanceBlank";
            	vc_s_address1   = "invoiceInstanceBlank";
            	vc_s_address2   = "invoiceInstanceBlank";
            	vc_s_city       = "invoiceInstanceBlank";
            	vc_s_state      = "invoiceInstanceBlank";
            	vc_s_zipcode    = "invoiceInstanceBlank";
                dt_order        = "3/26/67";
                shipSpeed       = "";
        </CFSCRIPT>
    <CFELSE>
        <CFSCRIPT>
                vc_firstName    = #q_invoiceInstance.vc_firstName#;
            	vc_lastName     = #q_invoiceInstance.vc_lastName#;
            	vc_phone        = #phoneFormat(q_invoiceInstance.vc_phone)#;
            	vc_fax          = #q_invoiceInstance.vc_fax#;
            	vc_email        = #q_invoiceInstance.vc_email#;
            	vc_b_nameFirst  = #q_invoiceInstance.vc_b_nameFirst#;
            	vc_b_nameLast   = #q_invoiceInstance.vc_b_nameLast#;
            	vc_b_company    = #q_invoiceInstance.vc_b_company#;
            	vc_b_address1   = #q_invoiceInstance.vc_b_address1#;
            	vc_b_address2   = #q_invoiceInstance.vc_b_address2#;
            	vc_b_city       = #q_invoiceInstance.vc_b_city#;
            	vc_b_state      = #q_invoiceInstance.vc_b_state#;
            	vc_b_zipcode    = #q_invoiceInstance.vc_b_zipcode#;
            	vc_s_namefirst  = #q_invoiceInstance.vc_s_namefirst#;
            	vc_s_namelast   = #q_invoiceInstance.vc_s_namelast#;
            	vc_s_company    = #q_invoiceInstance.vc_s_company#;
            	vc_s_address1   = #q_invoiceInstance.vc_s_address1#;
            	vc_s_address2   = #q_invoiceInstance.vc_s_address2#;
            	vc_s_city       = #q_invoiceInstance.vc_s_city#;
            	vc_s_state      = #q_invoiceInstance.vc_s_state#;
            	vc_s_zipcode    = #q_invoiceInstance.vc_s_zipcode#;
                dt_order        =  #q_singleStuff.dt_order#;
                shipSpeed       = "";
        </CFSCRIPT>
    </CFIF>

<!--- AMZ MERCHANT 222222222222222222222222222222222222222222222222222222222--->
<CFELSEIF Left(thisInvoiceNumber,4) IS "058-">
    <CFSET bhs = false>
    <CFSET ebay = false>
    <CFSET amzSC = false>
    <CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhsOrderInfo1#">
    	SELECT *
    	FROM tb_amazonOrders
    	WHERE vc_orderNumberAMZ = '#thisInvoiceNumber#'
    </CFQUERY>
    <CFIF q_singleStuff.RecordCount IS 0>
        <CFLOCATION URL="admin_ordersErrors.cfm?thisInvoiceNumber=#thisInvoiceNumber#" ADDTOKEN="No">
    </CFIF>
    <CFSCRIPT>
            vc_sku          = #q_singleStuff.in_aceNumber#;
            in_quantity     = #q_singleStuff.in_qty#;
            vc_header1      = #Left(q_singleStuff.vc_description,30)#;
            vc_header2      = #q_singleStuff.vc_description#;
            if(Len(vc_header2) GT 0){
                vc_header2  = #RemoveChars(q_singleStuff.vc_description,1,30)#;
            }else{
                vc_header2  = "~";
            }

            sm_price        = #q_singleStuff.sm_price#;
            sm_shippingFee  = #q_singleStuff.sm_shippingFee#;

            vc_firstName    = #q_singleStuff.vc_buyerName#;
        	vc_lastName     = "";
        	vc_phone        = "xxx-xxx-xxxx";
        	vc_fax          = "xxx-xxx-xxxx";
        	vc_email        = #q_singleStuff.vc_emailBuyer#;
        	vc_b_nameFirst  = #q_singleStuff.vc_buyerName#;
        	vc_b_nameLast   = "";
        	vc_b_company    = "";
        	vc_b_address1   = "";
        	vc_b_address2   = "";
        	vc_b_city       = "";
        	vc_b_state      = "";
        	vc_b_zipcode    = "";
        	vc_s_namefirst  = #q_singleStuff.vc_recipientName#;
        	vc_s_namelast   = "";
        	vc_s_company    = "";
        	vc_s_address1   = #q_singleStuff.vc_shipAddress1#;
        	vc_s_address2   = #q_singleStuff.vc_shipAddress2#;
        	vc_s_city       = #q_singleStuff.vc_shipCity#;
        	vc_s_state      = #q_singleStuff.vc_shipState#;
        	vc_s_zipcode    = #q_singleStuff.in_shipZip#;

            dt_order        =  #q_singleStuff.dt_dateOrder#;
            shipSpeed       = Iif(q_singleStuff.b_shipMethod IS 1,  DE("<SPAN STYLE=font-weight:bold;color:red>expidited</SPAN>"),  DE("standard"));
    </CFSCRIPT>
    <!---need for amazon cancelled orders, like 058-9138077-4977119 --->
    <CFIF sm_price EQ "">
        <CFSET sm_price = 0>
        <CFSET sm_shippingFee = 0><!---
    <CFELSE>
        <CFSET sm_price = sm_price>--->
    </CFIF>

    <!---for loading competition--->
    <CFQUERY NAME="q_ASIN" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#">
        SELECT vc_productID
        FROM  tb_amzOpenListingsLite
        WHERE in_aceNumber =  #vc_sku#
    </CFQUERY>

<!--- EBAY 33333333333333333333333333333333333333333333333333333333333333333--->
<CFELSEIF Len(thisInvoiceNumber) EQ 12 OR Len(thisInvoiceNumber) EQ 13>
    <CFSET bhs = false>
    <CFSET ebay = true>
    <CFSET amzSC = false>
    <CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhsOrderInfo1#">
    	SELECT *
    	FROM tb_ebayOrders
    	WHERE vc_TransactionID = '#thisInvoiceNumber#'
    </CFQUERY>
    <CFIF q_singleStuff.RecordCount IS 0>
        <CFLOCATION URL="admin_ordersErrors.cfm?thisInvoiceNumber=#thisInvoiceNumber#" ADDTOKEN="No">
    </CFIF>
    <CFOUTPUT QUERY="q_singleStuff">
        <CFSCRIPT>
            vc_sku          = #q_singleStuff.vc_CustomLabel#;
            in_quantity     = #q_singleStuff.in_Quantity#;
            vc_header1      = #Left(q_singleStuff.vc_ItemTitle,30)#;
            vc_header2      = #q_singleStuff.vc_ItemTitle#;
            if(Len(vc_header2) GT 0){
                vc_header2  = #RemoveChars(q_singleStuff.vc_ItemTitle,1,30)#;
            }else{
                vc_header2  = "~";
            }

            sm_price        = #q_singleStuff.sm_SalePrice#;
            sm_shippingFee  = #q_singleStuff.sm_ShippingAndHandling#;

            vc_firstName    = #q_singleStuff.vc_BuyerFullname#;
        	vc_lastName     = "";
            if(Len(Trim(vc_BuyerPhoneNumber)) GT 0){
            	vc_phone        = "#q_singleStuff.vc_BuyerPhoneNumber#";
            }else{
                vc_phone  = "(617) 415-1888";
            }
        	vc_fax          = "xxx-xxx-xxxx";
        	vc_email        = #q_singleStuff.vc_BuyerEmail#;
        	vc_b_nameFirst  = #q_singleStuff.vc_BuyerFullname#;
        	vc_b_nameLast   = "";
        	vc_b_company    = "";
        	vc_b_address1   = "";
        	vc_b_address2   = "";
        	vc_b_city       = "";
        	vc_b_state      = "";
        	vc_b_zipcode    = "";
        	vc_s_namefirst  = #q_singleStuff.vc_BuyerFullname#;
        	vc_s_namelast   = "";
        	vc_s_company    = "";
        	vc_s_address1   = #q_singleStuff.vc_BuyerAddress1#;
        	vc_s_address2   = #q_singleStuff.vc_BuyerAddress2#;
        	vc_s_city       = #q_singleStuff.vc_BuyerCity#;
        	vc_s_state      = #q_singleStuff.vc_BuyerState#;
        	vc_s_zipcode    = #q_singleStuff.vc_BuyerZip#;

            dt_order        =  #q_singleStuff.dt_SaleDate#;
            //shipSpeed       = Iif(q_singleStuff.b_shipMethod IS 1,  DE("<SPAN STYLE=font-weight:bold;color:red>expidited</SPAN>"),  DE("standard"));
            shipSpeed       = "#q_singleStuff.vc_ShippingService#";
            SON       = "#q_singleStuff.vc_SalesRecordNumber#";
        </CFSCRIPT>
    </CFOUTPUT>

<!--- AMZ SC 444444444444444444444444444444444444444444444444444444444444444--->
<CFELSE>
    <CFSET bhs = false>
    <CFSET ebay = false>
    <CFSET amzSC = true>
    <!---A M Z--->
    <CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhsOrderInfo1#">
    	SELECT *
    	FROM tb_sellerCentralOrders
    	WHERE ch_AmazonOrderID = '#thisInvoiceNumber#'
    </CFQUERY>
    <CFIF q_singleStuff.RecordCount IS 0>
        <CFLOCATION URL="admin_ordersErrors.cfm?thisInvoiceNumber=#thisInvoiceNumber#" ADDTOKEN="No">
    </CFIF>
    <CFOUTPUT QUERY="q_singleStuff">
        <CFSCRIPT>
                vc_firstName    = #vc_BuyerName#;
            	vc_lastName     = "";
            	vc_phone        = "#phoneFormat(vc_PhoneNumber)#";
            	vc_email        = #vc_BuyerEmailAddress#;
            	vc_b_nameFirst  = #vc_BuyerName#;
            	vc_b_nameLast   = "";
            	vc_b_company    = "";
            	vc_b_address1   = "";
            	vc_b_address2   = "";
            	vc_b_city       = "";
            	vc_b_state      = "";
            	vc_b_zipcode    = "";
            	vc_s_namefirst  = #vc_Name#;
            	vc_s_namelast   = "";
            	vc_s_company    = "";
            	vc_s_address1   = #vc_AddressFieldOne#;
            	vc_s_address2   = #vc_AddressFieldTwo#;
            	vc_s_address3   = #vc_AddressFieldThree#;
            	vc_s_city       = #vc_City#;
            	vc_s_state      = #vc_StateOrRegion#;
            	vc_s_zipcode    = #vc_PostalCode#;

                scDate_ISO = "#ch_ORderdate#";
                timeZoneAugend = Mid(scDate_ISO,  22, 1) - 3;
                scDate_USA = ReplaceList(scDate_ISO, "T,-07:00,-08:00,+00:00",  " ");
                scDate_EST = DateAdd("H",  -timeZoneAugend, scDate_USA);
                dt_order        = #scDate_EST#;
                shipSpeed       = Iif(vc_FulfillmentServiceLevel IS "Expedited",  DE("<SPAN STYLE=font-weight:bold;color:red>expidited</SPAN>"),  DE("standard"));
        </CFSCRIPT>
    </CFOUTPUT>
</CFIF>
<!--- **************************************************************************
E N D   query which orders database according to format of invoice number
*************************************************************************** --->



<!---BHS, AMZ, EBAY--->
<CFQUERY NAME="q_orderDetails" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_orderDetails
    WHERE vc_orderNumber = '#thisInvoiceNumber#'
</CFQUERY>
<!---need for math--->
<CFIF q_orderDetails.sm_shipping EQ "">
    <CFSET sm_shipping = 0>
<CFELSE>
    <CFSET sm_shipping = q_orderDetails.sm_shipping>
</CFIF>


<HEAD>
<TITLE>Orders Admin</TITLE>
<STYLE>
    TABLE{background-color:gray;}
    TABLE.none, TD.none{border-collapse:collapse;border:1px solid white;vertical-align:top}
    TD{font-family:tahoma, verdana;font-size:11px;padding:3px;background-color:white}
    .buttons{width:20;font-family:tahoma;font-size:11px;}
    .orderNumber{width:<CFIF bhs>65<CFELSE>135</CFIF>;font-family:tahoma;font-size:11px;border:1px solid darkgreen;font-weight:bold;text-align:center}
    .topNavBox{width:65;font-family:tahoma;font-size:11px;border:1px solid black;font-weight:bold;text-align:center}
    .skus{width:50;font-family:tahoma;font-size:11px;border:0px solid white;border:1px solid darkgreen;text-align:center}
    .cost{width:50;font-family:tahoma;font-size:11px;border:1px solid blue;color:blue;text-align:right}
.address{width:180;font-family:tahoma;font-size:10px;border:1px solid darkgreen}
.addressCells{padding:0px}
.addressHeaders{;white-space:nowrap;text-align:right;font-size:10px}
.notes{width:375;height:80;font-family:verdana;font-size:10px}
A.linksInDiv,A.linksInDiv:visited{color:black;text-decoration:none}
A.linksInDiv:hover{color:red;text-decoration:underline}
.bottomRow{border-bottom:1px solid black}
.solHeaders{color:navy}
.TDstatement{font-size:10px;font-family:tahoma;white-space: nowrap }
</STYLE>
<SCRIPT>
function copyToClipBoard(thisObject){
    thisObject.innerText = thisObject.value;
    thisValue = thisObject.createTextRange();
    thisValue.execCommand("Copy");
    thisObject.style.backgroundColor = 'FFFFCC';
}
function selectThis(thisObject){
    thisObject.select();

}
function updateCost(thisSKU,thisCostID,thisOM){
    thisNewCost      = document.getElementById(thisCostID).value;
    thisNewCost_each = thisNewCost / thisOM;
    top.frame_local.location.href = "http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=" + thisSKU + "&newCost=" + thisNewCost_each;
    //asdf = "http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=" + thisSKU + "&newCost=" + thisNewCost;

    //alert(asdf)

}
function rememberToSave(){
    document.getElementById('textArea_notes').style.backgroundColor='pink';
}


function checkGrandTotal(){
    document.getElementById('ID_bhsTotal').style.color='red';
}
function checkGrandTotal_checked(){
    document.getElementById('ID_bhsTotal').style.color='blue';
}


function openAcenet1(){
    window.open('https://acenet.aceservices.com','windowNameRightTop1','width=688,height=300,top=0,left=980,<!--- screenX=560,screenY=-8, --->status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
function openAcenet2(){
    window.open('http://ww1.acehardware-acenet.com','windowNameRightTop2','width=720,height=700,screenX=560,screenY=-8,  top=-8,  left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
function openAcenet3(){
    window.open('http://ww2.acehardware-acenet.com','windowNameRightTop3','width=720,height=700,screenX=560,screenY=-8,  top=-8,  left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
function openZIP(){
    window.open('http://zip4.usps.com/zip4/welcome.jsp','windowName_ZIP',                                                   'width=690,height=600,screenX=560,screenY=300,top=300,left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
    //windowName_ZIP.focus();
}
function openUSPStrack(){
    window.open('http://www.usps.com/shipping/trackandconfirm.htm','windowName_openUSPStrack',                                                   'width=690,height=600,screenX=560,screenY=300,top=300,left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
    //windowName_ZIP.focus();
}
function openAuthNet(){
    window.open('https://secure.authorize.net','windowName_authnet',   'width=720,height=960,screenX=560,screenY=0,  top=0,  left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
function openEbay(url,windoww){
    win_ebayItem = window.open(url,windoww,'width=750,height=600,screenX=1000,screenY=1000,status=yes,menubar=no,toolbar=no,location=no,resizable=yes,scrollbars=yes');
    win_ebayItem.focus();
    //win_ebayItem.document.body.scrollTop=200;//not working
    //setTimeout('win_ebayItem.close()',3000);
    //window.opener.document.body.scrollTop;

    win_ebayItem.resizeTo(750,800);
    win_ebayItem.moveTo(560,660);
    win_ebayItem.focus();
    this.window.blur();
}


/*
// Allow the user to be warned by default.
///just gotta implement the pink boolean
///see http://msdn.microsoft.com/en-us/library/ms536907(VS.85).aspx
var allowPrompt = true;
window.onbeforeunload = WarnUser;
function WarnUser(){
   if(allowPrompt){
      event.returnValue = "You have made changes. They will be lost if you continue.";
   }else{
      // Reset the flag to its default value.
      allowPrompt = true;
   }
}*/
</SCRIPT>
</HEAD>
<BODY ONLOAD="document.getElementById('text_sku').select();">

<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
<TR STYLE="background-color:aliceblue;border-top:1px solid navy">
    <TD WIDTH="97%">
        <A HREF="##" onmouseover="getElementById('linksDiv').style.visibility='visible'">show links</A></TD>
    <FORM METHOD="post">
	<TD WIDTH="1%">
        <INPUT TYPE="Text" NAME="newOrderNumber" VALUE="lookup invoice/email" STYLE="font-family:verdana;font-size:9px;width:140;border:0px;background-color:beige" ONCLICK="this.value=''"></TD>
    </FORM>
	<TD WIDTH="1%" NOWRAP>
        #DateFormat(dt_order, "mm/dd/yy")# &nbsp;&nbsp; #TimeFormat(dt_order)#<!--- <BR>ISO:#scDate_ISO#<BR>est:#scDate_EST# ---></TD>
<FORM NAME="form_all" ACTION="" METHOD="post">
	<TD WIDTH="1%">
        <INPUT TYPE="text" NAME="orderNumber" ID="orderNumber" VALUE="#thisInvoiceNumber#" READONLY CLASS="orderNumber" onClick="copyToClipBoard(this)"></TD>
</TR>
</TABLE>

</CFOUTPUT>
<CFIF DateFormat(Now(),"mm/dd/yy") EQ "3/17/10">
	<DIV align=center style=color:green;font-weight:bold;font-family:verdana;font-size:13px>Happy Birthday, Duffy!</DIV>
</CFIF>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
    <TR>
        <TD VALIGN="top" WIDTH="1%"></TD>
        <TD WIDTH="99%">
            <TABLE CELLPADDING="0" CELLSPACING="1">
                <!--- ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                s t a r t   query line items ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ --->
                <CFSET runningTotal_cost = 0>
                <CFSET runningTotal_line = 0>
                <!--- bhs aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa--->
                <CFIF bhs>
                    <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_line_id">
                        <!--- returned item? ---><!---
                        <CFIF ListValueCount(list_returnedItems,vc_sku) GT 0>
                            <CFSET skuIsAreturn = true>
                        </CFIF> ---><!---
                        <CFDUMP VAR="#list_returnedItems#"><BR>
                        <CFDUMP VAR="#vc_sku#"> --->
                        <!---
                        <CFQUERY NAME="q_thisSkuReturnedQ" dbtype="query">
                            SELECT *
                            from q_returnedItems
                            where vc_sku = '#vc_sku#'
                        </CFQUERY> ---><!---
                        <CFDUMP VAR="#q_thisSkuReturnedQ#"> ---><!---
                        <CFIF q_thisSkuReturnedQ.RecordCount EQ 0>
                            <CFSET skuIsAreturn = true>
                        </CFIF> --->


                        <!---
                        <CFQUERY NAME = "q_returnedItems" datasource = "#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0, 0, 0, 0)#">
                            SELECT *
                            from tb_returnedItems
                            where vc_sku = '#vc_sku#'
                            AND (b_jimHas <> 1 OR b_jimHas IS NULL)
                            AND (b_soldBHS <> 1 OR b_soldBHS IS NULL)
                        </CFQUERY>
                        <CFIF q_returnedItems.RecordCount GT 0>
                            <CFSET skuIsAreturn = true>
                        </CFIF> --->



                        <CFSET counter = runningTotal_line + 1>
                        <!---will need each costDB and costAcenet--->
                        <CFSET cost = getCost(vc_sku)>
                        <!---for updating cost when OM > 1 and RSC Fill Quantity--->
                        <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                            SELECT dom_qty
                            FROM tb_detail
                            WHERE stk_num = '#vc_sku#'
                        </CFQUERY>
                        <CFIF q_om.RecordCount GT 0>
                            <CFSET fillQty = in_quantity * q_om.dom_qty>
                        <CFELSE>
                            <CFSET fillQty = in_quantity>
                        </CFIF>
                        <TR>
                            <TD WIDTH="95%" ROWSPAN="2" CLASS="bottomRow" STYLE="color:gray">#counter#</TD>
                        	<TD WIDTH="1%" ROWSPAN="2" CLASS="bottomRow">
                                #fillQty# (#in_quantity#)</TD>
                        	<TD WIDTH="1%" NOWRAP COLSPAN="6">
                                <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_sku#" TARGET="_blank" TITLE="(click to view on bhs live)">#vc_header1#</A>
                                <SPAN STYLE="color:gray">#vc_header2#</SPAN>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local" STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#";
                                    </SCRIPT>
                                </CFIF></TD>
                        </TR>
                        <TR>
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                #DecimalFormat(sm_price)#</TD>
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                <CFSET lineTotal = in_quantity * sm_price>
                                #DecimalFormat(lineTotal)#</TD>
                        	<TD WIDTH="1%" NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                #cost.DB#</TD>
                        	<TD WIDTH="1%" NOWRAP CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="1">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A></TD>
                        	<TD WIDTH="1%" ALIGN="right" CLASS="bottomRow">
                                <CFSET costDB_total = in_quantity * cost.acenet>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>
                        </TR>
                        <CFSET runningTotal_cost = runningTotal_cost + costDB_total>
                        <CFSET runningTotal_line = runningTotal_line + 1>
                        <CFIF runningTotal_line GT 5>
                        		<CFSET runningTotal_line = 5>
                        </CFIF>
                    </CFOUTPUT>
                    <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_customer_id">
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                                #re_items_amount_total#&nbsp;&nbsp; #DecimalFormat(re_shipping_total)# &nbsp;&nbsp;<SPAN STYLE="color:gray">#DecimalFormat(re_tax_total)# </SPAN> </TD>
                            <TD>
                               </TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right">
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="3"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               total cust. paid:</TD>
                            <TD><CFSET grandTotalPaid = re_items_amount_total + re_shipping_total + re_tax_total>
                               <B>#DecimalFormat(grandTotalPaid)#</B></TD>
                            <TD>
                                </TD>
                            <TD>
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 4.50) + sm_shipping>
                                <SPAN style=color:gray>#DecimalFormat(bhsTotal)#</SPAN></TD>
                            <TD ALIGN="right" STYLE="color:red">
                                <CFSET bhsTotal_onheLineCharge = runningTotal_cost + <!--- (runningTotal_line * 4.50) + ---> sm_shipping>
                                <B><SPAN ID="ID_bhsTotal" style=color:orange ONCLICK="checkGrandTotal_checked()">#DecimalFormat(bhsTotal_onheLineCharge)#</SPAN></B></TD>
                            <TD ALIGN="center">
                                <CFSET profit = grandTotalPaid - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B><!---
                                <CFIF profit LT 2>
                                    <SPAN STYLE="font-size:9;color:magenta"><B></B>IM tony<BR>order ##</SPAN>
                                </CFIF> ---></TD>
                        </TR>
                        <CFSET cust_totalPaid = re_items_amount_total + re_shipping_total>
                        <CFSET cust_totalPaidWithoutShipping = re_items_amount_total>
                    </CFOUTPUT>
                <!--- amz merchant bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb --->
                <CFELSEIF Left(thisInvoiceNumber,4) IS "058-">
                    <CFOUTPUT>
                        <!---will need each costDB and costAcenet--->
                        <CFSET cost = getCost(vc_sku)>
                        <!---for updating cost when OM > 1 and RSC Fill Quantity--->
                        <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                            SELECT dom_qty
                            FROM tb_detail
                            WHERE stk_num = '#vc_sku#'
                        </CFQUERY>
                        <CFIF q_om.RecordCount GT 0>
                            <CFSET fillQty = in_quantity * q_om.dom_qty>
                        <CFELSE>
                            <CFSET fillQty = in_quantity>
                        </CFIF>
                        <TR>
                            <TD WIDTH="98%" ROWSPAN="2">
                                </TD>
                        	<TD WIDTH="1%" ROWSPAN="2" CLASS="bottomRow">
                                #fillQty# (#in_quantity#)</TD>
                            <TD WIDTH="1%" COLSPAN="6" NOWRAP>
                                <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_sku#" TARGET="_blank" TITLE="#vc_header2# (click to view on bhs live)">#vc_header1#</A>
                                <A HREF="http://catalog.amazon.com/abis/edit/DisplayLanding?isSearch=1&skuSearchTerm=#vc_sku#&asin=<CFIF NOT Left(thisInvoiceNumber,4) IS "058-">#q_ASIN.vc_productID#<CFELSE></CFIF> TARGET="frame_local" STYLE="font-size:10px;color:navy">editAMZ</A>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.amazon.com/gp/offer-listing/#q_ASIN.vc_productID#/";
                                    </SCRIPT>
                                </CFIF></TD>
                        </TR>
                        <TR>
                        	<TD CLASS="bottomRow">
                                #DecimalFormat(sm_price)#</TD>
                        	<TD CLASS="bottomRow">
                                <CFSET lineTotal = in_quantity * sm_price>
                                #DecimalFormat(lineTotal)#</TD>
                        	<TD NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                #cost.DB#</TD>
                        	<TD NOWRAP CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="1">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A></TD>
                        	<TD ALIGN="right" CLASS="bottomRow">
                                <CFSET costDB_total = in_quantity * cost.acenet>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(vc_sku)#" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                                <!--- #re_items_amount_total#&nbsp;&nbsp; #DecimalFormat(re_shipping_total)# &nbsp;&nbsp;  ---></TD>
                            <TD>
                               </TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD>
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="3"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               </TD>
                            <TD><!---"sm_price * in_quantity + sm_shippingFee * in_quantity" is the same as sm_amountDueSeller--->
                                <CFSET re_amount_total = sm_price * in_quantity + sm_shippingFee * in_quantity + q_singleStuff.sm_commission>
                                <CFSET totalPaidByBuyer = re_amount_total - q_singleStuff.sm_commission><!---
                                <CFSET refundAmount = sm_price>--->
                               <B>#re_amount_total#</B></TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right" STYLE="color:red">
                                <CFSET bhsTotal = costDB_total + 4.50 + sm_shipping>
                                <B><SPAN ID="ID_bhsTotal" ONCLICK="checkGrandTotal_checked()">#DecimalFormat(bhsTotal)#</SPAN></B></TD>
                            <TD ALIGN="center">
                                <CFSET profit = re_amount_total - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B><!---
                                <CFIF profit LT 2>
                                    <SPAN STYLE="font-size:9;color:magenta"><BR>IM tony<BR>order ##</SPAN>
                                </CFIF> ---></TD>
                        </TR>
                        <CFSET cust_totalPaid = totalPaidByBuyer>
                        <CFSET cust_totalPaidWithoutShipping = sm_price>
                    </CFOUTPUT>
                <!--- ebay 3 ccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc --->
                <CFELSEIF Len(thisInvoiceNumber) EQ 12 OR Len(thisInvoiceNumber) EQ 13><!---
                    <!--- returned item? --->
                    <CFIF ListFindNoCase(list_returnedItems,vc_sku) GT 0>
                        <CFSET skuIsAreturn = true>
                    </CFIF> ---><!---
                    <CFQUERY NAME = "q_returnedItems" datasource = "#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0, 0, 0, 0)#">
                        SELECT *
                        from tb_returnedItems
                        where vc_sku = '#vc_sku#'
                            AND (b_jimHas <> 1 OR b_jimHas IS NULL)
                            AND (b_soldBHS <> 1 OR b_soldBHS IS NULL)
                    </CFQUERY>
                    <CFIF q_returnedItems.RecordCount GT 0>
                        <CFSET skuIsAreturn = true>
                    </CFIF> --->

                    <CFOUTPUT>
                        <!---will need each costDB and costAcenet--->
                        <CFSET cost = getCost(vc_sku)>
                        <!---for updating cost when OM > 1 and RSC Fill Quantity--->
                        <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                            SELECT *
                            FROM tb_detail
                            WHERE stk_num = '#vc_sku#'
                        </CFQUERY>
                        <CFIF q_om.RecordCount EQ 0>
                            <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                                SELECT *
                                FROM tb_detail_newDeleted
                                WHERE stk_num = #Trim(Replace(vc_SKU,"x",""))#  
                            </CFQUERY>
                        </CFIF>
                        
                        <CFIF in_quantity EQ "" OR q_om.dom_qty EQ "">
                            <CFSET in_quantity = 333>
                            <CFSET q_om.dom_qty = 444>
                        </CFIF>
                        <CFSET fillQty = in_quantity * q_om.dom_qty>
                        <!--- for min units---><!---
                        <CFINCLUDE TEMPLATE="udf_fixPrice.inc"> moved to top w/ cleanFormat--->
                        <CFSCRIPT>
                            this_priceMinUnits  = fixPrice(q_om.dom_qty, q_om.each_cost, q_om.ace_retail, "dontFormat", "ebay");
                            this_price          = this_priceMinUnits.price;
                            this_OMretail       = this_priceMinUnits.OMretail;
                            this_minUnits       = this_priceMinUnits.minUnits;
                            this_priceForMin    = cleanFormat(this_price    * this_minUnits);
                            this_OMretailForMin = cleanFormat(this_OMretail * this_minUnits);
                            if(this_priceForMin GT this_OMretailForMin){
                                this_OMretailForMin = this_priceForMin;
                            }
                            //now let's find how many they actually ordered:
                            correctQtyToOrder   = this_minUnits * fillQty;
                        </CFSCRIPT>
                        <TR>
                            <TD WIDTH="98%" ROWSPAN="2">
                                </TD>
                        	<TD WIDTH="1%" ROWSPAN="2" CLASS="bottomRow" ALIGN="center">
                                <CFIF Find("LOT",vc_header1,1)>
                                    <B STYLE="color:red">#correctQtyToOrder#</B><BR>
                                </CFIF>
                                #fillQty#
                                (#in_quantity#)</TD>
                            <TD WIDTH="1%" COLSPAN="6" NOWRAP>
                                <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_sku#" TARGET="_blank" TITLE="#vc_header2# (click to view on bhs live)">#vc_header1#</A>
                                <A HREF="javascript:openEbay('http://k2b-bulk.ebay.com/ws/eBayISAPI.dll?MfcISAPICommand=MyeBaySellingActiveListings&SubmitAction.ChangeFilter=x&enablefilters=1&searchvalue=#q_singleStuff.VC_ITEMNUMBER#&searchparam=5&StoreCatFilter=-4&NewFilter=All&SubmitAction.ChangeFormat=Go&FormatFilter=All')" STYLE="font-size:10px;color:navy">editEbay</A>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#";<!--- 
                                        openEbay('http://cgi.ebay.com/ws/eBayISAPI.dll?ViewItem&item=#q_singleStuff.VC_ITEMNUMBER#'); --->
                                    </SCRIPT>
                                </CFIF></TD>
                        </TR>
                        <TR>
                        	<TD CLASS="bottomRow">
                                #DecimalFormat(sm_price)#</TD>
                        	<TD CLASS="bottomRow">
                                <CFSET lineTotal = in_quantity * sm_price>
                                #DecimalFormat(lineTotal)#</TD>
                        	<TD NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                #cost.DB#</TD>
                        	<TD NOWRAP CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="1">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A></TD>
                        	<TD ALIGN="right" CLASS="bottomRow"><!---
                                <CFDUMP VAR="#in_quantity#"> --->
                                <CFSET costDB_total = in_quantity * cleanFormat(cost.acenet)>
                                <CFIF Find("LOT",vc_header1,1)><!---
                                    <CFSET costDB_total = cost.acenet * correctQtyToOrder> --->
                                <CFSET costDB_total = in_quantity * cost.acenet * this_minUnits>
                                </CFIF>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(vc_sku)#" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                                <CFSET re_items_total = sm_price * in_quantity>
                                #re_items_total#&nbsp;&nbsp; #DecimalFormat(sm_shippingFee)# &nbsp;&nbsp;  </TD>
                            <TD>
                               </TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD>
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="3"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               </TD>
                            <TD><!---"sm_price * in_quantity + sm_shippingFee * in_quantity" is the same as sm_amountDueSeller--->
                                <CFSET re_amount_total = sm_price * in_quantity + sm_shippingFee><!--- OR...tb_ebayOrders.sm_TotalPrice --->
                                <CFSET totalPaidByBuyer = 0><!---
                                <CFSET refundAmount = sm_price>--->
                               <B>#re_amount_total#</B></TD>
                            <TD>
                                <CFSET ebayNet = re_amount_total * .85>
                                <cfoutput>#DecimalFormat(ebayNet)#</cfoutput></TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right" STYLE="color:red">
                                <CFSET bhsTotal = costDB_total + 4.50 + sm_shipping>
                                <B><SPAN ID="ID_bhsTotal" ONCLICK="checkGrandTotal_checked()">#DecimalFormat(bhsTotal)#</SPAN></B></TD>
                            <TD ALIGN="center">
                                <CFSET profit = ebayNet - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B><!---
                                <CFIF profit LT 2>
                                    <SPAN STYLE="font-size:9;color:magenta"><BR>IM tony<BR>order ##</SPAN>
                                </CFIF> ---></TD>
                        </TR>
                        <CFSET cust_totalPaid = totalPaidByBuyer>
                        <CFSET cust_totalPaidWithoutShipping = sm_price>
                    </CFOUTPUT>
                <!--- amz sc   ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd --->
                <CFELSE>
                    <CFQUERY NAME="q_scItems" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT *
                        FROM tb_sellerCentralOrderLines
                        WHERE fk_orderID = '#q_singleStuff.pk_sellerCentralOrderID#'
                    </CFQUERY><!---
                    <!--- returned item? --->
                    <CFIF ListFindNoCase(list_returnedItems,q_scItems.vc_sku) GT 0>
                        <CFSET skuIsAreturn = true>
                    </CFIF>         ---><!---
                    <CFQUERY NAME = "q_returnedItems" datasource = "#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0, 0, 0, 0)#">
                        SELECT *
                        from tb_returnedItems
                        where vc_sku = '#q_scItems.vc_sku#'
                            AND (b_jimHas <> 1 OR b_jimHas IS NULL)
                            AND (b_soldBHS <> 1 OR b_soldBHS IS NULL)
                    </CFQUERY>
                    <CFIF q_returnedItems.RecordCount GT 0>
                        <CFSET skuIsAreturn = true>
                    </CFIF> --->
                    <CFSET runningTotal_cost = 0>
                    <CFSET runningTotal_retail = 0>
                    <CFSET runningTotal_shipping = 0>
                    <CFSET runningTotal_commission = 0>
                    <CFSET runningTotal_line = 0>
                    <CFOUTPUT QUERY="q_scItems">
                        <!---for loading competition--->
                        <CFQUERY NAME="q_ASIN" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                            SELECT asin AS vc_productID
                            FROM  tb_sellerCentral_live
                            WHERE sku =  #vc_SKU#
                        </CFQUERY>
                        <!---will need each costDB and costAcenet--->
                        <CFSET cost = getCost(vc_SKU)>
                        <!---for updating cost when OM > 1 and RSC Fill Quantity--->
                        <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#"><!---
                            SELECT dom_qty --->
                            SELECT *
                            FROM tb_detail
                            WHERE stk_num = #vc_SKU#
                        </CFQUERY>
                        <CFIF q_om.RecordCount EQ 0>
                            <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                                SELECT *
                                FROM tb_detail_newDeleted
                                WHERE stk_num = #vc_SKU#
                            </CFQUERY>
                        </CFIF>
                        <CFSET fillQty = in_Quantity * q_om.dom_qty>
                        <!--- for min units---><!---
                        <CFINCLUDE TEMPLATE="udf_fixPrice.inc"> moved to top w/ cleanFormat--->
                        <CFSCRIPT>
                            this_priceMinUnits  = fixPrice(q_om.dom_qty, q_om.each_cost, q_om.ace_retail, "dontFormat", "amz");
                            this_price          = this_priceMinUnits.price;
                            this_OMretail       = this_priceMinUnits.OMretail;
                            this_minUnits       = this_priceMinUnits.minUnits;
                            this_priceForMin    = cleanFormat(this_price    * this_minUnits);
                            this_OMretailForMin = cleanFormat(this_OMretail * this_minUnits);
                            if(this_priceForMin GT this_OMretailForMin){
                                this_OMretailForMin = this_priceForMin;
                            }
                            //now let's find how many they actually ordered:
                            correctQtyToOrder   = this_minUnits * fillQty;
                            minTimesOM   = this_minUnits * q_om.dom_qty;
                        </CFSCRIPT>
                        <!--- title row --->
                        <TR>
                            <TD WIDTH="95%" ROWSPAN="2" CLASS="bottomRow">
                                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" WIDTH="100%">
                                    <TR>
                                        <TD STYLE="color:gray" WIDTH="1%">#q_scItems.CurrentRow#</TD>
                                        <TD STYLE="color:gray" WIDTH="98%">&nbsp;</TD>
                                        <TD STYLE="font-size:9px" ALIGN="right" NOWRAP>
                                            order this qty<BR>
                                            <SPAN STYLE="color:gray">min * OM</SPAN><BR>
                                            (units ordered)</TD></TR></TABLE></TD>
                        	<TD WIDTH="1%" ROWSPAN="2" CLASS="bottomRow" ALIGN="center">
                                <B STYLE="color:red">#correctQtyToOrder#</B><BR>
                                <SPAN<CFIF fillQty GT 1> STYLE="<!--- color:darkviolet;font-weight:bold --->"</CFIF> color:gray><!--- #fillQty# --->#minTimesOM#</SPAN><BR>
                                (#in_Quantity#)</TD>
                            <TD WIDTH="1%" COLSPAN="6" NOWRAP>
                                <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_SKU#" TARGET="_blank" TITLE="#vc_Title# (click to view on bhs live)">#Left(vc_Title,50)#</A>
                                <A HREF="http://catalog.amazon.com/abis/edit/DisplayLanding?sku=#vc_sku#&asin=#q_ASIN.vc_productID#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editAMZ</A>
                                <CFIF q_scItems.RecordCount GT 1>
                                    <A HREF="http://www.amazon.com/gp/offer-listing/#q_ASIN.vc_productID#/" TARGET="frame_local"STYLE="font-size:10px;color:navy">c</A>
                                </CFIF>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")<!---  AND FindNoCase("Media Center",CGI.HTTP_USER_AGENT) --->>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.amazon.com/gp/offer-listing/#q_ASIN.vc_productID#/";
                                    </SCRIPT>
                                </CFIF></TD>
                        </TR>
                        <!--- retails, costs row --->
                        <TR>
                        	<TD CLASS="bottomRow"><!---
                                <CFSET lineEach = sm_Principal / in_Quantity> --->
                                <CFSET lineEach = sm_Principal / in_Quantity / this_minUnits>
                                #DecimalFormat(lineEach)#</TD>
                        	<TD CLASS="bottomRow">
                                #DecimalFormat(sm_Principal)#</TD>
                        	<TD NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                #cost.DB#</TD>
                        	<TD NOWRAP CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="1">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A></TD>
                        	<TD ALIGN="right" CLASS="bottomRow"><!---
                                <CFSET costDB_total = in_quantity * cost.acenet> --->
                                <CFSET costDB_total = in_quantity * cost.acenet * this_minUnits>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(vc_sku)#" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>
                        </TR>
                        <CFSET runningTotal_cost        = runningTotal_cost + costDB_total>
                        <CFSET runningTotal_retail      = runningTotal_retail + sm_Principal>
                        <CFSET runningTotal_shipping    = runningTotal_shipping + sm_Shipping>
                        <CFSET runningTotal_commission  = runningTotal_commission + sm_Commission>
                        <CFSET runningTotal_line = runningTotal_line + 1>
                        <!--- for show links --->
                        <CFSET vc_sku = '#vc_sku#'>
                        <CFSET vc_header1 = '#vc_Title#'>
                        <CFSET vc_header2 = ''>
                        <CFSET cust_totalPaid = runningTotal_retail + runningTotal_shipping>
                        <CFSET cust_totalPaidWithoutShipping = runningTotal_retail>
                    </CFOUTPUT>
                    <CFOUTPUT>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                                <CFSET totalToSeller = runningTotal_retail + runningTotal_shipping + runningTotal_commission>
                                <SPAN STYLE="color:orange">#runningTotal_retail#</SPAN>&nbsp;&nbsp; #runningTotal_shipping# &nbsp;&nbsp;#runningTotal_commission# = <SPAN STYLE="color:663300;font-weight:bold">#totalToSeller#</SPAN></TD>
                            <TD>
                               #runningTotal_shipping#</TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD>
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="3"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               total cust. paid:</TD>
                            <TD>
                                <CFSET totalPaidByBuyer = runningTotal_retail + runningTotal_shipping>
                                <!--- for use in email templates --->
                                <CFSET refundAmount = runningTotal_retail>
                                <CFSET lineTotal = totalPaidByBuyer><!--- full refund --->
                               <B>#cleanFormat(totalPaidByBuyer)#</B></TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right" STYLE="color:red">
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 4.50) + sm_shipping>
                                <B><SPAN ID="ID_bhsTotal" ONCLICK="checkGrandTotal_checked()">#DecimalFormat(bhsTotal)#</SPAN></B></TD>
                            <TD ALIGN="center">
                                <CFSET profit = totalToSeller - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B><!---
                                <CFIF profit LT 2>
                                    <SPAN STYLE="font-size:9;color:magenta"><BR>IM tony<BR>order ##</SPAN>
                                </CFIF> ---></TD>
                        </TR>
                    </CFOUTPUT>
                </CFIF>
                <!--- ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                e n d    query line items ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ --->

            </TABLE>
        </TD>
    </TR>
</TABLE>

<!--- returned items blocker --->
<CFIF skuIsAreturn EQ true>
    <CFIF bhs>
        <CFSET vc_sku = q_singleStuff.vc_sku>
    </CFIF>
    <DIV ID="id_blockDiv_return" STYLE="position:absolute;top:0;left:0;width:450;height:600;border:1px solid red;filter:alpha(opacity=30);z-index:100;background-color:gray;padding-top:200" ONCLICK="this.style.visibility = 'hidden'">
    </DIV>
    <DIV ID="id_blockDiv2_return" STYLE="font-size:11px;font-family:verdana;color:red;text-align:center;z-index:101;position:absolute;top:200;left:150;width:250;height:50;background-color:white;padding:5;" onclick="this.style.visibility='hidden';document.getElementById('id_blockDiv_return').style.visibility='hidden';" >
        <CFOUTPUT>#vc_sku#</CFOUTPUT> Will ship from here.<BR>
        Do NOT order!<BR><BR>
        CREATE TICKET:<BR>
        <B>requester:</B> tbilbao@gmail.com <BR>
        <B>subject:</B> [order number], [short desc.]<BR>
        (then associate)<BR>
        <A HREF="#">ok</A>
    </DIV>
</CFIF>

<!--- START NAME, ADDRESS, etc ============================================ --->
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
    <TR>
    	<TD WIDTH="97%" VALIGN="top"></TD>
        <TD></TD>
        <TD NOWRAP VALIGN="top" STYLE="font-family:tahoma;font-size:10px">

            <CFIF bhs>
                user:
                #vc_firstName#	#vc_lastName#<BR>
                #vc_phone#<BR><BR>
            <CFELSEIF amzSC>
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                	<TR><TD STYLE="padding:0;font-family:tahoma;font-size:10px">purchase:<TD STYLE="padding:0;font-family:tahoma;font-size:10px">#DateFormat(Left(q_singleStuff.ch_PurchaseDate,10),"mm/dd")#</TD></TR>
                	<TR><TD STYLE="padding:0;font-family:tahoma;font-size:10px">payment:<TD STYLE="padding:0;font-family:tahoma;font-size:10px">#DateFormat(Left(q_singleStuff.ch_PaymentsDate,10),"mm/dd")#</TD></TR>
                	<TR><TD STYLE="padding:0;font-family:tahoma;font-size:10px">report:<TD STYLE="padding:0;font-family:tahoma;font-size:10px">#DateFormat(Left(q_singleStuff.ch_ReportingDate,10),"mm/dd")#</TD></TR>
                	<TR><TD STYLE="padding:0;font-family:tahoma;font-size:10px">promise:<TD STYLE="padding:0;font-family:tahoma;font-size:10px">#DateFormat(Left(q_singleStuff.ch_PromiseDate,10),"mm/dd")#</TD></TR>
                	<TR><TD STYLE="padding:0;font-family:tahoma;font-size:10px" COLSPAN="2">days past promise: #q_singleStuff.in_DaysPastPromise#</TD></TR>
                </TABLE>
            <CFELSEIF ebay>
                user: #q_singleStuff.vc_UseriD#<BR>
                item ## #q_singleStuff.vc_itemNumber#<BR>
                paypal trans. ID: #q_singleStuff.vc_PayPalTransactionID#<BR>
                feedback: #q_singleStuff.vc_FeedbackReceived#<BR>
            <CFELSE>
             old amz merch?
            </CFIF>
            <SPAN STYLE="color:navy">Click box to copy ENTIRE name <BR>
            & address:</SPAN>
            <textarea ONCLICK="copyToClipBoard(this)" STYLE="width:75;height:12;font-size:10px;border:1px solid navy" TITLE="click here to copy ENTIRE address"><CFIF vc_s_company IS ''><CFSET thisCustomerName = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)><CFSET thisAttentionTo = ""><CFELSE><CFSET thisCustomerName = UCase(vc_s_company)><CFSET thisAttentionTo = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)></CFIF>#Trim(thisCustomerName)##chr(13)#
<CFIF thisAttentionTo NEQ "">#thisAttentionTo##chr(13)#
</CFIF>
#UCase(vc_s_address1)##chr(13)#
<CFIF vc_s_address2 EQ "">
#vc_phone##chr(13)#
<CFELSE>
#UCase(vc_s_address2)##chr(13)#
</CFIF>
#UCase(Replace(vc_s_city,".","","all"))# #Replace(vc_s_state,".","","all")# <CFIF Len(vc_s_zipcode) IS 4><CFSET vc_s_zipcode = "0" & vc_s_zipcode></CFIF>#vc_s_zipcode##chr(13)#
<CFIF vc_s_address2 NEQ "">
#vc_phone#"#chr(13)#
</CFIF></textarea><BR>



            <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="#vc_email#" STYLE="border:0px;font-family:tahoma;font-size:10px;padding:0px;width:160"><BR>
            <SPAN STYLE="color:gray">
            billing:<BR>
            #vc_b_nameFirst# #vc_b_nameLast#<BR>
            <CFIF vc_b_company NEQ "">
            #vc_b_company#<BR>
            </CFIF>
            <CFIF vc_b_address1 NEQ "">
            #vc_b_address1#<BR>
            </CFIF>
            <CFIF vc_b_address2 NEQ "">
            #vc_b_address2#<BR>
            </CFIF>
            <CFIF vc_b_city NEQ "">
            #vc_b_city#, #vc_b_state#&nbsp;&nbsp;&nbsp;#vc_b_zipcode#</SPAN><BR>
            </CFIF>
            shipSpeed: #shipSpeed#</TD>
    	<TD WIDTH="1%">
        <CFIF vc_s_company IS ''>
            <CFSET thisCustomerName = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)>
            <CFSET thisAttentionTo = "">
        <CFELSE>
            <CFSET thisCustomerName = UCase(vc_s_company)>
            <CFSET thisAttentionTo = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)>
        </CFIF>
        <!--- replace single quote (customer) and double quote (ace) --->
        <CFSET thisCustomerName = REReplacenocase(thisCustomerName,"['""]","_","all")>
        <CFSET thisAttentionTo  = REReplacenocase(thisAttentionTo, "['""]","_","all")>
        <CFSET vc_s_address1    = REReplacenocase(vc_s_address1,   "['""]","_","all")>
        <CFSET vc_s_address2    = REReplacenocase(vc_s_address2,   "['""]","_","all")>
            <IFRAME ID="iframe_checkIfOrderAlreadyPlaced" SRC="blank.htm" TITLE="The Famous Recipe" WIDTH="0" HEIGHT="0" FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                <TR>
                    <TD CLASS="addressHeaders">Cust. Name:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="company" ID="company" VALUE="#thisCustomerName#" READONLY CLASS="address" onClick="copyToClipBoard(this);document.getElementById('iframe_checkIfOrderAlreadyPlaced').src='admin_checkIfOrderAlreadyPlaced.cfm?ordernumber=#thisInvoiceNumber#';"<CFIF Len(thisCustomerName) GT 30> STYLE="border:1px dotted ##FF0000"</CFIF>></TD>
                </TR>

                <TR>
                    <TD CLASS="addressHeaders">Attn. To:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="name" ID="name" VALUE="#thisAttentionTo#" READONLY CLASS="address" onClick="copyToClipBoard(this)<!---;alert('111111If this is the customer\'s name, enter it in \'Customer Name\'')--->"<CFIF Len(thisAttentionTo) GT 30> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                </TR>
                <TR>
                    <TD CLASS="addressHeaders">Address 1:</TD>
                    <CFSET vc_s_address1 = Replace(vc_s_address1,".","","all")>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="address1" ID="address1" VALUE="#UCase(vc_s_address1)#" READONLY CLASS="address" onClick="copyToClipBoard(this)"<CFIF Len(vc_s_address1) GT 30> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                </TR>
                <CFIF vc_s_address2 EQ "">
                    <TR>                <!---
                        <CFSET phone_formated = "(" & Mid(vc_phone,  1,  3) & ") " & Mid(vc_phone,  5,  8) > --->
                        <TD CLASS="addressHeaders">Address 2:</TD>
                        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="phone" ID="phone" VALUE="#vc_phone#" READONLY CLASS="address" onClick="copyToClipBoard(this)<!---;alert('22222Enter this phone number to the right of \'Customer Name\' if it fits.')--->"></TD>
                    </TR>
                <CFELSE>
                    <TR>
                        <TD CLASS="addressHeaders">Address 2:</TD>
                        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="address2" ID="address2" VALUE="#UCase(vc_s_address2)#" READONLY CLASS="address" onClick="copyToClipBoard(this)<!---;alert('33333If this is a STE, APT ## etc, enter it to the right of \'Address 1\'.')--->"<CFIF Len(vc_s_address2) GT 30> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                    </TR>
                </CFIF>
                <TR>
                    <TD CLASS="addressHeaders">City:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="city" ID="city" VALUE="#UCase(Replace(vc_s_city,".","","all"))#" READONLY CLASS="address" onClick="copyToClipBoard(this);state.style.backgroundColor = 'FFFFCC';"<CFIF Len(vc_s_city) GT 25> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                </TR>
                <TR>
                    <TD CLASS="addressHeaders">State:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="state" ID="state" VALUE="#Replace(vc_s_state,".","","all")#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
                </TR>
                <TR>
                    <TD CLASS="addressHeaders">ZIP Code:</TD>
                    <CFIF Len(vc_s_zipcode) IS 4>
                        <CFSET vc_s_zipcode = "0" & vc_s_zipcode>
                    </CFIF>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="zip" ID="zip" VALUE="#vc_s_zipcode#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
                </TR>
                <CFIF vc_s_address2 NEQ "">
                <TR>                <!---
                    <CFSET phone_formated = "(" & Mid(vc_phone,  1,  3) & ") " & Mid(vc_phone,  5,  8) > --->
                    <TD CLASS="addressHeaders">enter above city:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="phone" ID="phone" VALUE="#vc_phone#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
                </TR>
                </CFIF>
                <TR>
                    <TD CLASS="addressHeaders">fake for ace:</TD>
                	<TD CLASS="addressCells"><INPUT TYPE="text" VALUE="l@l.ll" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
                </TR>
            </TABLE></TD>
    </TR>
    </TABLE>
</CFOUTPUT>
<!--- END NAME, ADDRESS, etc ============================================== --->


<!--- tickets, referer --->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" BGCOLOR="green">
    <TR>
        <TD STYLE="background-color:aliceblue"><!---
            <IFRAME ID="iframe_oldHD" SRC="http://10.1.10.12/bhs/admin_cerberusTicket.cfm?email=<CFOUTPUT>#vc_email#</CFOUTPUT>" TITLE="The Famous Recipe" WIDTH="27" HEIGHT="12" FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME>
             --->
             </TD>
            <CFQUERY NAME="q_ticket_cerb4" DATASOURCE="cerb4">
                SELECT *
                FROM address
                WHERE email = '#vc_email#'
            </CFQUERY>
            <CFQUERY NAME="q_associateTicketIDs" DATASOURCE="cerb4">
                SELECT *
                FROM associates
                WHERE Trim(associates.email) = '#vc_email#'
            </CFQUERY>
        <TD STYLE="width:248;background-color:Cornsilk;font-family:tahoma;font-size:10px">
               <CFIF q_ticket_cerb4.RecordCount GT 0 OR q_associateTicketIDs.RecordCount>
                <IFRAME ID="iframe_oldHD" SRC="http://www.buyhardwaresupplies.com/admin_cerberusTicket_cerb4.cfm?email=<CFOUTPUT>#vc_email#</CFOUTPUT>" TITLE="The Famous Recipe 2" WIDTH="260" HEIGHT="12" FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME>
            <CFELSE>
                <SPAN STYLE="color:gray">noNew</SPAN>
            </CFIF></TD>
    	<TD NOWRAP>
            <CFIF bhs>
                <CFOUTPUT QUERY="q_invoiceInstance">
                    <CFIF ch_marketing NEQ ""><SPAN STYLE="color:green;font-family:tahoma;font-size:10px">#ch_marketing#</SPAN></CFIF><A HREF="#vc_referer#" TARGET="_blank" STYLE="font-size:10px;color:gray" TITLE="#vc_referer#">#Left(vc_referer,28)#</A>
                </CFOUTPUT>
            </CFIF></TD>
    </TR>
</TABLE>


<CFOUTPUT>
    <TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0" WIDTH="1">
        <TR>
            <TD NOWRAP>
                <INPUT TYPE="checkbox" NAME="checkBox_orderPlaced"      VALUE="1"<CFIF q_orderDetails.b_orderPlaced EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()" TABINDEX="4">
                order placed<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_checkTransit"      VALUE="1"<CFIF q_orderDetails.b_checkTransit EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                check transit<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_actionNeeded"     VALUE="1"<CFIF q_orderDetails.b_actionNeeded EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                action needed<!---<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_emailedCustomer"  VALUE="1"<CFIF q_orderDetails.b_emailedCustomer EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                emailed customer---></TD>
            <TD NOWRAP><!---
                <INPUT TYPE="checkbox" NAME="checkBox_waitingForResponse" VALUE="1"<CFIF q_orderDetails.b_waitingForResponse EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                waiting for response<BR>--->
                <INPUT TYPE="checkbox" NAME="checkBox_refundIssued"     VALUE="1"<CFIF q_orderDetails.b_refundIssued EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                refund issued<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_doClaim"          VALUE="1"<CFIF q_orderDetails.b_doClaim EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                do claim<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_claimDone"        VALUE="1"<CFIF q_orderDetails.b_claimDone EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                claim done<BR></TD>
            <TD NOWRAP>
                <INPUT TYPE="checkbox" NAME="checkBox_checkStatement"   VALUE="1"<CFIF q_orderDetails.b_checkStatement EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                check statement<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_statementChecked" VALUE="1"<CFIF q_orderDetails.b_statementChecked EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
                statement checked<BR>
                <INPUT TYPE="checkbox" NAME="checkBox_closed"           VALUE="1"<CFIF q_orderDetails.b_closed EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()" TABINDEX="5">
                <CFIF q_orderDetails.b_closed EQ 1><SPAN STYLE="color:purple;font-weight:bold"></CFIF>completed/closed<CFIF q_orderDetails.b_closed EQ 1></SPAN></CFIF></TD>
            <TD NOWRAP STYLE="font-size:10px;font-family:tahoma">
                Image:
                <CFIF bhs>
                    <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#q_singleStuff.vc_sku#" TARGET="frame_local">bhs</A>
                    = acenet?
                <CFELSEIF ebay>
                    <A HREF="javascript:openEbay('http://cgi.ebay.com/ws/eBayISAPI.dll?ViewItem&item=#q_singleStuff.VC_ITEMNUMBER#')">ebay</A>
                    =
                    <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local">bhs</A>?
                <CFELSE><!--- amz sc--->
                    <A HREF="http://www.amazon.com/gp/offer-listing/#q_ASIN.vc_productID#/" TARGET="frame_local">amazon</A>
                    =
                    <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local">bhs</A>?
                </CFIF><BR>
                <INPUT TYPE="radio" NAME="radio_image" VALUE="yes" ONCLICK="rememberToSave()">yes<BR>
                <INPUT TYPE="radio" NAME="radio_image" VALUE="no" ONCLICK="rememberToSave()">no</TD>
        </TR>
    </TABLE>


    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
        <TR>
            <TD>
                <TEXTAREA NAME="textArea_notes" ID="textArea_notes" CLASS="notes" WRAP="soft" ONCLICK="rememberToSave()" TABINDEX="5">#q_orderDetails.vc_notes#</TEXTAREA></TD>
            <TD><!---
            <CFIF blockSaveButton IS "no"> --->
                <INPUT TYPE="Submit" VALUE="save" STYLE="width:50;height:50" TABINDEX="6"><!---
            <CFELSE>
                <DIV STYLE="width:50;height:50;font-weight:bold;color:red;text-align:red;border:1px solid red;background-color:FFFFCC">#invoiceOwner#<BR>is<BR>editing</DIV>
            </CFIF> ---></TD>
        </TR>
</FORM>
    </TABLE>
</CFOUTPUT>


<CFQUERY NAME="q_getAllInfo" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings
    WHERE vc_customerPON = '#Left(thisInvoiceNumber,12)#'
    OR vc_commentsStorePON LIKE '#thisInvoiceNumber#%'
</CFQUERY>
<CFQUERY NAME="q_getAllInfo2" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings
    WHERE vc_customerPON = '#Left(thisInvoiceNumber,12)#'
    OR vc_commentsStorePON LIKE '#thisInvoiceNumber#%'
    ORDER BY dt_createDate DESC
</CFQUERY><!---
        <STYLE>TD{font-size:10px;font-family:tahoma;white-space: nowrap}</STYLE> --->
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
            <TR>
                <TD STYLE="font-size:10px">Customer<BR>PON</TD>
                <TD STYLE="font-size:10px">Stock<BR>Number</TD>
            	<TD STYLE="font-size:10px">R<BR>S<BR>C</TD>

            	<TD STYLE="font-size:10px">Ord<BR>Qty</TD>
            	<TD STYLE="font-size:10px">Create<BR>Date</TD>
            	<TD STYLE="font-size:10px">Extract<BR>Date</TD>

            	<TD STYLE="font-size:10px">UPS<BR>TrackingN</TD>
  <!--- new ---><TD STYLE="font-size:10px">aceInvoiceNumber_acenet</TD>
            	<TD STYLE="font-size:10px">ShippingMethod</TD>
            	<TD STYLE="font-size:10px">UPSCode</TD>

            	<TD STYLE="font-size:10px">TotalCost</TD>
            	<TD STYLE="font-size:10px">ShippingPickupInfo</TD>


            	<TD STYLE="font-size:10px">OrderNum</TD>
            	<TD STYLE="font-size:10px">CommentsStorePON</TD>
            	<TD STYLE="font-size:10px">LogonID</TD>

  <!--- new ---><TD STYLE="font-size:10px">invoiceDate</TD>
  <!--- new ---><TD STYLE="font-size:10px">upsOrdNum</TD>

            	<TD STYLE="font-size:10px">vc_aceInvoiceNumber_generated</TD>
            </TR>
    <CFOUTPUT QUERY="q_getAllInfo">
                        <TR>
                            <TD>#vc_customerPON#</TD>
                            <TD>#vc_stockNumber#</TD>
                        	<TD>#ch_rsc#</TD>

                        	<TD>#in_ordQty#</TD>
                        	<TD>#DateFormat(dt_createDate,"m/d/yy")#</TD>
                        	<TD>#DateFormat(dt_ExtractDate,"m/d/yy")#</TD>

                        	<TD NOWRAP>
                                <CFIF Len(Trim(ch_upsTrackingN)) GT 0>
                                    <A HREF="http://wwwapps.ups.com/WebTracking/track?track=yes&trackNums=#ch_upsTrackingN#" TARGET="_blank">#ch_upsTrackingN#</A>
									<A HREF="admin_enterTrackingNumber.cfm?thisSOAid=#pk_specialOrderListingID#" TITLE="edit" TARGET="frame_local">e</A>
                                <CFELSE>
                                    <SPAN STYLE="color:gray;font-size:10px">none yet, <A HREF="admin_enterTrackingNumber.cfm?thisSOAid=#pk_specialOrderListingID#" STYLE="color:gray" TARGET="frame_local">enter one</A></SPAN>
                                </CFIF></TD>
              <!--- new ---><TD>#vc_aceInvoiceNumber_acenet#</TD>
                            <TD>#vc_shippingMethod#</TD>
                        	<TD>#ch_upsCode#</TD>

                            <TD>#sm_totalCost#</TD>
                            <TD>#vc_shippingPickupInfo#</TD>


                            <TD>#ch_orderNumber#</TD>
                            <TD>#vc_commentsStorePON#</TD>
                            <TD>#vc_logonID#</TD>

              <!--- new ---><TD>#DateFormat(dt_invoiceDate,"m/d/yy")#</TD>
              <!--- new ---><TD>#si_upsOrdNum#</TD>

                            <TD>#vc_aceInvoiceNumber_generated#</TD>
                        </TR>
    </CFOUTPUT>
</TABLE><!---
<CFDUMP VAR="#q_getAllInfo#" LABEL="SOA" EXPAND="No"> --->
<!---for check statement--->
<CFQUERY NAME="q_checkStatement" DATASOURCE="#application.bhsOrderInfo1#"<!--- CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#"--->>
        SELECT *
        FROM tb_statements
        WHERE purchaseOrderNum LIKE '%#Left(thisInvoiceNumber,10)#%'
        OR tonyComment LIKE '%#thisInvoiceNumber#%'

</CFQUERY>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
	<TR><TD CLASS=TDstatement TITLE="paymentDueDate">payDueDate</TD>
	<TD CLASS=TDstatement TITLE="processedDate">procDate</TD>
	<TD CLASS=TDstatement TITLE="purchaseOrderNum">po##</TD>
	<TD CLASS=TDstatement TITLE="tonyComment">tony</TD>
	<TD CLASS=TDstatement TITLE="invoiceNumber">invNumber</TD>
	<TD CLASS=TDstatement TITLE="aceDocNum">aceDocNum</TD>
	<TD CLASS=TDstatement TITLE="vendorNum">VN</TD>
	<TD CLASS=TDstatement TITLE="microIndexNum">MIM</TD>
	<TD CLASS=TDstatement TITLE="vendorNameOrDesc">vendorNameOrDesc</TD>
	<TD CLASS=TDstatement TITLE="asterisk">a</TD>
	<TD CLASS=TDstatement TITLE="j">j</TD>
	<TD CLASS=TDstatement TITLE="chargesAndCredits">+/-</TD>
	<TD CLASS=TDstatement TITLE="lineAmtPaid">LAP</TD>
	<TD CLASS=TDstatement TITLE="openAmt">OA</TD>
	<TD CLASS=TDstatement TITLE="comments">comn.</TD>
	<TD CLASS=TDstatement TITLE="o">o</TD>
	<TD CLASS=TDstatement TITLE="p">p</TD>
	<TD CLASS=TDstatement TITLE="q">q</TD>
	<TD CLASS=TDstatement TITLE="isBHS">isBHS</TD></TR>
<CFOUTPUT QUERY="q_checkStatement">
	<TR><TD CLASS=TDstatement>#DateFormat(paymentDueDate,'m/d/yy')#</TD>
	<TD CLASS=TDstatement>#DateFormat(processedDate,'m/d/yy')#</TD>
	<TD CLASS=TDstatement>#purchaseOrderNum#</TD>
	<TD CLASS=TDstatement>#tonyComment#</TD>
	<TD CLASS=TDstatement>#invoiceNumber#</TD>
	<TD CLASS=TDstatement>#aceDocNum#</TD>
	<TD CLASS=TDstatement>#vendorNum#</TD>
	<TD CLASS=TDstatement>#microIndexNum#</TD>
	<TD CLASS=TDstatement>#vendorNameOrDesc#</TD>
	<TD CLASS=TDstatement>#asterisk#</TD>
	<TD CLASS=TDstatement>#j#</TD>
	<TD CLASS=TDstatement ALIGN="right">#DecimalFormat(chargesAndCredits)#</TD>
	<TD CLASS=TDstatement ALIGN="right">#DecimalFormat(lineAmtPaid)#</TD>
	<TD CLASS=TDstatement ALIGN="right">#DecimalFormat(openAmt)#</TD>
	<TD CLASS=TDstatement>#comments#</TD>
	<TD CLASS=TDstatement>#o#</TD>
	<TD CLASS=TDstatement>#p#</TD>
	<TD CLASS=TDstatement>#q#</TD>
	<TD CLASS=TDstatement>#isBHS#</TD></TR>
</CFOUTPUT>
</TABLE>


<CFIF showInvestigate EQ true>
    <CFSET FORM.invoiceNumber = "#thisInvoiceNumber#">
    <CFINCLUDE TEMPLATE="admin_investigate.cfm">
</CFIF>
<CFIF showInvoiceTony EQ true>
    <CFSET FORM.invoiceNumber = "#thisInvoiceNumber#">
    <CFINCLUDE TEMPLATE="admin_invoiceTony.cfm">
</CFIF>

<CFOUTPUT>
<DIV ID="linksDiv" STYLE="position:absolute;visibility:hidden;left:0;top:0;background-color:aliceblue;border:1px solid gray;font-family:tahoma;font-size:11px;padding:3"
ONMOUSEOUT="this.style.visibility='hidden';"
ONMOUSEOVER="this.style.visibility='visible';">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="background-color:none">
    <TR>
        <TD STYLE="background-color:aliceblue">
            <A HREF="admin_orders_home.cfm" CLASS="linksInDiv" TARGET="frame_admin">home</A><BR>
            <B>search:</B><BR>
            <A HREF="admin_searchOrders.cfm" CLASS="linksInDiv" TARGET="frame_local">orders processed on acenet (SOAs)</A><BR>
            <A HREF="http://10.1.10.12/bhs/admin_searchCerberus.cfm" TARGET="frame_local" CLASS="linksInDiv">helpDesk</A><BR>
            <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm" TARGET="frame_local" CLASS="linksInDiv">bhs item</A><BR>
            <A HREF="http://sellercentral.amazon.com/gp/ezdpc-gui/inventory-status/status.html" TARGET="_blank" CLASS="linksInDiv">amz item</A><BR>
            <A CLASS="linksInDiv">bhs orders received<BR>
            <A HREF="http://www.buyhardwaresupplies.com/admin_investigate.cfm" TARGET="_blank" CLASS="linksInDiv">bhs orders received (by custID)</A><BR>
            <A HREF="https://sellercentral.amazon.com/gp/orders/search-orders.html" TARGET="_blank" CLASS="linksInDiv">amz orders received</A><BR>
            <A HREF="javascript:alert('use new method')" CLASS="linksInDiv">BHS order by email</A><BR>
<!--- <IMG SRC="http://www.fish.state.pa.us/images/new.gif" ALT="" BORDER="0" STYLE="position:relative;top:1">  ---><A HREF="http://buyhardwaresupplies.com/admin_searchOrdersEBAY.cfm?ebayBuyerEmail=" TARGET="_blank" CLASS="linksInDiv">ebay order by...</A><BR>
            <A HREF="https://business.paypal.com/mfportal/PortalApp/AdvancedSearch" TARGET="_blank" CLASS="linksInDiv">ebay order in paypal</A>
            <HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">

            <!---
            <A HREF="https://secure.amazon.com/exec/panama/seller-admin/manual-reports/manual-report-generate/" TARGET="frame_local" CLASS="linksInDiv">amz2_generate</A><BR>
            <A HREF="http://s1.amazon.com/exec/varzea/subst/your-account/seller-account-payments.html" TARGET="frame_local" CLASS="linksInDiv">amz1_download</A><BR>
            <A HREF="https://secure.amazon.com/exec/panama/seller-admin/manual-reports/manual-report-pickup" TARGET="frame_local" CLASS="linksInDiv">amz2_download</A><BR>
            <A HREF="T:\buyHardwareSupplies\marketing\amazon" TARGET="frame_local" CLASS="linksInDiv">local</A><BR>
            <A HREF="ftp://profit11:7432tt@66.236.176.163:7432/inetpub/wwwroot/buyHardwareSupplies/marketing/amazon/" TARGET="frame_ftp" CLASS="linksInDiv">ftp</A><BR>
            <A HREF="admin_loadAmazon.cfm" TARGET="frame_local" CLASS="linksInDiv">load amz</A><BR>
            <A HREF="javascript:void(0)" TARGET="frame_local" CLASS="linksInDiv" STYLE="color:gray">load amz SC</A><BR> --->

            bhs:&nbsp;&nbsp;
            <A HREF="admin_ordersList_FIX.cfm?filter=openOnly&daysBack=90" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load bhs Open Orders list">OO</A>&nbsp;
            <A HREF="admin_ordersList_FIX.cfm?filter=actionNeeded&daysBack=90" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load bhs Action Needed">AN</A>&nbsp;
            <A HREF="admin_ordersList_FIX.cfm?filter=checkTransit&daysBack=30" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load bhs Check Transit">CT</A>&nbsp;
            <A HREF="admin_ordersList_FIX.cfm?filter=doClaim&daysBack=365" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load bhs Do Claim">DC</A><!--- &nbsp;
            <A HREF="admin_ordersList_FIX.cfm?filter=last100" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load bhs last 100">100</A>&nbsp; --->


            <BR>

            amz:&nbsp;&nbsp;
            <A HREF="admin_ordersList2_amz.cfm" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Open Orders">OO</A>&nbsp;
            <A HREF="admin_ordersList2_amz.cfm?filter=actionNeeded" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Action Needed">AN</A>&nbsp;
            <A HREF="admin_ordersList2_amz.cfm?filter=checkTransit" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Check Transit">CT</A>&nbsp;
            <A HREF="admin_ordersList2_amz.cfm?filter=doClaim" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Do Claim">DC</A><BR>
            <A HREF="admin_ordersList_ebay.cfm?filter=openOnly&daysBack=90" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">load EBAY "open only" list</A><BR>
            <A HREF="admin_ordersList_ebay.cfm?filter=actionNeeded&daysBack=90" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">action needed EBAY</A><BR>
            <A HREF="admin_ordersList.cfm?filter=openOnly&expeditedOnly=yes" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">load "expedited only" list</A><BR>

            <A HREF="http://buyhardwaresupplies.com/admin_ordersList_csBHS_temp.cfm" TARGET="frame_list" STYLE="color:gray" CLASS="linksInDiv">check statment BHS</A><BR>
            <A HREF="admin_ordersList.cfm?filter=checkStatement&daysBack=90" TARGET="frame_list" STYLE="color:gray" CLASS="linksInDiv">check statment AMZ</A><BR>
            <A HREF="admin_ordersList_ebay.cfm?filter=checkStatement&daysBack=90" TARGET="frame_list" STYLE="color:gray" CLASS="linksInDiv">check statment EBAY</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            <A HREF="javascript:openAcenet1()" CLASS="linksInDiv">acenet (auto)</A><BR>
            <A HREF="javascript:openAcenet2()" CLASS="linksInDiv">acenet (ww1)</A><BR>
            <A HREF="javascript:openAcenet3()" CLASS="linksInDiv">acenet (ww2)</A><BR>
            <A HREF="javascript:openZIP()" CLASS="linksInDiv">confirm city/zip</A> <A HREF="javascript:openUSPStrack()" CLASS="linksInDiv">track USPS</A><BR>
            <A HREF="https://www.ups.com/myWorkspace/home" TARGET="_blank" CLASS="linksInDiv">ups</A><BR>
            <A HREF="https://www.con-way.com/webapp/manifestrpts_p_app/Tracking/TrackingRS.jsp?PRO=" CLASS="linksInDiv" TARGET="_blank">track by PRO ##</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            <B>refunds/charges:</B><BR>
            <A HREF="admin_helpDesk.html" CLASS="linksInDiv" TARGET="_blank">open helpDesk</A><BR>
                <CFIF bhs>
                    <A HREF="javascript:openAuthNet();alert('password is Baby61015')" CLASS="linksInDiv">authorizenet</A><BR>
                    <A HREF="?showInvoiceTony=true&thisInvoiceNumber=#thisInvoiceNumber#" CLASS="linksInDiv">invoiceTony</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
                <CFELSE><!---
                    <A HREF="http://www.amazon.com/gp/seller-account/orders/orderDetails.html/?orderID=<CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT>" TARGET="frame_local" CLASS="linksInDiv">amz refund</A><BR> --->
                    <A HREF="https://sellercentral.amazon.com/gp/orders-v2/details?orderID=<CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT>" TARGET="win_cancelRefundShipconfirm" CLASS="linksInDiv" STYLE="color:black">amz cancel/refund/shipConfirm</A><!---  (tbilbao@gmail.com/j7432tt) ---><BR>
                </CFIF>
            <A HREF="https://vimas.cynergydata.com/corporatesite/login.asp" onclick="alert('3899000000160588/141223Tony')" TARGET="_blank" CLASS="linksInDiv">chargebacks live</A><BR>
            <A HREF="https://docs.google.com/a/buyhardwaresupplies.com/spreadsheet/ccc?key=0AnAj_-V9xk5TdGpod1hHZVl0dFFuXzBrbHpnUHlJUWc" TARGET="_blank" CLASS="linksInDiv">chargebacks spreadsheet</A><BR>
            <HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            <A HREF="admin_getAllInfo.cfm" TARGET="frame_local" CLASS="linksInDiv">all info</A><BR>
            <A HREF="admin_noUPStrackingnumber.cfm" TARGET="frame_local" CLASS="linksInDiv">no ups</A><BR>
            <A HREF="https://sellercentral.amazon.com/gp/orders-v2/list?ie=UTF8&itemsPerPage=100&showCancelled=0&preCalculatedOrderCount=26&searchType=0&currentPage=1&isDebug=&statusFilter=ItemsToShip&searchFulfillers=mfn&preSelectedRange=30&exactDateEnd=1%2F14%2F09&searchKeyword=&searchDateOption=preSelected&exactDateBegin=12%2F14%2F08&isSearch=1&sortBy=OrderDateAscending&showPending=0" CLASS="linksInDiv" TARGET="win_lateOrders">late orders in SC</A><BR>
            <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessing.cfm" TARGET="_blank" CLASS="linksInDiv">CW</A>
            <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessingNW.cfm" TARGET="_blank" CLASS="linksInDiv">NW</A>
            <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessingNW.cfm?verifyInfo" TARGET="_blank" CLASS="linksInDiv" TITLE="Old Images">VI</A>
            <A HREF="http://www.buyhardwaresupplies.com/admin_insertCanceledNew.cfm" TARGET="_blank" CLASS="linksInDiv">CN ins</A><BR>
            <A HREF="admin_loadSpecialOrderListing_mam.cfm" TARGET="frame_local" CLASS="linksInDiv">SOL</A><BR>
            <HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            <A HREF="admin_upsTnRequest.cfm?thisInvoiceNumber=#thisInvoiceNumber#" TARGET="frame_local" CLASS="linksInDiv">email detail</A><BR>
            <A HREF="admin_rscContacts.cfm" TARGET="frame_local" CLASS="linksInDiv">RSC contacts</A>
            <A HREF="https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/1uX-5OMTuLoIL3r1PQQgvoUT7vWv0TPYVThMCXqUzQV8" TARGET="_blank" CLASS="linksInDiv">docs</A><BR>
            <A CLASS="linksInDiv" TARGET="_blank" HREF="<!--- http://10.1.10.12/bhs/RSCs.mht --->http://dev2.acehardware-vendors.com/Departments/EDI/impguide/RSCLocations.asp">RSC snailMail</A>
        </TD>
        <TD VALIGN="top" STYLE="background-color:aliceblue">
<B>email templates:</B><BR>
<CFIF thisUser NEQ "tony">
    <CFSET signature="">
<!---     <CFSET signature="%2C%20%0D%0ASammie Arrann%0D%0A___________________________________%0D%0ABuyHardwareSupplies.com%20Staff%0D%0Aservice@BuyHardwareSupplies.com%0D%0Ahttp%3A//www.BuyHardwareSupplies.com%0D%0A"> --->
<CFELSE>
    <CFSET signature="%2C%20%0D%0AElizabeth Reardon%0D%0A___________________________________%0D%0ABuyHardwareSupplies.com%20Staff%0D%0Aservice@BuyHardwareSupplies.com%0D%0Ahttp%3A//www.BuyHardwareSupplies.com%0D%0A">
</CFIF>

<CFIF bhs>
(1)<!---cust canc bhs void --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(1) cust canc, bhs void
&instructions=Void the transaction first. (If you can't void and need to do a refund, use the  %22cust canc bhs refund%22 template instead.)
&emailContent_toEmail=#vc_email#
&emailContent_subject=Order Canceled, #thisInvoiceNumber#
&emailContent_body=Hello%20Mxxxxxxxxxxxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0ANo%20problem.%20%20I%27ve%20canceled%20your%20order%20and%20voided%20the%20transaction.%20You%20will%20not%20see%20a%20charge%20on%20your%20credit%20card%20statement.%0D%0A%0D%0AHave a good one
&signature=#signature#
">cust canc, bhs void</A><BR>

(2)<!---cust canc, bhs refund--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(2) cust canc, bhs refund
&instructions=Try to void the transaction first. If you CAN void it, use the %22cust canc bhs void%22 template instead.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Order Canceled, #thisInvoiceNumber#
&emailContent_body=Hello%20Mxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0ANo%20problem.%20I%27ve%20canceled%20your%20order%20and%20issued%20you%20a%20full%20refund%20in%20the%20amount%20of%20$#DecimalFormat(cust_totalPaid)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AHave a good one
&signature=#signature#
">cust canc, bhs refund</A><BR>

(3)<!---discontinued, bhs void --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(3) discontinued bhs void
&instructions=Void the transaction first.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxx%20been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%20have%20voided%20the%20transaction.%20You%20will%20not%20see%20a%20charge%20on%20your%20credit%20card%20statement.  (I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.)%0D%0A%0D%0AHowever, if you're interested, we do have these similar items in stock:%0D%0A%0D%0Ahttp://buyhardwaresuppxxxxxxxxxxxxxx%0D%0A%0D%0AI hope there's one that suits your needs.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued bhs void</A><BR>

(4)<!---discontinued, bhs refund  --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(4) discontinued bhs refund
&instructions=Try to void the transaction first. If you CAN void it, use the %22cust canc bhs void%22 template instead.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxxxxxxxxxx been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%27ve%20issued%20you%20a%20full%20refund%20in%20the%20amount%20of%20%24#DecimalFormat(cust_totalPaid)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AI%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued bhs refund</A><BR>

(5)<!---discontinued, bhs refund delayed --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(5) discontinued bhs refund delayed
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxxxxx been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses. I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.%0D%0A%0D%0AMay we send you XXXXXXXXXXXX instead?:%0D%0A%0D%0Ahttp://buyhardwaresupplxxxxxxxxxx%0D%0A%0D%0AIf not, I will issue you a full refund right away.  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued, bhs refund delayed</A><BR>

(6)<!---wants to return--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(6) wants to return
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Returning%20Order%20#thisInvoiceNumber#
&emailContent_body=Hello%20Mxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AYou may%20ship%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20to%3A%0D%0A%0D%0ABUY HARDWARE SUPPLIES%0D%0ARAN%3A%20B#Mid(thisInvoiceNumber,5,4)#QQR%0D%0A700%20OPA%20LOCKA%20BLVD%0D%0AOPA%20LOCKA%20FL%2033054%0D%0A%0D%0AWe%20will%20issue%20you%20a%20refund for the cost of the merchandise (shipping costs are not refunded) within 10 business days from the day your return is received.%0D%0A%0D%0AAlternately, would you consider keeping your order if we issued a $xxxxxx refund? (Perhaps you can find another use for it? or give it to a friend?)  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">wants to return</A><BR>

(7)<!---return received--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(7) return received, bhs refund
&instructions=Issue refund first. Then label item and enter into returnedItems.xls.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Refund%20for%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxxx.%20#titleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AWe%20received%20your%20return.%20%20I%27ve%20issued%20you%20a refund%20in%20the%20amount%20of%20%24#DecimalFormat(cust_totalPaidWithoutShipping)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AHave%20a%20good%20one
&signature=#signature#
">return received, bhs refund</A><BR>



(8)<!---poBox--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(8) po box
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Need%20address%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxx.%20#titleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AAs%20stated%20under%20%22Shipping%20Info%22%20on%20the%20page%20where%20you%20placed%20your%20order%2C%20we%20cannot%20ship%20to%20P.O.%20Boxes.%20Please%20reply%20with%20a%20street%20address%20and%20we%20will%20get%20your%20order%20out%20to%20you%20right%20away.%20%0D%0A%0D%0AThank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">po box</A><BR>

<CFELSE>

(1)<!---cust canc, amz cancel--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(1) cust canc, amz cancel
&instructions=steps: do ticket, do cancel, check boxes, save
&emailContent_toEmail=#vc_email#
&emailContent_subject=Order Canceled #thisInvoiceNumber#
&emailContent_body=No problem.  I have instructed Amazon to cancel your order (#thisInvoiceNumber#). You will not be charged for this transaction.  Amazon will send you a confirmation shortly.%0D%0A%0D%0AHave a good one,
&signature=#signature#
">cust canc, amz cancel</A><BR>

<SPAN CLASS="linksInDiv" STYLE="color:gray">
(2) cust canc, amz refund</SPAN><BR>


(3)<!---discontinued, amz cancel --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(3) discontinued, amz cancel
&instructions=do  cancel first.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear #SpanExcluding(titleCase(vc_b_nameFirst)," ")#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(RTrim(SpanExcluding(vc_header1,"[")))##URLEncodedFormat(RTrim(SpanExcluding(vc_header2,"[")))#%22%20you%20ordered%20from%20us%20through%20Amazon%20has%20been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I have instructed Amazon to cancel your order (#thisInvoiceNumber#). You will not be charged for this transaction.  Amazon will send you a confirmation shortly. (I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20the%20website%20in%20time.)%0D%0A%0D%0AHowever, if you're interested, we do have these similar items in stock:%0D%0A%0D%0Ahttp://buyhardwaresupplies.com......%0D%0A%0D%0AI hope there's one that suits your needs.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued, amz cancel</A><BR>

<SPAN CLASS="linksInDiv" STYLE="color:gray">
(4) discontinued, amz refund</SPAN><BR>

<SPAN CLASS="linksInDiv" STYLE="color:gray">
(5) discontinued, amz refund delayed</SPAN><BR>

(6)<!---wants to return --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(6) wants to return
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Returning%20Order%20#thisInvoiceNumber#
&emailContent_body=Hello%20#SpanExcluding(titleCase(vc_b_nameFirst)," ")#%2C%20%0D%0A%0D%0AYou may%20ship%20the%20%22#URLEncodedFormat(vc_header1)##RTrim(SpanExcluding(vc_header2,"["))#%22%20to%3A%0D%0A%0D%0ABUY HARDWARE SUPPLIES%0D%0AA#Mid(thisInvoiceNumber,5,6)#QQR%0D%0A700%20OPA%20LOCKA%20BLVD%0D%0AOPA%20LOCKA%20FL%2033054%0D%0A%0D%0AWe%20will%20issue%20you%20a%20refund for the cost of the merchandise (shipping costs are not refunded) within 10 business days from the day your return is received.%0D%0A%0D%0AAlternately, would you consider keeping your order if we issued a $xxxxxx refund? (Perhaps you can find another use for it? or give it to a friend?)  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">wants to return</A><BR>

(7)<!---returned, amz refund --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(7) return received, amz refund
&instructions=Issue refund first, then confirm amount refunded matches amount in email.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Refund%20for%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20#SpanExcluding(titleCase(vc_b_nameFirst)," ")#%2C%20%0D%0A%0D%0AWe%20received%20your%20return.%20%20I%27ve%20instructed Amazon to issue%20you%20a%20refund%20in%20the%20amount%20of%20#DollarFormat(cust_totalPaidWithoutShipping)#.%20You%20will%20receive%20a%20confirmation%20from%20them%20shortly.%0D%0A%0D%0AHave%20a%20good%20one
&signature=#signature#
">return received, amz refund</A><BR>




(8)<!---poBox--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(8) po box
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Need%20address%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=re%3A%20%22#URLEncodedFormat(vc_header1)##URLEncodedFormat(RTrim(SpanExcluding(vc_header2,"[")))#%22%20%0D%0A%0D%0ADear%20#SpanExcluding(titleCase(vc_b_nameFirst)," ")#%2C%20%0D%0A%0D%0AAs%20stated%20%20under%20%22Comments%22%20on%20the%20page%20where%20you%20placed%20your%20order%2C%20we%20cannot%20ship%20to%20P.O.%20Boxes.%20Please%20reply%20with%20a%20street%20address%20and%20we%20will%20get%20your%20order%20out%20to%20you%20right%20away.%20%0D%0A%0D%0AThank%20you%21%0D%0A%0D%0ASincerely
&signature=#signature#
">po box</A><BR>

</CFIF>

(9)<!---phone number?--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(9) phone number
&instructions=
&emailContent_toEmail=
&emailContent_subject=
&emailContent_body=Hi,%0D%0A%0D%0AWe currently don't have a customer service phone number but I'd be happy to reply promptly to any questions you may have.%0D%0A%0D%0ASincerely
&signature=#signature#
">phone number</A><BR>

(10)<!---tracking info--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(10) tracking info
&instructions=<CFIF Trim(q_getAllInfo.ch_upsTrackingN) IS ""><B STYLE=font-size:10px>There's no t%23!</B> %20Enter it in %22no ups%22 first.<CFELSE>Confirm t%23 if more than one exists.</CFIF>
&emailContent_toEmail=#vc_email#
&emailContent_subject=Tracking%20info, #thisInvoiceNumber#
&emailContent_body=Sure%20thing.%20%20Please%20click%20here%20to%20track%20your%20order%3A%0D%0A%0D%0Ahttp%3A%2F%2Fwwwapps.ups.com%2FWebTracking%2Ftrack%3Ftrack%3Dyes%26trackNums%3D#q_getAllInfo2.ch_upsTrackingN#%0D%0A%0D%0AYou%20can%20also%20use%20the%20following%20information%20if you need to call UPS or if%20the%20above%20link%20does%20not%20work%3A%0D%0A%0D%0Ahttp%3A//www.ups.com/index.html%0D%0ATracking %23%3A #q_getAllInfo2.ch_upsTrackingN#%0D%0A1.800.742.5877%0D%0A%0D%0AThank%20you%20for%20your%20business!%0D%0A%0D%0A
&signature=#signature#
">tracking info</A><BR>


<A CLASS="linksInDiv" TARGET="_blank" HREF="https://docs.google.com/a/buyhardwaresupplies.com/Doc?docid=0AXAj_-V9xk5TZGM4cnR3NXhfNTYzZDVkbm16ZjU&hl=en">more...</A>
<BR><BR><BR><BR><BR><BR><BR><BR><!---
<A CLASS="linksInDiv" TARGET="_blank" HREF="file://spring07a/ConS07a/T/buyHardwareSupplies/employees/employeeFolders/sharedFiles/tasks.html">tasks(local)</A>
<A CLASS="linksInDiv" TARGET="_blank" HREF="http://162.255.137.100/sharedFiles/tasks.html">tasks</A>--->
<A CLASS="linksInDiv" TARGET="_blank" HREF="https://docs.google.com/a/buyhardwaresupplies.com/Doc?docid=0AXAj_-V9xk5TZGM4cnR3NXhfNTY3ZzhycWM0ZDg&hl=en">tasks</A>
<br /><br />
<A HREF="http://goo.gl/2r9EDe" TARGET="_blank">RSC map</A>



    </TD>
</TR></TABLE>
</DIV>
</CFOUTPUT>
</BODY>
