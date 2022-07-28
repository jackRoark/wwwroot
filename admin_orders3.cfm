<!--- ==========================================================================

Template:           admin_orders.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwaresupplies.com 
Date:               3/26/2004 

Description:        main order processing page 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF CGI.REMOTE_ADDR NEQ application.IP_2528massAve AND CGI.REMOTE_ADDR NEQ "192.168.1.70">
    <CFLOCATION URL="http://www.buyhardwaresupplies.com?ao" ADDTOKEN="No">
</CFIF>

<CFIF IsDefined("FORM.newOrderNumber")>
    <CFSET newURL = "http://www.buyhardwaresupplies.com/admin_orders.cfm?thisInvoiceNumber=" & Trim(FORM.newOrderNumber)>
    <CFLOCATION URL="#newURL#" ADDTOKEN="No">
</CFIF>

<CFINCLUDE TEMPLATE="admin_orders3.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFINCLUDE TEMPLATE="udf_makeTitleCase.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFPARAM NAME="URL.thisInvoiceNumber" DEFAULT="50001130">
<CFPARAM NAME="bhs" DEFAULT="true">
<CFPARAM NAME="URL.showInvestigate" DEFAULT="false" TYPE="boolean">
<CFPARAM NAME="URL.showInvoiceTony" DEFAULT="false" TYPE="boolean">
<CFPARAM NAME="grandTotalPaid" DEFAULT="0">

<CFIF Len(thisInvoiceNumber) EQ 8>
    <CFSET bhs = true>
    <!---B H S--->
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
            	vc_phone        = #q_invoiceInstance.vc_phone#;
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
    
<CFELSEIF Left(thisInvoiceNumber,4) IS "058-">
    <CFSET bhs = false>
    <!---A M Z--->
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

<!--- seller central --->    
<CFELSE>
    <CFSET bhs = false>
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
            	vc_phone        = "#vc_PhoneNumber#";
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
                scDate_USA = ReplaceList(scDate_ISO, "T,-07:00,-08:00",  " ");
                scDate_EST = DateAdd("H",  -timeZoneAugend, scDate_USA);
                dt_order        = #scDate_EST#;
                shipSpeed       = Iif(vc_FulfillmentServiceLevel IS "Expedited",  DE("<SPAN STYLE=font-weight:bold;color:red>expidited</SPAN>"),  DE("standard"));
        </CFSCRIPT>
    </CFOUTPUT>
</CFIF>

<!---
<CFIF q_singleStuff.RecordCount EQ 0>
    <CFABORT SHOWERROR="The large query (tb_customers, tb_invoices, tb_payments, tb_orders) returned nothing.--Tony">
</CFIF>--->





<!---BHS and AMZ--->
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
.address{width:200;font-family:tahoma;font-size:11px;border:1px solid darkgreen}
.addressCells{padding:0px}
.addressHeaders{;white-space:nowrap;text-align:right;font-size:10px}
.notes{width:375;height:90;font-family:verdana;font-size:10px}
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
function openAcenet1(){
    window.open('http://ww1.acehardware-acenet.com','windowNameRightTop',                                                   'width=720,height=700,screenX=560,screenY=-8,  top=-8,  left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
function openAcenet2(){
    window.open('http://ww2.acehardware-acenet.com','windowNameRightBottom',                                                'width=790,height=510,screenX=500,screenY=500,top=500,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
function openZIP(){
    window.open('http://zip4.usps.com/zip4/welcome.jsp','windowName_ZIP',                                                   'width=690,height=600,screenX=560,screenY=300,top=300,left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
    //windowName_ZIP.focus();
}
function openAuthNet(){
    window.open('https://account2.authorize.net/ui/themes/anet/merch.app?page=search&sub=batchlist','windowName_authnet',   'width=720,height=960,screenX=560,screenY=0,  top=0,  left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
}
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
        <INPUT TYPE="Text" NAME="newOrderNumber" VALUE="lookup invoice" STYLE="font-family:verdana;font-size:9px;width:140;border:0px;background-color:beige" ONCLICK="this.value=''"></TD>
    </FORM>
	<TD WIDTH="1%" NOWRAP>
        #DateFormat(dt_order, "mm/dd/yy")# &nbsp;&nbsp; #TimeFormat(dt_order)#<!--- <BR>ISO:#scDate_ISO#<BR>est:#scDate_EST# ---></TD>
<FORM NAME="form_all" ACTION="" METHOD="post">
	<TD WIDTH="1%">
        <INPUT TYPE="text" NAME="orderNumber" ID="orderNumber" VALUE="#thisInvoiceNumber#" READONLY CLASS="orderNumber" onClick="copyToClipBoard(this)"></TD>
</TR>
</TABLE>

</CFOUTPUT>
<CFIF q_singleStuff.RecordCount NEQ 0>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
    <TR>
        <TD VALIGN="top" WIDTH="1%"></TD>
        <TD WIDTH="99%">
            <TABLE CELLPADDING="0" CELLSPACING="1">
                <CFSET runningTotal_cost = 0>
                <CFSET runningTotal_line = 0>
                <CFIF bhs>
                    <CFOUTPUT QUERY="q_singleStuff" GROUP="pk_line_id">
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
                            <TD WIDTH="95%" ROWSPAN="2" CLASS="bottomRow" STYLE="color:gray">#q_singleStuff.CurrentRow#</TD>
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
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" onClick="selectThis(this);rememberToSave()" TABINDEX="1">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A></TD>
                        	<TD WIDTH="1%" ALIGN="right" CLASS="bottomRow">
                                <CFSET costDB_total = in_quantity * cost.acenet>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD WIDTH="1%" CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>	
                        </TR>
                        <CFSET runningTotal_cost = runningTotal_cost + costDB_total>
                        <CFSET runningTotal_line = runningTotal_line + 1>
                        <!--- for jessica check 1--->
                        <INPUT TYPE="hidden" NAME="hidden_runningTotal_cost" VALUE="#runningTotal_cost#">
                        <INPUT TYPE="hidden" NAME="hidden_runningTotal_line" VALUE="#runningTotal_line#">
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
                                <!--- also for jessica check 2--->
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave()" TABINDEX="3"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               </TD>	
                            <TD><CFSET grandTotalPaid = re_items_amount_total + re_shipping_total + re_tax_total>
                               <B>#DecimalFormat(grandTotalPaid)#</B></TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD><!--- 
                            <TD ALIGN="right" STYLE="color:blue">
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 2.00) + sm_shipping>
                                <B>#DecimalFormat(bhsTotal)#</B></TD> --->
                            <TD ALIGN="right" STYLE="color:blue">
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 2.00) + sm_shipping>
                                <INPUT TYPE="text"   NAME="text_grandTotalAcenet"    VALUE="<CFIF q_orderDetails.b_orderPlaced EQ 1>#DecimalFormat(bhsTotal)#</CFIF>" CLASS="cost" STYLE="font-weight:bold" onClick="selectThis(this);rememberToSave()" TABINDEX="4"><BR>
                                </TD>
                            </TD>
                            <TD ALIGN="center">
                                <CFSET profit = grandTotalPaid - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B></TD>
                        </TR>
                    </CFOUTPUT>
                <CFELSEIF Left(thisInvoiceNumber,4) IS "058-"><!---if amz--->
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
                                <A HREF="http://www.amazon.com/gp/seller-account/inventory/list-inventory.html/?isSearch=1&skuSearchTerm=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editAMZ</A>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.amazon.com/exec/obidos/tg/stores/offering/list/-/#q_ASIN.vc_productID#/";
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
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" TABINDEX="1" onClick="selectThis(this);rememberToSave()">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'">u</A></TD>
                        	<TD ALIGN="right" CLASS="bottomRow">
                                <CFSET costDB_total = in_quantity * cost.acenet>
                                #DecimalFormat(costDB_total)#</TD>
                        	<TD CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(vc_sku)#" VALUE="#Trim(vc_sku)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>	
                        </TR>
                        <INPUT TYPE="hidden" NAME="hidden_runningTotal_cost" VALUE="#DecimalFormat(costDB_total)#">
                        <INPUT TYPE="hidden" NAME="hidden_runningTotal_line" VALUE="1">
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
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave()" TABINDEX="2"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               </TD>	
                            <TD><!---"sm_price * in_quantity + sm_shippingFee * in_quantity" is the same as sm_amountDueSeller--->
                                <CFSET re_amount_total = sm_price * in_quantity + sm_shippingFee * in_quantity + q_singleStuff.sm_commission>
                                <CFSET refundAmount = re_amount_total - q_singleStuff.sm_commission><!---
                                <CFSET refundAmount = sm_price>--->
                               <B>#re_amount_total#</B></TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD ALIGN="right" STYLE="color:blue">
                                <CFSET bhsTotal = costDB_total + 2.00 + sm_shipping>
                                <INPUT TYPE="text"   NAME="text_grandTotalAcenet"    VALUE="<CFIF q_orderDetails.b_orderPlaced EQ 1>#DecimalFormat(bhsTotal)#</CFIF>" CLASS="cost" STYLE="font-weight:bold" onClick="selectThis(this);rememberToSave()" TABINDEX="4"><BR>
                                </TD>
                            <TD ALIGN="center">
                                <CFSET profit = re_amount_total - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B></TD>
                        </TR>
                    </CFOUTPUT>
                <!--- seller central --->
                <CFELSE>
                    <CFQUERY NAME="q_scItems" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT *
                        FROM tb_sellerCentralOrderLines
                        WHERE fk_orderID = '#q_singleStuff.pk_sellerCentralOrderID#'                        
                    </CFQUERY>                    
                    <CFSET runningTotal_cost = 0>
                    <CFSET runningTotal_retail = 0>
                    <CFSET runningTotal_shipping = 0>
                    <CFSET runningTotal_commission = 0>
                    <CFSET runningTotal_line = 0>
                    <CFOUTPUT QUERY="q_scItems">
                        <!---for loading competition--->
                        <CFQUERY NAME="q_ASIN" DATASOURCE="#application.bhsOrderInfo1#" CACHEDWITHIN="#CreateTimeSpan(0, 0, 0, 0)#">
                            SELECT asin AS vc_productID
                            FROM  tb_sellerCentral_live         
                            WHERE sku =  #vc_SKU#
                        </CFQUERY>
                        <!---will need each costDB and costAcenet--->
                        <CFSET cost = getCost(vc_SKU)>
                        <!---for updating cost when OM > 1 and RSC Fill Quantity--->
                        <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                            SELECT dom_qty
                            FROM tb_detail
                            WHERE stk_num = #vc_SKU#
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
                                <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#vc_SKU#" TARGET="_blank" TITLE="#vc_Title# (click to view on bhs live)">#Left(vc_Title,50)#</A>
                                <A HREF="http://catalog.amazon.com/abis/edit/DisplayLanding?sku=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editAMZ</A>
                                <CFIF q_scItems.RecordCount GT 1>
                                    <A HREF="http://www.amazon.com/exec/obidos/tg/stores/offering/list/-/#q_ASIN.vc_productID#/" TARGET="frame_local"STYLE="font-size:10px;color:navy">c</A>
                                </CFIF>
                                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_sku#" TARGET="frame_local"STYLE="font-size:10px;color:navy">editBHS</A>
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
                                        top.frame_local.location.href = "http://www.amazon.com/exec/obidos/tg/stores/offering/list/-/#q_ASIN.vc_productID#/";
                                    </SCRIPT>
                                </CFIF></TD>	
                        </TR>
                        <TR>
                        	<TD CLASS="bottomRow">
                                <CFSET lineEach = sm_Principal / in_Quantity>
                                #DecimalFormat(lineEach)#</TD>	
                        	<TD CLASS="bottomRow">
                                #DecimalFormat(sm_Principal)#</TD>	
                        	<TD NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                #cost.DB#</TD>	
                        	<TD NOWRAP CLASS="bottomRow">
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_sku)#" VALUE="#cost.acenet#" CLASS="cost" TABINDEX="1" onClick="selectThis(this);rememberToSave()">
                                <A HREF="javascript:updateCost('#Trim(vc_sku)#','text_cost#Trim(vc_sku)#','#Trim(q_om.dom_qty)#')" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'">u</A></TD>
                        	<TD ALIGN="right" CLASS="bottomRow">
                                <CFSET costDB_total = in_quantity * cost.acenet>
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
                    </CFOUTPUT>
                    <CFOUTPUT>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                                <CFSET totalToSeller = runningTotal_retail + runningTotal_shipping + runningTotal_commission>
                                #runningTotal_retail#&nbsp;&nbsp; #runningTotal_shipping# &nbsp;&nbsp;#runningTotal_commission# = <SPAN STYLE="color:663300;font-weight:bold">#totalToSeller#</SPAN></TD>	
                            <TD>
                               #runningTotal_shipping#</TD>
                            <TD>
                                </TD>
                            <TD>
                                </TD>
                            <TD>
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" VALUE="#DecimalFormat(q_orderDetails.sm_shipping)#" CLASS="cost" onClick="selectThis(this);rememberToSave()" TABINDEX="2"></TD>
                            <TD>
                                </TD>
                        </TR>
                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               </TD>	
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
                            <TD ALIGN="right" STYLE="color:blue">
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 2.00) + sm_shipping>
                                <B>#DecimalFormat(bhsTotal)#</B></TD>
                            <TD ALIGN="center">
                                <CFSET profit = totalToSeller - bhsTotal>
                                <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B></TD>
                        </TR>
                    </CFOUTPUT>
                </CFIF>
            </TABLE>
        </TD>	
    </TR>
</TABLE>
            
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
    <TR>
    	<TD WIDTH="97%" VALIGN="top"></TD>
        <TD></TD>
        <TD NOWRAP VALIGN="top">
            #vc_firstName#	#vc_lastName#<BR>
            #vc_phone#<BR><!---
            <CFIF vc_fax NEQ "">
                #vc_fax# (fax)	<BR>
            </CFIF>--->
            <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="#vc_email#" STYLE="border:0px;font-size:10px;padding:0px;width:120"><BR><BR>
            <SPAN STYLE="color:gray">
            #vc_b_nameFirst# #vc_b_nameLast#<BR>
            <CFIF vc_b_company NEQ "">
            #vc_b_company#<BR>
            </CFIF>
            #vc_b_address1#<BR>
            <CFIF vc_b_address2 NEQ "">
            #vc_b_address2#<BR>
            </CFIF>
            #vc_b_city#, #vc_b_state#&nbsp;&nbsp;&nbsp;#vc_b_zipcode#</SPAN><BR>
            #shipSpeed#</TD>
    	<TD WIDTH="1%">
        <CFIF vc_s_company IS ''>
            <CFSET thisCustomerName = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)>
            <CFSET thisAttentionTo = "">
        <CFELSE>
            <CFSET thisCustomerName = UCase(vc_s_company)>
            <CFSET thisAttentionTo = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)>
        </CFIF>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                <TR>                
                    <TD CLASS="addressHeaders">Customer Name:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="company" ID="company" VALUE="#thisCustomerName#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
                </TR>
                <TR>
                    <TD CLASS="addressHeaders">Attention To:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="name" ID="name" VALUE="#thisAttentionTo#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
                </TR>
                <TR>                
                    <TD CLASS="addressHeaders">Address 1:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="address1" ID="address1" VALUE="#UCase(vc_s_address1)#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
                </TR>
                <CFIF bhs AND vc_s_address2 EQ "">
                    <TR>                
                        <CFSET phone_formated = "(" & Mid(vc_phone,  1,  3) & ") " & Mid(vc_phone,  5,  8) >
                        <TD CLASS="addressHeaders">Phone:</TD>
                        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="phone" ID="phone" VALUE="#phone_formated#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
                    </TR>
                <CFELSE>
                    <TR>                
                        <TD CLASS="addressHeaders">Address 2:</TD>
                        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="address2" ID="address2" VALUE="#UCase(vc_s_address2)#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
                    </TR>
                </CFIF>
                <TR>                
                    <TD CLASS="addressHeaders">City:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="city" ID="city" VALUE="#UCase(Replace(vc_s_city,".","","all"))#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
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
                <CFIF bhs AND vc_s_address2 NEQ "">
                <TR>                
                    <CFSET phone_formated = "(" & Mid(vc_phone,  1,  3) & ") " & Mid(vc_phone,  5,  8) >
                    <TD CLASS="addressHeaders">Phone:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="phone" ID="phone" VALUE="#phone_formated#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
                </TR>
                </CFIF>
            </TABLE></TD>
    </TR>
    </TABLE>
</CFOUTPUT>


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <TD>
            <IFRAME SRC="http://192.168.1.51/bhs/admin_cerberusTicket.cfm?email=<CFOUTPUT>#vc_email#</CFOUTPUT>" TITLE="The Famous Recipe" WIDTH="275" HEIGHT="12" FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME></TD>
    	<TD>
    <CFIF bhs>
        <CFOUTPUT QUERY="q_invoiceInstance">
            <A HREF="#vc_referer#" TARGET="_blank" STYLE="font-size:10px;color:gray" TITLE="#vc_referer#">#Left(vc_referer,29)#</A></TD>	
        </CFOUTPUT>
</CFIF>
    </TR>
           <!---
    <CFIF bhs>
        <CFOUTPUT QUERY="q_invoiceInstance">
            <TR>
            	<TD>
                    <SPAN ID="`" STYLE="color:olive">r. </SPAN><A HREF="#vc_referer#" TARGET="_blank">#vc_referer#</A>
                    <SPAN STYLE="color:olive">u.a. </SPAN><SPAN STYLE="color:red">#vc_specialinstructions#</SPAN>
                    <SPAN STYLE="color:olive">p.o. </SPAN>#vc_ponumber#</TD>
            </TR>
        </CFOUTPUT>
    <CFELSE>
        <TR>
            <TD>
                amazon&nbsp;&nbsp;
                <A HREF="http://www.amazon.com/gp/seller-account/orders/orderDetails.html/?orderID=<CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT>" TARGET="frame_local">refund</A>&nbsp;&nbsp;
                <A HREF="http://www.amazon.com/gp/seller-account/inventory/search-inventory.html" TARGET="frame_local">Search Open Listings</A></TD>
        </TR>
    </CFIF>--->
</TABLE>
</CFIF><!---end q_singleStuff.RecordCount NEQ 0--->

<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0" WIDTH="1">
    <TR>
        <TD NOWRAP>
            <INPUT TYPE="checkbox" NAME="checkBox_orderPlaced"      VALUE="1"<CFIF q_orderDetails.b_orderPlaced EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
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
            <INPUT TYPE="checkbox" NAME="checkBox_closed"           VALUE="1"<CFIF q_orderDetails.b_closed EQ 1> CHECKED</CFIF> ONCLICK="rememberToSave()">
            completed/closed</TD>
        <TD NOWRAP STYLE="font-size:10px;font-family:tahoma">
            Image:
            <CFIF bhs>
                <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#q_singleStuff.vc_sku#" TARGET="frame_local">bhs</A> 
                = acenet?
            <CFELSE>
                <A HREF="http://www.amazon.com/exec/obidos/tg/stores/offering/list/-/#q_ASIN.vc_productID#/" TARGET="frame_local">amazon</A> 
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
                        <TEXTAREA NAME="textArea_notes" ID="textArea_notes" CLASS="notes" WRAP="soft" ONCLICK="rememberToSave()">#q_orderDetails.vc_notes#</TEXTAREA></TD>	
                    <TD>
                        <INPUT TYPE="Submit" VALUE="save" STYLE="width:50;height:50"></TD>	
                </TR>
            </TABLE>



</CFOUTPUT>
</FORM>   

<CFQUERY NAME="q_getAllInfo" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings
    WHERE vc_customerPON = '#Left(thisInvoiceNumber,12)#'
    OR vc_commentsStorePON LIKE '#thisInvoiceNumber#%'
</CFQUERY>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR>
        <TD CLASS="solHeaders">Customer P.O.#</TD>
        <TD>Stock Number</TD>
        <TD>RSC</TD>
        <TD>Ord Qty</TD>
        <TD>Create Date</TD>
        <TD>Extract Date</TD>
        <TD>Shipping Method</TD>
        <TD>UPS Code</TD>
        <TD>UPS Tracking #</TD>
        <TD>Total Cost</TD>
        <TD>Shipping/Pickup Info</TD>
        <TD>Order Num</TD>
        <TD>Comments/Store P.O.#</TD>
        <TD>Logon ID</TD>
        <TD>Ace Invoice #</TD>
        </TR>
    <CFOUTPUT QUERY="q_getAllInfo">
        
        <TR>
        <TD>#vc_customerPON#</TD>
        <TD>#vc_stockNumber#</TD>
        <TD>#ch_rsc#</TD>
        <TD>#in_ordQty#</TD>
        <TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD>
        <TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD>
        <TD>#vc_shippingMethod#</TD>
        <TD>#ch_upsCode#</TD>
        <TD> <A HREF="http://wwwapps.ups.com/etracking/tracking.cgi?UPS_HTML_License=1B77E906C047B1A2&UPS_HTML_Version=3.0&TypeOfInquiryNumber=T&IATA=us&Lang=eng&nonUPS_title=UPS+Tracking&InquiryNumber1=#ch_upsTrackingN#" TARGET="_blank">#ch_upsTrackingN#</A></TD>
        <TD>#cleanFormat(sm_totalCost)#</TD>
        <TD>#vc_shippingPickupInfo#</TD>
        <TD>#ch_orderNumber#</TD>
        <TD>#vc_commentsStorePON#</TD>
        <TD>#vc_logonID#</TD>
        <TD>#vc_aceInvoiceNumber#</TD>
        </TR>

    </CFOUTPUT>
</TABLE>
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
	<TD CLASS=TDstatement TITLE="purchaseOrderNum">po#</TD>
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
            <B>search:</B><BR>
            <A HREF="admin_searchOrders.cfm" CLASS="linksInDiv" TARGET="frame_local">orders processed on acenet (SOAs)</A><BR>
            <A HREF="http://192.168.1.51/bhs/admin_searchCerberus.cfm" TARGET="frame_local" CLASS="linksInDiv">helpDesk</A><BR>
            <A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm" TARGET="frame_local" CLASS="linksInDiv">bhs item</A><BR>
            <A HREF="http://www.amazon.com/gp/seller-account/inventory/search-inventory.html" TARGET="frame_local" CLASS="linksInDiv">amz item</A><BR>
            <A CLASS="linksInDiv">bhs orders received<BR>
            <A HREF="http://www.buyhardwaresupplies.com/admin_investigate.cfm" TARGET="_blank" CLASS="linksInDiv">bhs orders received (by custID)</A><BR>
            <A HREF="https://www.amazon.com/gp/seller-account/orders/searchOrders.html" TARGET="frame_local" CLASS="linksInDiv">amz orders received</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            
            
            <A HREF="https://secure.amazon.com/exec/panama/seller-admin/manual-reports/manual-report-generate/" TARGET="frame_local" CLASS="linksInDiv">amz2_generate</A><BR>
            <A HREF="http://s1.amazon.com/exec/varzea/subst/your-account/seller-account-payments.html" TARGET="frame_local" CLASS="linksInDiv">amz1_download</A><BR>
            <A HREF="https://secure.amazon.com/exec/panama/seller-admin/manual-reports/manual-report-pickup" TARGET="frame_local" CLASS="linksInDiv">amz2_download</A><BR>
            <A HREF="T:\buyHardwareSupplies\marketing\amazon" TARGET="frame_local" CLASS="linksInDiv">local</A><BR>
            <A HREF="ftp://profit11:7432tt@66.236.176.163:7432/inetpub/wwwroot/buyHardwareSupplies/marketing/amazon/" TARGET="frame_ftp" CLASS="linksInDiv">ftp</A><BR>
            <A HREF="admin_loadAmazon.cfm" TARGET="frame_local" CLASS="linksInDiv">load amz</A><BR>
            <A HREF="admin_ordersList.cfm" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">refresh list</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            <A HREF="javascript:openAcenet1()" CLASS="linksInDiv">acenet1</A><BR>
            <A HREF="javascript:openAcenet2()" CLASS="linksInDiv">acenet2</A><BR>
            <A HREF="javascript:openZIP()" CLASS="linksInDiv">zip</A><BR>
            <A HREF="https://www.ups.com/myWorkspace/home" TARGET="_blank" CLASS="linksInDiv">ups</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
            <B>refunds/charges:</B><BR>
            <A HREF="admin_helpDesk.html" CLASS="linksInDiv" TARGET="_blank">open helpDesk</A><BR>
                <CFIF bhs>
                    <A HREF="javascript:openAuthNet()" CLASS="linksInDiv">authorizenet</A><BR>
                    <A HREF="?showInvoiceTony=true&thisInvoiceNumber=#thisInvoiceNumber#" CLASS="linksInDiv">invoiceTony</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
                <CFELSE>
                    <A HREF="http://www.amazon.com/gp/seller-account/orders/orderDetails.html/?orderID=<CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT>" TARGET="frame_local" CLASS="linksInDiv">amz refund</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
                </CFIF><!---
            <A HREF="admin_getAllInfo.cfm" TARGET="frame_local" CLASS="linksInDiv">all info</A><BR>--->
            <A HREF="admin_noUPStrackingnumber.cfm" TARGET="frame_local" CLASS="linksInDiv">no ups</A><BR>
            <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessing.cfm" TARGET="_blank" CLASS="linksInDiv">CN</A>
            <A HREF="http://www.buyhardwaresupplies.com/admin_insertCanceledNew.cfm" TARGET="_blank" CLASS="linksInDiv">CN ins</A><BR>
            
            <A HREF="admin_upsTnRequest.cfm?thisInvoiceNumber=#thisInvoiceNumber#" TARGET="frame_local" CLASS="linksInDiv">email detail</A><HR SIZE="1" ALIGN="left" NOSHADE WIDTH="50">
        </TD>
        <TD VALIGN="top" STYLE="background-color:aliceblue">
<B>email templates:</B><BR>
<CFIF thisUser NEQ "tony">
    <CFSET signature="%2C%20%0D%0ASammie Arrann%0D%0A___________________________________%0D%0ABuyHardwareSupplies.com%20Staff%0D%0Aservice@BuyHardwareSupplies.com%0D%0Ahttp%3A//www.BuyHardwareSupplies.com%0D%0A">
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
&emailContent_body=Hello%20Mxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0ANo%20problem.%20I%27ve%20canceled%20your%20order%20and%20issued%20you%20a%20full%20refund%20in%20the%20amount%20of%20$#DecimalFormat(grandTotalPaid)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AHave a good one
&signature=#signature#
">cust canc, bhs refund</A><BR>

(3)<!---discontinued, bhs void --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(3) discontinued bhs void
&instructions=Void the transaction first.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxx%20been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%20have%20voided%20the%20transaction.%20You%20will%20not%20see%20a%20charge%20on%20your%20credit%20card%20statement.  (I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.)%0D%0A%0D%0AHowever, if you're insterested, we do have these similar items in stock:%0D%0A%0D%0Ahttp://buyhardwaresuppxxxxxxxxxxxxxx%0D%0A%0D%0AI hope there's one that suits your needs.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued bhs void</A><BR>

(4)<!---discontinued, bhs refund  --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(4) discontinued bhs refund
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxxxxxxxxxx been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%27ve%20issued%20you%20a%20full%20refund%20in%20the%20amount%20of%20%24#DecimalFormat(grandTotalPaid)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AI%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.%0D%0A%0D%0ASincerely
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
&emailContent_body=Hello%20Mxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AYou may%20ship%20the%20%22#URLEncodedFormat(Replace(q_singleStuff.vc_header1,'"',"","all"))#%22%20to%3A%0D%0A%0D%0ABuyHardwareSupplies.com%0D%0ARMA%3A%20B#Mid(thisInvoiceNumber,5,4)#QQR%0D%0A2528%20MASS%20AVE%20%23%201%0D%0ACAMBRIDGE%20MA%2002140%0D%0A%0D%0AWe%20will%20issue%20you%20a%20refund for the cost of the merchandise (shipping costs, if any, are not refunded) within two business days from the day your return is received.%0D%0A%0D%0A[O P T I O N A L]%0D%0AAlternately, would you consider keeping your order if we issued a $xxxxxx refund? (Perhaps you can find another use for it?)  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">wants to return</A><BR>

(7)<!---return received--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(7) returned
&instructions=Issue refund first. Then label item and enter into returnedItems.xls.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Refund%20for%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxxx.%20#titleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AWe%20received%20your%20return.%20%20I%27ve%20issued%20you%20a refund%20in%20the%20amount%20of%20%24#DecimalFormat(q_singleStuff.re_items_amount_total)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AHave%20a%20good%20one
&signature=#signature#
">return received</A><BR>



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

(1)<!---cust canc amz refund--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(1) cust canc, amz refund
&instructions=Do refund first.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Order Canceled #thisInvoiceNumber#
&emailContent_body=No problem.  I've canceled your order (#thisInvoiceNumber#) and instructed Amazon to issue you a full refund in the amount of #DollarFormat(refundAmount)#. You will receive a confirmation from Amazon shortly.%0D%0A%0D%0AHave a good one
&signature=#signature#
">cust canc, amz refund</A><BR>


  
(4)<!---discontinued amz refund --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(4) discontinued, amz refund
&instructions=Issue refund first.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxx.%20#titleCase(vc_b_nameFirst)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(RTrim(SpanExcluding(vc_header1,"[")))##URLEncodedFormat(RTrim(SpanExcluding(vc_header2,"[")))#%22%20you%20ordered%20from%20us%20through%20Amazon%20has%20been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%20have%20instructed Amazon to issue%20you%20a%20full%20refund%20in%20the%20amount%20of%20#DollarFormat(refundAmount)#.%20%20You%20will%20receive%20a%20confirmation%20from%20Amazon%20shortly. (I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20the%20website%20in%20time.)%0D%0A%0D%0AHowever, if you're insterested, we do have these similar items in stock:%0D%0A%0D%0Ahttp://buyhardwaresupplies.com......%0D%0A%0D%0AI hope there's one that suits your needs.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued, amz refund</A><BR>    
              

(6)<!---wants to return --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(6) wants to return
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Returning%20Order%20#thisInvoiceNumber#
&emailContent_body=Hello%20Mxxxxxxx.%20#titleCase(vc_b_nameFirst)#%2C%20%0D%0A%0D%0AYou may%20ship%20the%20%22#URLEncodedFormat(vc_header1)##RTrim(SpanExcluding(vc_header2,"["))#%22%20to%3A%0D%0A%0D%0ABuyHardwareSupplies.com%0D%0AA#Mid(thisInvoiceNumber,5,6)#QQR%0D%0A2528%20MASS%20AVE%20%23%201%0D%0ACAMBRIDGE%20MA%2002140%0D%0A%0D%0AWe%20will%20issue%20you%20a%20refund for the cost of the merchandise (shipping costs, if any, are not refunded) within two business days from the day your return is received.%0D%0A%0D%0A[O P T I O N A L]%0D%0AAlternately, would you consider keeping your order if we issued a $xxxxxx refund? (Perhaps you can find another use for it?)  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">wants to return</A><BR>

(7)<!---returned --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(7) returned
&instructions=Issue refund first, then confirm amount refunded matches amount in email.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Refund%20for%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxx.%20#titleCase(vc_b_nameFirst)#%2C%20%0D%0A%0D%0AWe%20received%20your%20return.%20%20I%27ve%20instructed Amazon to issue%20you%20a%20refund%20in%20the%20amount%20of%20#DollarFormat(lineTotal)#.%20You%20will%20receive%20a%20confirmation%20from%20them%20shortly.%0D%0A%0D%0AHave%20a%20good%20one
&signature=#signature#
">returned</A><BR>
           
            


(8)<!---poBox--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(8) po box
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Need%20address%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=re%3A%20%22#URLEncodedFormat(vc_header1)##URLEncodedFormat(RTrim(SpanExcluding(vc_header2,"[")))#%22%20%0D%0A%0D%0ADear%20Mxxxxxxxxxxxxxxxxxxxxx.%20#titleCase(vc_b_nameFirst)#%2C%20%0D%0A%0D%0AAs%20stated%20%20under%20%22Comments%22%20on%20the%20page%20where%20you%20placed%20your%20order%2C%20we%20cannot%20ship%20to%20P.O.%20Boxes.%20Please%20reply%20with%20a%20street%20address%20and%20we%20will%20get%20your%20order%20out%20to%20you%20right%20away.%20%0D%0A%0D%0AThank%20you%21%0D%0A%0D%0ASincerely
&signature=#signature#
">po box</A><BR>

</CFIF>

(9)<!---phone number?--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(8) phone number
&instructions=
&emailContent_toEmail=
&emailContent_subject=
&emailContent_body=Hi,%0D%0A%0D%0AWe currently don't have a customer service phone number but I'd be happy to reply promptly to any questions you may have.%0D%0A%0D%0ASincerely
&signature=#signature#
">phone number</A><BR>

(10)<!---tracking info--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(8) phone number
&instructions=<CFIF Trim(q_getAllInfo.ch_upsTrackingN) IS ""><B STYLE=font-size:10px>There's no t%23!</B> %20Enter it in %22no ups%22 first.<CFELSE>Confirm t%23 if more than one exist.</CFIF>
&emailContent_toEmail=#vc_email#
&emailContent_subject=Tracking%20info, #thisInvoiceNumber#
&emailContent_body=Sure%20thing.%20%20Please%20click%20here%20to%20track%20your%20order%3A%0D%0A%0D%0Ahttp%3A//wwwapps.ups.com/WebTracking/processInputRequest%3FTypeOfInquiryNumber%3DT%26InquiryNumber1%3D#q_getAllInfo.ch_upsTrackingN#%0D%0A%0D%0AYou%20can%20also%20use%20the%20following%20information%20if%20the%20above%20link%20does%20not%20work%3A%0D%0A%0D%0Ahttp%3A//www.ups.com/index.html%0D%0ATracking %23%3A #q_getAllInfo.ch_upsTrackingN#%0D%0A1.800.742.5877%0D%0A%0D%0AThank%20you%20for%20your%20business
&signature=#signature#
">tracking info</A><BR>


<A CLASS="linksInDiv" TARGET="frame_local" HREF="http://192.168.1.50/t/buyhardwaresupplies/email/helpdeskTemplatesFlowchart.htm">more...</A>
<BR><BR><BR><BR><BR><BR><BR><BR>
<A CLASS="linksInDiv" TARGET="frame_local" HREF="http://192.168.1.50/t/buyhardwaresupplies/employees/tasks.html">tasks</A> 
                
                
                
    </TD>	
</TR></TABLE>
</DIV>
</CFOUTPUT>
</BODY>