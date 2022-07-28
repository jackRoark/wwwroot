<!--- ==========================================================================

Template:           admin_orders2.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/21/2006

Description:        orders admin for employees 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF CGI.REMOTE_ADDR NEQ application.IP_2528massAve AND 
    CGI.REMOTE_ADDR NEQ "192.168.1.70" AND 
    CGI.REMOTE_ADDR NEQ "192.168.1.51" AND 
    CGI.REMOTE_ADDR NEQ "192.168.1.52">
    <CFLOCATION URL="http://www.buyhardwaresupplies.com" ADDTOKEN="No">
</CFIF>

<CFINCLUDE TEMPLATE="admin_orders2.inc">
<CFPARAM NAME="URL.thisInvoiceNumber" DEFAULT="50001190">
<CFPARAM NAME="bhs" DEFAULT="true">

<CFFUNCTION NAME="getCost" RETURNTYPE="any">

    <CFARGUMENT NAME="arg_aceNumber" TYPE="any" REQUIRED="Yes">
    
    <CFQUERY NAME="q_costDB" DATASOURCE="#application.bhs_inventory1#">
        SELECT each_cost, dom_qty
        FROM tb_detail
        WHERE stk_num = '#arg_aceNumber#'    
    </CFQUERY>
    <CFIF q_costDB.each_cost GT 0>
        <CFSET costDB = (q_costDB.each_cost + (q_costDB.each_cost * .10)) *  q_costDB.dom_qty>
    <CFELSE>
        <CFSET costDB = 0>
    </CFIF>    
    
    <CFQUERY NAME="q_costAcenet" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT sm_acenetCost
        FROM tb_acenetCost
        WHERE in_aceNumber = '#Trim(arg_aceNumber)#'    
        AND vc_orderNumber = '#Trim(thisInvoiceNumber)#'  
    </CFQUERY>
    <CFIF q_costAcenet.RecordCount EQ 0><!---
        <CFSET costAcenet = costDB>--->
        <CFSET costAcenet = 0>
    <CFELSE>
        <CFSET costAcenet = q_costAcenet.sm_acenetCost>
    </CFIF>
    
    <CFSET cost = StructNew()> 
    <CFSET cost.DB     = DecimalFormat(costDB)>
    <CFSET cost.acenet = DecimalFormat(costAcenet)>
    <CFRETURN cost>
</CFFUNCTION>

<!---lock---><!---
<CFOUTPUT>
application.lockUser   #application.lockUser#<BR>
application.lockNumber #application.lockNumber#<BR>
thisInvoiceNumber #thisInvoiceNumber#<BR>
<CFIF application.lockUser NEQ "#thisInvoiceNumber#" AND >
    someone's working on this one <BR><CFEXIT>
<CFELSE>
    free<BR>
    <CFSET application.lockUser = '#thisInvoiceNumber#'>    
</CFIF>
application.lockUser #application.lockUser#<BR>
</CFOUTPUT>--->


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
    </CFQUERY>
    <CFIF q_singleStuff.RecordCount IS 1>
        <CFSET thisOnlySKU = q_singleStuff.vc_sku>
        <CFSET thisOnlyQty = q_singleStuff.in_quantity>
    <CFELSE>
        <CFSET thisOnlySKU = "skip">
        <CFSET thisOnlyQty = 0>skip this one for now (<CFOUTPUT>#Trim(thisInvoiceNumber)#</CFOUTPUT>)<CFEXIT>
    </CFIF>
    <CFQUERY NAME="q_invoiceInstance" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_invoiceInstance
        WHERE in_invoice_id = #thisInvoiceNumber#
    </CFQUERY>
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
<CFELSE>
    <CFSET bhs = false>
    <!---A M Z--->
    <CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhsOrderInfo1#">
    	SELECT *
    	FROM tb_amazonOrders    	
    	WHERE vc_orderNumberAMZ = '#thisInvoiceNumber#'
    </CFQUERY>
    <CFSCRIPT>
            thisOnlySKU     = #q_singleStuff.in_aceNumber#;
            thisOnlyQty     = #q_singleStuff.in_qty#;
            vc_header1      = #Left(q_singleStuff.vc_description,30)#;
            vc_header2      = #RemoveChars(q_singleStuff.vc_description,1,30)#;
            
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
        <CFSET sm_shippingFee = 0>
    </CFIF>    
    <!---for loading competition--->
    <CFQUERY NAME="q_ASIN" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0, 0, 0, 0)#">
        SELECT vc_productID
        FROM  tb_amzOpenListingsLite         
        WHERE in_aceNumber =  #thisOnlySKU#
    </CFQUERY>
</CFIF>

<!---BHS and AMZ--------------------------------------------------------------->
<!---need for math--->
<CFQUERY NAME="q_orderDetails" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_orderDetails
    WHERE vc_orderNumber = '#thisInvoiceNumber#'      
</CFQUERY>
<CFIF NOT
  ((
  q_orderDetails.b_orderPlaced     NEQ 1 AND
  q_orderDetails.b_actionNeeded    NEQ 1 AND
  q_orderDetails.b_emailedCustomer NEQ 1 AND
  q_orderDetails.b_refundIssued    NEQ 1 AND
  q_orderDetails.b_closed          NEQ 1 
  )          
  OR
  <!---if placed by hope--->
  (          
  q_orderDetails.b_orderPlaced      IS 1 AND
  q_orderDetails.b_closed           IS 1 AND
  q_orderDetails.dt_dateOrderPlaced NEQ ""
  ))>
  skip <CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT> for now
  <CFEXIT>
</CFIF>



<CFIF q_orderDetails.sm_shipping EQ "">
    <CFSET sm_shipping = 0>
<CFELSE>
    <CFSET sm_shipping = q_orderDetails.sm_shipping>
</CFIF>
<!---if company given--->
<CFIF vc_s_company IS ''>
    <CFSET thisCustomerName = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)>
    <CFSET thisAttentionTo = "">
<CFELSE>
    <CFSET thisCustomerName = UCase(vc_s_company)>
    <CFSET thisAttentionTo = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)>
</CFIF>
<!---RSC Fill Quantity--->
<CFQUERY NAME="q_omAndCost" DATASOURCE="#application.bhs_inventory1#">
    SELECT dom_qty, each_cost
    FROM tb_detail
    WHERE stk_num = '#thisOnlySKU#'
</CFQUERY>
<CFSET fillQty = thisOnlyQty * q_omAndCost.dom_qty>
<!---will need each costDB and costAcenet--->
<CFSET cost = getCost(thisOnlySKU)><!---(cost.DB)--->
<!---these are displayed after they have already been entered; cost entered and shown is * thisOnlyQty--->
<CFSET costDisplay      = DecimalFormat(cost.acenet * thisOnlyQty)>
<CFSET shippingDisplay  = DecimalFormat(q_orderDetails.sm_shipping)>
<CFSET grandTotalDisply = DecimalFormat(q_orderDetails.sm_grandTotal)>
<HEAD>
<TITLE>Orders Admin</TITLE><HEAD>
<STYLE>
    BODY{margin:10,10,5,5;font-family:verdana;font-size:11px}
    INPUT{font-family:tahoma;font-size:11px;}
    .small{font-size:10px;color:gray}
    .smallBlack{font-size:10px;}
    
    TABLE{background-color:gray;}
    TABLE.none, TD.none{border-collapse:collapse;border:1px solid white;vertical-align:top}
    TD{font-family:tahoma, verdana;font-size:11px;padding:3px;background-color:white;}
    .buttons{width:20;font-family:tahoma;font-size:11px;}
    .orderNumber{width:<CFIF bhs>65<CFELSE>135</CFIF>;font-family:tahoma;font-size:11px;border:1px solid darkgreen;font-weight:bold;text-align:center}
    .topNavBox{width:65;font-family:tahoma;font-size:11px;border:1px solid black;font-weight:bold;text-align:center}
    .skus{width:50;font-family:tahoma;font-size:11px;border:0px solid white;border:1px solid darkgreen;text-align:center}
    .cost{width:50;font-family:tahoma;font-size:11px;border:1px solid blue;color:blue;text-align:right}
.address{width:200;font-family:tahoma;font-size:11px;border:0px solid darkgreen;padding-left:3}
.addressCells{padding:0px}
.addressHeaders{;white-space:nowrap;text-align:right}
.notes{width:250;height:130;font-family:verdana;font-size:10px}
.row1{background-color:aliceblue}
.row2{background-color:#eeeeee}
.row3{background-color:white}
.row4{background-color:aliceblue}
.row5{background-color:#eeeeee}
</STYLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="formValidation.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="trimWhitespace.js"></SCRIPT>
<SCRIPT>
function openAcenet(){
    window.open('http://www.acehardware-acenet.com','windowNameRight'      ,'width=780,height=550,screenX=490,screenY=0   ,top=0 ,left=490,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
}
function openAcenet2(){
    window.open('http://www.acehardware-acenet.com','windowNameRightBottom','width=790,height=520,screenX=490,screenY=480,top=480,left=490,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes');
}
function copyToClipBoard(thisObject){
    thisObject.innerText = thisObject.value;
    thisValue = thisObject.createTextRange();
    thisValue.execCommand("Copy");
    thisObject.style.backgroundColor = 'FFFFCC';
    thisObject.select();
}
function openZIP(){
    window.open('http://zip4.usps.com/zip4/welcome.jsp','windowName_ZIP',    'width=690,height=520,screenX=490,screenY=480,top=480,left=490,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
    //windowName_ZIP.focus();
}
</SCRIPT>
</HEAD>
<BODY>
<SPAN STYLE="font-size:17px;font-weight:bold">Orders Admin</SPAN><BR>
<A HREF="javascript:openAcenet()">Acenet1</A> 
<A HREF="javascript:openAcenet2()">Acenet2</A> 
<A HREF="javascript:openZIP()">zip</A>
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0" WIDTH="1">
<FORM NAME="form_all" ACTION="" METHOD="post">
    <CFIF q_orderDetails.b_closed IS 1>
        <TR>
             <TD STYLE="color:green;font-weight:bold" COLSPAN="3" ALIGN="center">
                CLOSED&nbsp;
                <CFIF q_orderDetails.dt_dateOrderPlaced IS "">
                    (Tony)
                <CFELSE>
                    #DateFormat(q_orderDetails.dt_dateOrderPlaced, "mm/dd/yy")# #TimeFormat(q_orderDetails.dt_dateOrderPlaced)#&nbsp; (Hope)
                </CFIF></TD>
        </TR>
        
    <STYLE>BODY{background-color:wheat;}</STYLE>
    <CFELSE>
        <TR>
             <TD STYLE="color:red;font-weight:bold" COLSPAN="3" ALIGN="center">
                OPEN </TD>
        </TR>
    </CFIF>
    <TR>
        <TD ROWSPAN="3" CLASS="row1">1</TD>
    	<TD COLSPAN="2" ALIGN="center" CLASS="row1">Click<BR><SPAN STYLE="color:blue">Ordering/Invoicing, Ordering, Special Ordering, Create Order</SPAN></TD>
    </TR>
    <TR>
    	<TD ALIGN="right" CLASS="row1">stock number</TD>
    	<TD CLASS="row1"><INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(thisOnlySKU)#" VALUE="#Trim(thisOnlySKU)#" READONLY CLASS="skus" onClick="copyToClipBoard(this)"></TD>
    </TR>
    <TR>
    	<TD COLSPAN="2" ALIGN="center" CLASS="row1">Click <SPAN STYLE="color:blue">Search</SPAN>.</TD>
    </TR>
    <TR>
        <TD ROWSPAN="4" CLASS="row2">2</TD>
    	<TD ALIGN="right" CLASS="row2">Ship Method</TD>
        <TD CLASS="row2">UPS To Customer</TD>
    </TR>
    <TR>
    	<TD ALIGN="right" CLASS="row2">Qty</TD>
        <TD CLASS="row2">33333</TD>
    </TR>
    <TR>
        <TD CLASS="row2" NOWRAP>Comments/Store P.O.##</TD>
    	<TD CLASS="row2">
            <INPUT TYPE="text" NAME="orderNumber" ID="orderNumber" VALUE="#thisInvoiceNumber#" READONLY CLASS="orderNumber" onClick="copyToClipBoard(this)"></TD>
	
    </TR>
    <TR>
        <TD COLSPAN="2" ALIGN="center" CLASS="row2">Click <SPAN STYLE="color:blue">Order</SPAN>.</TD>
	
    </TR>
    <TR>
        <TD ROWSPAN="9">3</TD>               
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
            <TD CLASS="addressHeaders">Address 2:</TD>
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
    <TR CLASS="row3">                
        <TD CLASS="addressHeaders">ZIP Code:</TD>
        <CFIF Len(vc_s_zipcode) IS 4>
            <CFSET vc_s_zipcode = "0" & vc_s_zipcode>
        </CFIF>
        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="zip" ID="zip" VALUE="#vc_s_zipcode#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
    </TR><!---
    <CFIF bhs AND vc_s_address2 NEQ "">
    <TR>                
        <CFSET phone_formated = "(" & Mid(vc_phone,  1,  3) & ") " & Mid(vc_phone,  5,  8) >
        <TD CLASS="addressHeaders">Phone:</TD>
        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="phone" ID="phone" VALUE="#phone_formated#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>                
    </TR>
    </CFIF>--->
    <TR>
        <TD CLASS="row3" NOWRAP ALIGN="right">Customer P.O.##:</TD>
    	<TD CLASS="addressCells">
            <INPUT TYPE="text" NAME="orderNumber2" ID="orderNumber2" VALUE="#thisInvoiceNumber#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
	
    </TR>
    <TR>
        <TD COLSPAN="2" ALIGN="center" CLASS="row3">Click <SPAN STYLE="color:blue">OK</SPAN>.</TD>
	
    </TR>
    <TR>
        <TD ROWSPAN="5" CLASS="row4">4</TD>
        <TD CLASS="row4" COLSPAN="2" ALIGN="center">Double-click on closest RSCs</TD>
	
    </TR>
    <TR>
        <TD CLASS="row4" NOWRAP ALIGN="right">New Qty</TD>
    	<TD CLASS="row4">#fillQty#</TD>
	
    </TR>
    <TR>
        <TD COLSPAN="2" ALIGN="center" CLASS="row4">Click <SPAN STYLE="color:blue">Update</SPAN>.  Repeat for each closest RSC.</TD>
	
    </TR>
    <TR>
        <TD COLSPAN="2" ALIGN="center" CLASS="row4">Click <SPAN STYLE="color:blue">Proceed To Checkout</SPAN>. Find RSC with lowest Total.<BR>Click <SPAN STYLE="color:blue">Cancel</SPAN>.</TD>
	
    </TR>
    <TR>
        <TD COLSPAN="2" ALIGN="center" CLASS="row4">Un-highlight all but closest RSC and click <SPAN STYLE="color:blue">Proceed To Checkout</SPAN>, <SPAN STYLE="color:blue">Submit Order</SPAN>, and <SPAN STYLE="color:blue">OK</SPAN>.</TD>
	
    </TR>
    <TR>
        <TD ROWSPAN="3" CLASS="row5">5</TD>               
        <TD CLASS="row5" ALIGN="right">Item Cost:</TD>
        <TD CLASS="row5"><INPUT TYPE="text" NAME="text_itemCost" VALUE="#costDisplay#" onClick="this.select()"></TD>
    </TR>
    <TR>
        <TD CLASS="row5" ALIGN="right">Shipping Charges</TD>
        <TD CLASS="row5"><INPUT TYPE="text" NAME="text_shippingCharges" VALUE="#shippingDisplay#" onClick="this.select()"></TD>
	
    </TR>
    <TR>
        <TD CLASS="row5" ALIGN="right">Grand Total</TD>
        <TD CLASS="row5"><INPUT TYPE="text" NAME="text_grandTotal" VALUE="#grandTotalDisply#" onClick="this.select()"></TD>
	
    </TR>
    <TR>
        <TD COLSPAN="3" ALIGN="center">
            <INPUT TYPE="Submit" VALUE="save" STYLE="width:150;height:20"></TD>
	
    </TR>
</TABLE>
<INPUT TYPE="Hidden" NAME="hidden_thisOnlyQty" VALUE="#thisOnlyQty#">
<INPUT TYPE="Hidden" NAME="hidden_costDB" VALUE="#cost.DB#">
</CFOUTPUT>
</FORM><!---
<CFDUMP VAR="#variables#">--->