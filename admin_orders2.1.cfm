<!--- ==========================================================================

Template:           admin_orders2.1.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               rak, 
Date:               4/06/19 11:14A Saturday

Description:        main order processing page

Notes:              from admin_orders2.1.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<cfparam name="thisInvoiceNumber" type="string" default="nothing_yet" />
<!--- 
<CFDUMP VAR="#FORM#" EXPAND="yes" label="form"><BR>
<CFDUMP VAR="#URL#"  EXPAND="yes" label="url"> --->


<!--- coming from left nav orders list --->
<CFSET numberType = "bhs">
<CFIF IsDefined("URL.thisInvoiceNumber")>

    <CFSET thisInvoiceNumber = URL.thisInvoiceNumber>

    <CFIF Len(thisInvoiceNumber) EQ 8>
        <CFSET numberType = "bhs">
    <CFELSEIF Left(thisInvoiceNumber,4) IS "058-">
        <CFSET numberType = "amz">
    <CFELSEIF Len(thisInvoiceNumber) EQ 12 OR Len(thisInvoiceNumber) EQ 13>
        <CFSET numberType = "ebay">
    <CFELSEIF REFind("(\d{3}-\d{7}-\d{7})", thisInvoiceNumber) IS true>
        <CFSET numberType = "amzSc">
    <CFELSEIF REFind("(\d{7}-\d{6}-\d{10})", thisInvoiceNumber) IS true OR REFind("([A-J]\d{9})", thisInvoiceNumber) IS true>
        <CFSET numberType = "rak">
    <CFELSE><!--- 
            <CFABORT showerror="URL.thisInvoiceNumber not recognized" /> --->
    </CFIF>
</CFIF>





<!--- --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
search box start   =============================================================================
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->

<CFIF IsDefined("FORM.newOrderNumber")>
    <CFSET newOrderNumber = Trim(FORM.newOrderNumber)>
    <CFDUMP VAR="|#newOrderNumber#|" EXPAND="yes">
    <!--- if email -------------------------- --->
    <CFIF Find("@",newOrderNumber) GT 0>
	    <SCRIPT>
            top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrdersAMZbyEmail.cfm?bhsBuyerEmail=<cfoutput>#newOrderNumber#</cfoutput>&dontLoad&dontLoad2';
	    </SCRIPT>


    <!--- if dash(es) in order number============================================ start ==== --->
    <!--- if amz PO# -------------------------- --->
    <CFELSEIF REFind("(\d{3}-\d{6})",  newOrderNumber) IS true>
        <CFQUERY NAME="q_getFullOrderNumber" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT ch_AmazonOrderID
            FROM tb_mwsOrders
            WHERE Left(ch_AmazonOrderID, 10) = '#newOrderNumber#'            
        </CFQUERY>
        <!--- if only one, load it in top frame --->
        <CFIF q_getFullOrderNumber.RecordCount EQ 1>
            <SCRIPT>
                alert('<cfoutput>#q_getFullOrderNumber.ch_AmazonOrderID#</cfoutput>');
                top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#q_getFullOrderNumber.ch_AmazonOrderID#</cfoutput>';
            </SCRIPT>
        <!--- else, show the list in bottom frame --->
        <CFELSE>
            <SCRIPT>
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?amzOrderNumberShortOrLong=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>
        </CFIF>    

    <!--- if full amz order number -------------------------- --->
    <CFELSEIF REFind("(\d{3}-\d{7}-\d{7})",  newOrderNumber) IS true>
        <SCRIPT>
            top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#newOrderNumber#</cfoutput>';
        </SCRIPT>
    <!--- if full rak order number -------------------------- --->
    <CFELSEIF REFind("(\d{7}-\d{6}-\d{10})",  newOrderNumber) IS true>
        <SCRIPT>
            top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#newOrderNumber#</cfoutput>';
            top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
        </SCRIPT>
    <!--- if dash(es) in order number============================================ end ====== --->

    <!--- if sap order number starting with "10"    -------------------------- --->
    <CFELSEIF REFind("(10\d{8})", newOrderNumber) IS true>
        <CFQUERY NAME="q_getFullOrderNumber" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT 
                Receipt_ID
            FROM 
                tb_ordersRak tbr
            INNER JOIN
                tb_specialOrderListings tbs
            ON 
                (
                Right(tbr.Receipt_ID,9) = Right(tbs.vc_customerPON,9)
                OR
                Right(tbr.Receipt_ID,9) = Right(tbs.vc_commentsStorePON,9)
                )
            WHERE tbs.ch_orderNumber = '#newOrderNumber#'
        </CFQUERY>
        <!--- if only one, load it in top frame --->
        <CFIF q_getFullOrderNumber.RecordCount EQ 1>
            <SCRIPT>
                top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#q_getFullOrderNumber.Receipt_ID#</cfoutput>';
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>
        <CFELSE>
            <SCRIPT>
                top.frame_admin.location.href = 'http://52.226.68.22/blank.htm';
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>
        </CFIF>

    <!--- if ace inv number# -------------------------- --->
    <CFELSEIF REFind("(9\d{9})", newOrderNumber) IS true>
        <CFQUERY NAME="q_getFullOrderNumber" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT 
                Receipt_ID
            FROM 
                tb_ordersRak tbr
            INNER JOIN
                tb_specialOrderListings tbs
            ON 
                (
                Right(tbr.Receipt_ID,9) = Right(tbs.vc_customerPON,9)
                OR
                Right(tbr.Receipt_ID,9) = Right(tbs.vc_commentsStorePON,9)
                )
            WHERE vc_aceInvoiceNumber_acenet = '#newOrderNumber#'
        </CFQUERY>
        <!--- if only one, load it in top frame --->
        <CFIF q_getFullOrderNumber.RecordCount EQ 1>
            <SCRIPT>
                top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#q_getFullOrderNumber.Receipt_ID#</cfoutput>';
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>            
        <!--- else, show the list in bottom frame --->
        <CFELSE>
            <SCRIPT>
                top.frame_admin.location.href = 'http://52.226.68.22/blank.htm';
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>
        </CFIF>

    <!--- if right 10 of rak order number OR rak PO# --->
    <CFELSEIF REFind("(\d{10})", newOrderNumber) IS true OR REFind("([A-J]\d{9})", newOrderNumber) IS true>
        <CFQUERY NAME="q_getFullOrderNumber" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT Receipt_ID
            FROM tb_ordersRak
            WHERE Right(Receipt_ID,9) = Right('#newOrderNumber#',9)
        </CFQUERY>
        <SCRIPT>
            top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#q_getFullOrderNumber.Receipt_ID#</cfoutput>';
            top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
        </SCRIPT>

    <!--- if sku# -------------------------- ---><!--- 
    <CFELSEIF REFind("w(\d{5}|\d{7})\w", newOrderNumber) IS true> --->
    <CFELSEIF Len(newOrderNumber) EQ 5 OR Len(newOrderNumber) EQ 7>
        <CFQUERY NAME="q_getFullOrderNumber" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT 
                Receipt_ID
            FROM 
                tb_ordersRak tbr
            INNER JOIN
                tb_specialOrderListings tbs
            ON 
                (
                Right(tbr.Receipt_ID,9) = Right(tbs.vc_customerPON,9)
                OR
                Right(tbr.Receipt_ID,9) = Right(tbs.vc_commentsStorePON,9)
                )
            WHERE tbs.vc_stockNumber = '#newOrderNumber#'

        </CFQUERY>
        <!--- if only one, load it in top frame --->
        <CFIF q_getFullOrderNumber.RecordCount EQ 1>
            <SCRIPT>
                top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.1.cfm?thisInvoiceNumber=<cfoutput>#q_getFullOrderNumber.Receipt_ID#</cfoutput>';
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>            
        <!--- else, show the list in bottom frame --->
        <CFELSE>
            <SCRIPT>
                top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
            </SCRIPT>
            <CFEXIT>
        </CFIF>


    <!--- else bhs and other shit --->
    <CFELSE>
        <SCRIPT>alert('|<cfoutput>#newOrderNumber#</cfoutput>|')</SCRIPT><!--- 
        <CFIF Len(Trim(FORM.newOrderNumber)) EQ 4>
            <CFSET this_newOrderNumber = "5003" & Trim(FORM.newOrderNumber)>
	    <CFELSE>
            <CFSET this_newOrderNumber = Trim(FORM.newOrderNumber)>
		</CFIF>
	    <CFSET newURL = "admin_orders2.1.cfm?thisInvoiceNumber=" & this_newOrderNumber>
	    <CFLOCATION URL="#newURL#" ADDTOKEN="No"> --->
        <SCRIPT>
            top.frame_admin.location.href = 'http://52.226.68.22/blank.htm';
            top.frame_local.location.href = 'http://52.226.68.22/admin_searchOrders.cfm?generalSearch=<cfoutput>#newOrderNumber#</cfoutput>';
        </SCRIPT>
	</CFIF>
</CFIF>
<!--- --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
search box end     =============================================================================
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->

<!--- for UPDATE/INSERT tb_orderDetails --->
<CFINCLUDE TEMPLATE="admin_orders.inc">

<!--- <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm"> --->
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">

<CFINCLUDE TEMPLATE="udf_makeTitleCase.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_phoneFormat.inc"><!--- 
<CFPARAM NAME="URL.thisInvoiceNumber" DEFAULT="112-7948262-1349010"> --->
<CFPARAM NAME="bhs" DEFAULT="true">
<CFPARAM NAME="URL.showInvestigate" DEFAULT="false" TYPE="boolean">
<CFPARAM NAME="URL.showInvoiceTony" DEFAULT="false" TYPE="boolean">
<CFPARAM NAME="CUST_TOTALPAID" DEFAULT="0">
<CFPARAM NAME="CUST_TOTALPAIDWITHOUTSHIPPING" DEFAULT="0">
<CFPARAM NAME="blockSaveButton" DEFAULT="no">
<CFPARAM NAME="skuIsAreturn" DEFAULT="false">

<!--- **************************************************************************
S T A R T    query which orders database according to format of invoice number
------------------------------------(moved up)---4/06/19 2:23P Saturday-------
*************************************************************************** --->

<!---B H S 11111111111111111111111111111111111111111111111111111111111111111--->
<CFIF Len(thisInvoiceNumber) EQ 8>

<!--- AMZ MERCHANT 222222222222222222222222222222222222222222222222222222222--->
<CFELSEIF Left(thisInvoiceNumber,4) IS "058-">

<!--- EBAY 33333333333333333333333333333333333333333333333333333333333333333--->
<CFELSEIF Len(thisInvoiceNumber) EQ 12 OR Len(thisInvoiceNumber) EQ 13>

<!--- AMZ SC 444444444444444444444444444444444444444444444444444444444444444--->
<CFELSEIF numberType IS "asdf">
    <CFSET bhs = false>
    <CFSET ebay = false>
    <CFSET amzSC = true>
<!--- RAK 555555555555555555555555555555555555555555555555555555555555555555--->
<CFELSEIF numberType IS "rak">


    <CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT TOP 1
             Receipt_ID
            ,Receipt_Item_ID
            ,Date_Entered
            ,ReferenceId
            ,Quantity
            ,Qty_Shipped
            ,Qty_Cancelled
            ,Title
            ,Price
            ,Product_Rev
            -- ,Tax_Cost
            ,CAST(Tax_Cost AS real) AS tax
            ,Bill_To_Phone
            ,Bill_To_Fname
            ,Email
            ,Ship_To_Name
            ,Ship_To_Company
            ,Ship_To_Street1
            ,Ship_To_Street2
            ,Ship_To_City
            ,Ship_To_State
            ,Ship_To_Zip
            ,ShippingMethodId
        FROM tb_ordersRak
        WHERE RIGHT(Receipt_ID,9) = '#RIGHT(thisInvoiceNumber,9)#'
    </CFQUERY>
    <CFIF q_singleStuff.RecordCount IS 0>
        q_singleStuff.RecordCount IS 0
    </CFIF>
    <CFOUTPUT QUERY="q_singleStuff">
        <CFSCRIPT>
                vc_firstName    = #Bill_To_Fname#;
                vc_lastName     = "";
                vc_phone1        = REReplaceNoCase(Bill_To_Phone, "[^[:digit:]]", "", "ALL");//"#phoneFormat(vc_Phone)#";
                vc_email        = #Email#;
                vc_b_nameFirst  = "Bill_To_Fname";
                vc_b_nameLast   = "";
                vc_b_company    = "";
                vc_b_address1   = "";
                vc_b_address2   = "";
                vc_b_city       = "";
                vc_b_state      = "";
                vc_b_zipcode    = "";
                vc_s_namefirst  = #Ship_To_Name#;
                vc_s_namelast   = "";
                vc_s_company    = "#Ship_To_Company#";
                vc_s_address1   = #Ship_To_Street1#;
                vc_s_address2   = #Ship_To_Street2#;
                vc_s_address3   = "";
                vc_s_city       = #Ship_To_City#;
                vc_s_state      = #Ship_To_State#;
                vc_s_zipcode    = #Ship_To_Zip#;

                // scDate_ISO = "#ch_ORderdate#";
                // timeZoneAugend = Mid(scDate_ISO,  22, 1) - 3;
                // scDate_USA = ReplaceList(scDate_ISO, "T,-07:00,-08:00,+00:00",  " ");
                // scDate_EST = DateAdd("H",  -timeZoneAugend, scDate_USA);
                dt_order        = #Date_Entered#;
                shipSpeed       = Iif(
                                    ShippingMethodId IS "Expedited" 
                                    OR 
                                    ShippingMethodId IS "SecondDay",  
                                    DE("<SPAN STYLE=font-weight:bold;color:red>" 
                                        & #ShippingMethodId# 
                                        & "</SPAN>"),  
                                    DE("#ShippingMethodId#"));

                if(Left(vc_phone1,1) IS "1"){
                    vc_phone2 = Mid(vc_phone1,2,11);
                }else if(Len(vc_phone1) NEQ 10){
                    vc_phone2 = '6174151888';
                }else{
                    vc_phone2 = vc_phone1;
                }

                rakPOraw = Right(thisInvoiceNumber,10);
                rakPOfirst = ReplaceList(Left(rakPOraw,1),"1,2,3,4,5,6,7,8,9,0","A,B,C,D,E,F,G,H,I,J");
                rakPO = rakPOfirst & Right(rakPOraw,9);
        </CFSCRIPT>
    </CFOUTPUT> 


<CFELSE><!--- 
    <CFABORT showerror="thisInvoiceNumber not recognized" /> --->
    thisInvoiceNumber: "<CFOUTPUT>#thisInvoiceNumber#</CFOUTPUT>" not recognized
    <CFEXIT>
</CFIF>
<!--- **************************************************************************
E N D   query which orders database according to format of invoice number
*************************************************************************** --->



<!---BHS, AMZ, EBAY--->
<CFQUERY NAME="q_orderDetails" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_orderDetails
    WHERE RIGHT(vc_orderNumber,9) = '#RIGHT(thisInvoiceNumber,9)#'
</CFQUERY>
<!---need for math--->
<CFIF q_orderDetails.sm_shipping EQ "">
    <CFSET sm_shipping = 0>
<CFELSE>
    <CFSET sm_shipping = q_orderDetails.sm_shipping>
</CFIF>
<!--- need to prevent double ---><!--- doing it this long way to not mess with syntax highlighting bug --->
<CFIF q_orderDetails.b_closed EQ 1>
    <SCRIPT>
        function checkIfPlaced(){
            alert('THIS ORDER WAS ALREADY PLACED, GODDAMMIT!');
        }
    </SCRIPT>
<CFELSE>    
    <SCRIPT>
        function checkIfPlaced(){
            console.log('heyey, console');
        }
    </SCRIPT>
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
.checkedCheckbox{ border:1x solid red; color:green; }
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
    document.getElementById('textArea_notes').style.backgroundColor='#b3b3ff';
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
    window.open('https://tools.usps.com/zip-code-lookup.htm?byaddress','windowName_ZIP',                                                   'width=690,height=800,screenX=200,screenY=300,top=300,left=560,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,directories=yes,scrollbars=yes');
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
<BODY xONLOAD="document.getElementById('text_sku').select();">

<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
<TR STYLE="background-color:aliceblue;border-top:1px solid navy">
    <TD xWIDTH="97%">
        <A HREF="##" onmouseover="getElementById('linksDiv').style.visibility='visible'">show links</A></TD>
    <FORM METHOD="post">
	<TD WIDTH="1%">
        <INPUT TYPE="Text" NAME="newOrderNumber" VALUE="lookup invoice/email" STYLE="font-family:verdana;font-size:9px;width:140;border:0px;background-color:beige" ONCLICK="this.value=''"></TD>
    </FORM>
	<TD WIDTH="1%" NOWRAP>
        #DateFormat(dt_order, "mm/dd/yy")# &nbsp;&nbsp; #TimeFormat(dt_order)#<!--- <BR>ISO:#scDate_ISO#<BR>est:#scDate_EST# ---></TD>
<FORM NAME="form_all" ACTION="" METHOD="post">
	<TD WIDTH="1%">
        <INPUT TYPE="text" NAME="orderNumber" ID="orderNumber" VALUE="#q_singleStuff.Receipt_ID#" 
        READONLY CLASS="orderNumber" onClick="copyToClipBoard(this)"
        STYLE="width:175"></TD>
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
                <!--- bhs aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa---><!--- 
                <CFIF bhs> --->
                <CFIF 1 EQ 2>

                <!--- amz merchant bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb --->
                <CFELSEIF Left(thisInvoiceNumber,4) IS "058-">
                <!--- ebay 3 ccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc --->
                <CFELSEIF Len(thisInvoiceNumber) EQ 12 OR Len(thisInvoiceNumber) EQ 13>
                <!--- amz sc   ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd --->
                <CFELSE>
                    <CFQUERY NAME="q_rakItems" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT *
                        FROM tb_ordersRak
                        WHERE RIGHT(Receipt_ID,9) = '#RIGHT(thisInvoiceNumber,9)#'
                    </CFQUERY>


                    <CFSET runningTotal_cost = 0>
                    <CFSET runningTotal_retail = 0>
                    <CFSET runningTotal_shipping = 0>
                    <CFSET runningTotal_commission = 0>
                    <CFSET runningTotal_line = 0>
                    <!--- the items loop ************************************************************************************** --->
                    <CFOUTPUT QUERY="q_rakItems">
                        <!--- for min units--->
                        <CFSET fillQty = 0><!---
                        <CFINCLUDE TEMPLATE="udf_fixPrice.inc"> moved to top w/ cleanFormat--->
                        <CFSCRIPT>
                            this_priceMinUnits  = 0;
                            this_price          = 0;
                            this_OMretail       = 0;
                            this_minUnits       = 0;
                            this_priceForMin    = 0;
                            this_OMretailForMin = 0;
                            if(this_priceForMin GT this_OMretailForMin){
                                this_OMretailForMin = this_priceForMin;
                            }
                            //now let's find how many they actually ordered:
                            correctQtyToOrder   = this_minUnits * fillQty;
                            minTimesOM   = 0;

                            // old var names = rak's var names
                            vc_Title           = Title;
                            in_QuantityOrdered = Quantity;
                            vc_SellerSKU       = ReferenceId;
                            sm_ItemPrice       = Product_Rev;// sm_ItemPrice is line total ohne shipping, ohne tax
                            sm_ShippingPrice   = Shipping_Cost;
                        </CFSCRIPT>
                        <!--- title row --->
                        <TR>
                            <TD xWIDTH="95%" ROWSPAN="2" CLASS="bottomRow">
                                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" WIDTH="100%">
                                    <TR>
                                        <TD STYLE="color:gray" WIDTH="1%">#CurrentRow#</TD>
                                        <TD STYLE="color:red" WIDTH="98%"></TD>
                                        <TD STYLE="font-size:9px" ALIGN="right" NOWRAP>
                                            order this qty<BR>
                                            <SPAN STYLE="color:gray">min * OM</SPAN><BR>
                                            (units ordered)</TD></TR>
                                </TABLE></TD>
                        	<TD WIDTH="1%" ROWSPAN="2" CLASS="bottomRow" ALIGN="center"> 
                                <B STYLE="color:GRAy">0<!--- #in_QuantityOrdered# ---></B><BR>
                                <SPAN<CFIF in_QuantityOrdered GT 1> 
                                    STYLE="color:red;font-weight:bold;font-size:24px"
                                </CFIF>><!--- 
                                #fillQty# --->
                                #in_QuantityOrdered#
                                </SPAN><BR>
                                (0)</TD>
                            <TD WIDTH="1%" COLSPAN="6" NOWRAP>
                                <A HREF="https://www.rakuten.com/shop/jejco/product/#vc_SellerSKU#" 
                                    TITLE="live at rakuten"
                                    TARGET="_blank" 
                                    TITLE="a#vc_Title#">#Left(vc_Title,30)#|#Right(vc_Title,30)#</A> 
                                <A HREF="https://rms.rakuten.com/products/list?search_text=#vc_SellerSKU#" 
                                    TARGET="_blank"STYLE="font-size:10px;color:navy"
                                    TITLE="edit at rakuten">prod</A>
                                <A href="https://rms.rakuten.com/orders?indication_order_number=#thisInvoiceNumber#"
                                    TARGET="_blank"STYLE="font-size:10px;color:navy"
                                    TITLE="order at rakuten">ord</A>
                                <CFIF RecordCount GT 1>
                                    <A HREF="" TARGET="frame_local"STYLE="font-size:10px;color:navy">c</A>
                                </CFIF></TD>
                        </TR>
                        <!--- retails, costs row --->
                        <TR>
                        	<TD CLASS="bottomRow">
                                <!--- sm_ItemPrice is line total ohne shipping --->
                                <CFIF in_QuantityOrdered EQ 0>
                                    <B style=color:red>canceled</B>
                                    <CFSET lineEach = 0>
                                <CFELSE>                                    
                                    <CFSET lineEach = sm_ItemPrice / in_QuantityOrdered> 
                                </CFIF>
                                #DecimalFormat(lineEach)#</TD>
                        	<TD CLASS="bottomRow">
                                #DecimalFormat(sm_ItemPrice)#</TD>
                        	<TD NOWRAP STYLE="color:blue" ALIGN="right" CLASS="bottomRow">
                                <!--- cost.DB ---></TD>
                        	<TD NOWRAP CLASS="bottomRow"><!--- 
                                <INPUT TYPE="text" NAME="text_cost" ID="text_cost#Trim(vc_SellerSKU)#" VALUE="0" CLASS="cost" onClick="selectThis(this);rememberToSave();checkGrandTotal()" onSelect="selectThis(this); rememberToSave();checkGrandTotal()" TABINDEX="1">
                                <A HREF="" STYLE="text-decoration:none;" ONMOUSEOVER="this.style.color='red'" TABINDEX="2">u</A> ---></TD>
                        	<TD CLASS="bottomRow" COLSPAN="2"><!--- 
                                                            0</TD>
                                                        <TD CLASS="bottomRow"> --->
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(vc_SellerSKU)#" 
                                    VALUE="#Trim(vc_SellerSKU)#" READONLY CLASS="skus" 
                                    onClick="alert('this is NOT the PO!')"
                                    STYLE="width:75"><BR><!--- 
                                <CFQUERY NAME="q_scItems_SKU" DATASOURCE="#application.bhs_inventory1#">                        
                                    SELECT dbo.decryptSKU('#q_scItems.vc_SellerSKU#') AS decryptedSKU
                                </CFQUERY> ---><!--- 
                                <SPAN style="font-size:9px">flushing q_scItems_SKU</SPAN> --->
                                <CFFLUSH>
                                <CFQUERY NAME="q_scItems_SKU" DATASOURCE="#application.bhs_inventory1#" <!--- CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#" --->>
                                    SELECT dbo.decryptSKU('#vc_SellerSKU#') AS decryptedSKU
                                </CFQUERY>
                                <INPUT TYPE="text" NAME="text_sku" ID="text_sku#Trim(vc_SellerSKU)#" VALUE="#Trim(q_scItems_SKU.decryptedSKU)#" READONLY CLASS="skus" onClick="copyToClipBoard(this);checkIfPlaced()">
                                <A href="https://acenet.aceservices.com/appLauncher/itemdetailhost?MenuCode=PH0013&SKU=#Trim(q_scItems_SKU.decryptedSKU)#">drag</A></TD>
                        </TR>
                        <CFSET runningTotal_cost        = 0>
                        <CFSET runningTotal_retail      = runningTotal_retail + sm_ItemPrice><!--- lineEach * qty --->
                        <CFSET thisLinesShipping = sm_ShippingPrice>
                        <CFIF thisLinesShipping EQ "">
                            <CFSET thisLinesShipping= 0>
                        </CFIF>    
                        <CFSET runningTotal_shipping    = runningTotal_shipping + thisLinesShipping>
                        <CFSET runningTotal_commission  = 0>
                        <CFSET runningTotal_line = runningTotal_line + 1>
                        <!--- for show links --->
                        <CFSET vc_sku = '#vc_SellerSKU#'>
                        <CFSET vc_header1 = '#vc_Title#'>
                        <CFSET vc_header2 = ''>
                        <CFSET cust_totalPaid = runningTotal_retail + runningTotal_shipping + q_singleStuff.tax>
                        <CFSET cust_totalPaidWithoutShipping = runningTotal_retail>
                    </CFOUTPUT>
                    <!--- the items loop END*********************************************************************************** --->

                    <!--- totals ---------------------------------------------------------------------------------------------- --->
                    <CFOUTPUT>
                        <TR><!---
                                <CFSET totalToSeller = runningTotal_retail + runningTotal_shipping + runningTotal_commission> 
                                <SPAN STYLE="color:orange">#runningTotal_retail#</SPAN>&nbsp;&nbsp; 
                                #runningTotal_shipping# &nbsp;&nbsp;#runningTotal_commission# = 
                                <SPAN STYLE="color:663300;font-weight:bold">#totalToSeller#</SPAN> --->
                            <TD COLSPAN="2" align="right">
                                <A TITLE="shipping" 
                                   <CFIF runningTotal_shipping NEQ "0">
                                        style="color:red"
                                   </CFIF>    
                                >
                               #runningTotal_shipping#</A></TD>
                            <TD>
                                <A TITLE="tax">#q_singleStuff.tax#</A></TD>
                            <TD>
                                </TD>
                            <TD nowrap align=right>
                                total acenet cost:</TD>
                            <!--- used for copy-pasting qty based on om to not get "om multiple was changed" popup, see second input below --->
                            <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                                SELECT TOP 1 si_om * 9999 AS thisOM FROM tb_detail5 WHERE vc_sku = '#Trim(q_scItems_SKU.decryptedSKU)#'                                
                            </CFQUERY>
                            <TD colspan=2>
                                <INPUT TYPE="text" NAME="text_shipping" ID="text_shipping#Trim(vc_sku)#" 
                                VALUE="#cleanFormat(q_orderDetails.sm_shipping)#" CLASS="cost" 
                                onClick="selectThis(this);rememberToSave();checkGrandTotal()" 
                                onSelect="selectThis(this); rememberToSave();checkGrandTotal()" 
                                TABINDEX="3">&nbsp;&nbsp;
                                <!--- used for copy-pasting qty based on om to not get "om multiple was changed" popup --->
                                <INPUT TYPE="text"
                                VALUE="#q_om.thisOM#" READONLY CLASS="skus" ID="text_omForPasting#Trim(vc_sku)#" 
                                onClick="selectThis(this);rememberToSave();copyToClipBoard(this);" 
                                onSelect="selectThis(this); rememberToSave()"></TD>
                        </TR>

                        <TR>
                            <TD COLSPAN="3" ALIGN="right">
                               total cust. paid:</TD>
                            <TD>
                                <CFSET totalPaidByBuyer = runningTotal_retail + runningTotal_shipping + q_singleStuff.tax>
                                <!--- for use in email templates --->
                                <CFSET refundAmount = runningTotal_retail>
                                <CFSET lineTotal = totalPaidByBuyer><!--- full refund --->
                               <B>#cleanFormat(totalPaidByBuyer)#</B></TD>
                            <TD style="color:pink" nowrap>
                                <CFSET amzCut = (totalPaidByBuyer - q_singleStuff.tax) * .15>                            
                                #runningTotal_retail# -#cleanFormat(amzCut)#- 0.99<!--- rak ---></TD>
                            <TD>
                                <CFSET earnings = (totalPaidByBuyer - q_singleStuff.tax) * .85 - 0.99>                         
                                #cleanFormat(earnings)#</TD><!---
                            <TD ALIGN="right" STYLE="color:red"> 
                                <CFSET bhsTotal = runningTotal_cost + (runningTotal_line * 4.50) + sm_shipping>
                                <B><SPAN ID="ID_bhsTotal" ONCLICK="checkGrandTotal_checked()">#DecimalFormat(bhsTotal)#</SPAN></B></TD> --->
                            <TD colspan=2>
                                <CFSET profit = earnings - sm_shipping><!--- 12/02/17 5:23P Saturday started entering total acenet cost instead, to find profit --->
                                <CFIF sm_shipping EQ 0>
                                    ?
                                <CFELSE>
                                    <B STYLE="color:darkgreen">#DecimalFormat(profit)#</B>
                                </CFIF>    
                                <CFIF profit LT 2>
                                    <SPAN STYLE="font-size:9;color:magenta"><BR>IM tony<BR>order ##</SPAN><BR>
                                    <B STYLE="color:red">#DecimalFormat(profit)#</B>
                                </CFIF> </TD>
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
<!--- START NAME, ADDRESS, etc ============================================ --->
<CFOUTPUT>
<TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0">
    <TR>
    	<TD WIDTH="97%" VALIGN="top">
            <IMG src="http://assets.zuhof.com/#Trim(q_scItems_SKU.decryptedSKU)#a.jpg" width="75"><BR>
            <A HREF ="##" onclick="top.frame_local.location.href = 'http://52.226.68.22/admin2.0/xmlFactory/pricing_slowLoop.cfm?thksSKU=<CFOUTPUT>#vc_SellerSKU#</CFOUTPUT>';">slowLoop</A>
        </TD>
        <TD></TD>
        <TD NOWRAP VALIGN="top" STYLE="font-family:tahoma;font-size:10px">

            <CFIF bhs>
                user:
                #vc_firstName#	#vc_lastName#<BR>
                #vc_phone2#<BR><BR>
            <CFELSEIF amzSC>
                <STYLE>.dates{padding:0;font-family:tahoma;font-size:10px}</STYLE>
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" width="100%">
                    <TR><TD CLASS="dates">Purchase                     <TD CLASS="dates" align="right">#Mid(q_singleStuff.dt_PurchaseDate,        6,11)#</TD></TR>
                    <TR><TD CLASS="dates">EarliestShip                 <TD CLASS="dates" align="right">#Mid(q_singleStuff.dt_EarliestShipDate,    6,11)#</TD></TR>
                	<TR><TD CLASS="dates">LatestShip                   <TD CLASS="dates" align="right">#Mid(q_singleStuff.dt_LatestShipDate,      6,11)#</TD></TR>
                	<TR><TD CLASS="dates">EarliestDelivery&nbsp;&nbsp; <TD CLASS="dates" align="right">#Mid(q_singleStuff.dt_EarliestDeliveryDate,6,11)#</TD></TR>
                    <TR><TD CLASS="dates">LatestDelivery               <TD CLASS="dates" align="right">#Mid(q_singleStuff.dt_LatestDeliveryDate,  6,11)#</TD></TR>
                    <TR><TD CLASS="dates">LastUpdate                   <TD CLASS="dates" align="right">#Mid(q_singleStuff.dt_LastUpdateDate,      6,11)#</TD></TR>
                </TABLE>
            <CFELSEIF ebay>
                user: #q_singleStuff.vc_UseriD#<BR>
                item ## #q_singleStuff.vc_itemNumber#<BR>
                paypal trans. ID: #q_singleStuff.vc_PayPalTransactionID#<BR>
                feedback: #q_singleStuff.vc_FeedbackReceived#<BR>
            <CFELSE>
             old amz merch?
            </CFIF><I>#vc_firstName# </I><BR>#vc_phone2#<BR>
            <SPAN STYLE="color:navy">Click box to copy ENTIRE name <BR>
            & address:</SPAN>
            <textarea ONCLICK="copyToClipBoard(this)" STYLE="width:75;height:12;font-size:10px;border:1px solid navy" TITLE="click here to copy ENTIRE address"><CFIF vc_s_company IS ''><CFSET thisCustomerName = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)><CFSET thisAttentionTo = ""><CFELSE><CFSET thisCustomerName = UCase(vc_s_company)><CFSET thisAttentionTo = UCase(vc_s_namefirst) & " " & UCase(vc_s_namelast)></CFIF>#Trim(thisCustomerName)##chr(13)#
<CFIF thisAttentionTo NEQ "">#thisAttentionTo##chr(13)#
</CFIF>
#UCase(vc_s_address1)##chr(13)#
<CFIF vc_s_address2 EQ "">
<!--- #vc_phone##chr(13)# --->
<CFELSE>
#UCase(vc_s_address2)##chr(13)#
</CFIF>
#UCase(Replace(vc_s_city,".","","all"))# #Replace(vc_s_state,".","","all")# <CFIF Len(vc_s_zipcode) IS 4><CFSET vc_s_zipcode = "0" & vc_s_zipcode></CFIF>#vc_s_zipcode##chr(13)#
<!--- <CFIF vc_s_address2 NEQ ""> --->
#phoneFormat(vc_phone2)#
<!--- </CFIF> ---></textarea><BR>



            <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="#vc_email#" STYLE="border:0px;font-family:tahoma;font-size:10px;padding:0px;width:160"><BR>
            <BR><A HREF="https://sellercentral.amazon.com/gp/orders-v2/contact?orderID=#thisInvoiceNumber#">send</A><SPAN STYLE="color:gray">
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
        <CFSET vc_s_address2    = REReplacenocase(vc_s_address2,   "['""]","_","all")><!--- 
                    <IFRAME ID="iframe_checkIfOrderAlreadyPlaced" SRC="blank.htm" TITLE="The Famous Recipe" WIDTH="0" HEIGHT="0" FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME> --->
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                <TR>
                    <TD CLASS="addressHeaders">PO:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="rakPO" ID="rakPO" VALUE="#rakPO#" READONLY CLASS="address" onClick="copyToClipBoard(this);document.getElementById('iframe_checkIfOrderAlreadyPlaced').src='admin_checkIfOrderAlreadyPlaced.cfm?ordernumber=#thisInvoiceNumber#';"></TD>
                </TR>
                <TR>
                    <TD CLASS="addressHeaders">Cust. Name:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="company" ID="company" VALUE="#REReplaceNoCase(thisCustomerName, "[^[:alnum:]]", " ", "ALL")#" READONLY CLASS="address" onClick="copyToClipBoard(this);document.getElementById('iframe_checkIfOrderAlreadyPlaced').src='admin_checkIfOrderAlreadyPlaced.cfm?ordernumber=#thisInvoiceNumber#';"<CFIF Len(thisCustomerName) GT 30> STYLE="border:1px dotted ##FF0000"</CFIF>></TD>
                </TR>

                <TR>
                    <TD CLASS="addressHeaders">Attn. To:</TD>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="name" ID="name" VALUE="#thisAttentionTo#" READONLY CLASS="address" onClick="copyToClipBoard(this)<!---;alert('111111If this is the customer\'s name, enter it in \'Customer Name\'')--->"<CFIF Len(thisAttentionTo) GT 30> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                </TR>
                <TR>
                    <TD CLASS="addressHeaders">Address 1:</TD>
                    <CFSET vc_s_address1 = Replace(vc_s_address1,"."," ","all")>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="address1" ID="address1" VALUE="#UCase(Replace(vc_s_address1,","," "))#" READONLY CLASS="address" onClick="copyToClipBoard(this)"<CFIF Len(vc_s_address1) GT 30> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                </TR>

                    <TR>
                        <TD CLASS="addressHeaders">Address 2:</TD>
                        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="address2" ID="address2" VALUE="#UCase(vc_s_address2)#" READONLY CLASS="address" onClick="copyToClipBoard(this)<!---;alert('33333If this is a STE, APT ## etc, enter it to the right of \'Address 1\'.')--->"<CFIF Len(vc_s_address2) GT 30> STYLE="border:2px solid ##FF0000"</CFIF>></TD>
                    </TR>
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
                    <CFSET vc_s_zipcode = Left(vc_s_zipcode,5)>
                    <TD CLASS="addressCells"><INPUT TYPE="text" NAME="zip" ID="zip" VALUE="#vc_s_zipcode#" READONLY CLASS="address" onClick="copyToClipBoard(this)"></TD>
                </TR>
                       <TR>                <!---
                        <CFSET phone_formated = "(" & Mid(vc_phone,  1,  3) & ") " & Mid(vc_phone,  5,  8) > --->
                        <TD CLASS="addressHeaders">phone</TD>
                        <TD CLASS="addressCells"><INPUT TYPE="text" NAME="phone" ID="phone" VALUE="(#vc_phone2#" READONLY CLASS="address" onClick="copyToClipBoard(this)<!---;alert('22222Enter this phone number to the right of \'Customer Name\' if it fits.')--->"></TD>
                    </TR>
            </TABLE></TD>
    </TR>
    </TABLE>
</CFOUTPUT>
<!--- END NAME, ADDRESS, etc ============================================== --->


<!--- tickets, referer ---------------------------------------------------- --->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" style="border-collapse:collapse;">
    <TR>
        <TD style="background-color:e5ffec;padding:0 0 0 0;"><!--- first --->
    <IFRAME ID="iframe_pre" 
        SRC="http://52.226.68.22/admin_cerberusTicket_cerb4.cfm?email=<CFOUTPUT>#vc_phone2#</CFOUTPUT>" 
        TITLE="The Famous Recipe 2" WIDTH="260" HEIGHT="12" 
        FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" 
        MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME></TD>
    </TR>
</TABLE>




<CFOUTPUT>
    <TABLE CELLPADDING="0" CELLSPACING="1" BORDER="0" WIDTH="1">
        <TR>
            <TD NOWRAP>
                <INPUT TYPE="checkbox" NAME="checkBox_orderPlaced"      VALUE="1"<CFIF q_orderDetails.b_orderPlaced EQ 1> CHECKED CLASS="checkedCheckbox"</CFIF> ONCLICK="rememberToSave()" TABINDEX="4">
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
                completed/closed</TD>
            <TD NOWRAP STYLE="font-size:10px;font-family:tahoma">
                Image:
                <CFIF bhs>
                    <A HREF="" TARGET="frame_local">bhs</A>
                    = acenet?
                <CFELSEIF ebay>
                    <A HREF="">ebay</A>
                    =
                    <A HREF="" TARGET="frame_local">bhs</A>?
                <CFELSE><!--- amz sc--->
                    <A HREF="" TARGET="frame_local">amazon</A>
                    =
                    <A HREF="" TARGET="frame_local">bhs</A>?
                </CFIF><BR>
                <INPUT TYPE="radio" NAME="radio_image" VALUE="yes" ONCLICK="rememberToSave()">yes<BR>
                <INPUT TYPE="radio" NAME="radio_image" VALUE="no" ONCLICK="rememberToSave()">no</TD>
        </TR>
    </TABLE>


    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
        <TR>
            <TD>
                <TEXTAREA NAME="textArea_notes" ID="textArea_notes" CLASS="notes" WRAP="soft" ONCLICK="rememberToSave()" TABINDEX="5">#q_orderDetails.vc_notes#</TEXTAREA></TD>
            <TD NOWRAP style=font-size:9px><!---
            <CFIF blockSaveButton IS "no"> --->
                <INPUT TYPE="Submit" VALUE="save" STYLE="width:50;height:50" TABINDEX="6"><BR>
                ins:    #q_orderDetails.dt_thisInserted#<BR>
                placed: #q_orderDetails.dt_dateOrderPlaced#<BR>
                upd:    #q_orderDetails.dt_thisUpdated#<BR><!---
            <CFELSE>
                <DIV STYLE="width:50;height:50;font-weight:bold;color:red;text-align:red;border:1px solid red;background-color:FFFFCC">#invoiceOwner#<BR>is<BR>editing</DIV>
            </CFIF> ---></TD>
        </TR>
</FORM>
    </TABLE>
</CFOUTPUT><!--- 
<SPAN  style="font-size:9px">flushing</SPAN> --->
<CFFLUSH>
<!--- --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
SOL start          =============================================================================
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->

<CFQUERY NAME="q_getAllInfo" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings
    WHERE 

    --     vc_customerPON    = '#Left(thisInvoiceNumber,10)#'
    -- OR  vc_commentsStorePON LIKE '#thisInvoiceNumber#%'
        Right(vc_customerPON,9)      = '#Right(thisInvoiceNumber,9)#'
    OR  Right(vc_commentsStorePON,9) = '#Right(thisInvoiceNumber,9)#'
</CFQUERY>
<!--- why the fuck is this repeated here?!? ---><!--- 
<CFQUERY NAME="q_getAllInfo2" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings
    WHERE vc_customerPON = '#Left(thisInvoiceNumber,12)#'
    OR vc_commentsStorePON LIKE '#thisInvoiceNumber#%'
    ORDER BY dt_createDate DESC
</CFQUERY> ---><!---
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
            	<TD STYLE="font-size:10px">OrderNum</TD>
  <!--- new ---><TD STYLE="font-size:10px">aceInvoiceNumber_acenet</TD>
                <TD STYLE="font-size:10px">ShippingMethod</TD>
                <TD STYLE="font-size:10px">UPSCode</TD>

                <TD STYLE="font-size:10px">TotalCost</TD>
                <TD STYLE="font-size:10px">ShippingPickupInfo</TD>


            	<TD STYLE="font-size:10px">CommentsStorePON</TD>
            	<TD STYLE="font-size:10px">LogonID</TD>

  <!--- new ---><TD STYLE="font-size:10px">invoiceDate</TD>
  <!--- new ---><TD STYLE="font-size:10px">upsOrdNum</TD>

            	<TD STYLE="font-size:10px">vc_aceInvoiceNumber_generated</TD>
            </TR>
    <CFOUTPUT QUERY="q_getAllInfo">
        <CFIF Len(vc_customerPON) GT 0>
             <SCRIPT>
                   document.body.style.background = 'yellow';
                window.setTimeout("chBackColor()",10000);
             </SCRIPT>
        </CFIF>    
                        <TR>
                            <TD style="background-color:yellow">#vc_customerPON#</TD>
                            <TD>#vc_stockNumber#</TD>
                        	<TD>#ch_rsc#</TD>

                        	<TD>#in_ordQty#</TD>
                        	<TD>#DateFormat(dt_createDate,"m/d/yy")#</TD>
                        	<TD>#DateFormat(dt_ExtractDate,"m/d/yy")#</TD>

                        	<TD NOWRAP>
                                <CFIF Len(Trim(ch_upsTrackingN)) GT 0>
									<A HREF="admin_enterTrackingNumber.cfm?thisSOAid=#pk_specialOrderListingID#&thisTnNotes=#ch_upsTrackingN#" TITLE="edit" TARGET="frame_local">e</A><!--- 
                                    <A HREF="http://wwwapps.ups.com/WebTracking/track?track=yes&trackNums=#Left(ch_upsTrackingN,18)#" TARGET="_blank">#ch_upsTrackingN#</A> --->
                                    <A HREF="https://www.fedex.com/apps/fedextrack/?tracknumbers=#Left(ch_upsTrackingN,18)#" TARGET="_blank">#ch_upsTrackingN#</A>
                                <CFELSE>
                                    <SPAN STYLE="color:gray;font-size:10px">none yet, <A HREF="admin_enterTrackingNumber.cfm?thisSOAid=#pk_specialOrderListingID#&thisTnNotes=7432" STYLE="color:gray" TARGET="frame_local">enter one</A></SPAN>
                                </CFIF></TD>
                            <TD>#ch_orderNumber#</TD>
              <!--- new ---><TD>#vc_aceInvoiceNumber_acenet#</TD>
                            <TD>#vc_shippingMethod#</TD>
                            <TD>#ch_upsCode#</TD>

                            <TD>#sm_totalCost#</TD>
                            <TD>#vc_shippingPickupInfo#</TD>


                            <TD>#vc_commentsStorePON#</TD>
                            <TD>#vc_logonID#</TD>

              <!--- new ---><TD>#DateFormat(dt_invoiceDate,"m/d/yy")#</TD>
              <!--- new ---><TD>#si_upsOrdNum#</TD>

                            <TD>#vc_aceInvoiceNumber_generated#</TD>
                        </TR>
    </CFOUTPUT>
</TABLE>
<!--- --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
SOL end            =============================================================================
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ ---><!---
<CFDUMP VAR="#q_getAllInfo#" LABEL="SOA" EXPAND="No"> --->
<!--- --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
statements start   =============================================================================
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->
<!---for check statement--->
<CFQUERY NAME="q_checkStatement" DATASOURCE="#application.bhsOrderInfo1#"<!--- CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#"--->>
        SELECT *
        FROM tb_statements
        WHERE 
        -- purchaseOrderNum = '#Left(thisInvoiceNumber,10)#'
        --   OR tonyComment =       '#thisInvoiceNumber#'
        --   OR tonyComment = '#Left(thisInvoiceNumber,10)#'
             Right(purchaseOrderNum,9) = '#Right(thisInvoiceNumber,9)#'
          OR Right(tonyComment     ,9) = '#Right(thisInvoiceNumber,9)#'
        ORDER BY processedDate



</CFQUERY>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0"><TR>
	<TD CLASS=TDstatement TITLE="chargesAndCredits">+/-</TD>
    <TD CLASS=TDstatement TITLE="chargesAndCredits0">cost</TD>
    <TD CLASS=TDstatement TITLE="freight">shipping</TD>
    <TD CLASS=TDstatement TITLE="paymentDueDate">payDueDate</TD>
    <TD CLASS=TDstatement TITLE="processedDate">procDate</TD>
    <TD CLASS=TDstatement TITLE="purchaseOrderNum">po##</TD>
    <TD CLASS=TDstatement TITLE="invoiceNumber">invNumber</TD>
    <TD CLASS=TDstatement TITLE="vendorNameOrDesc">vendorNameOrDesc</TD>
    <TD CLASS=TDstatement TITLE="tonyComment">tony</TD>
    <TD CLASS=TDstatement TITLE="aceDocNum">aceDocNum</TD>
    <TD CLASS=TDstatement TITLE="vendorNum">VN</TD>
    <TD CLASS=TDstatement TITLE="microIndexNum">MIM</TD>
    <TD CLASS=TDstatement TITLE="asterisk">a</TD>
    <TD CLASS=TDstatement TITLE="j">j</TD>
	<TD CLASS=TDstatement TITLE="lineAmtPaid">LAP</TD>
	<TD CLASS=TDstatement TITLE="openAmt">OA</TD>
	<TD CLASS=TDstatement TITLE="comments">comn.</TD>
	<TD CLASS=TDstatement TITLE="o">o</TD>
	<TD CLASS=TDstatement TITLE="p">p</TD>
	<TD CLASS=TDstatement TITLE="q">q</TD>
	<TD CLASS=TDstatement TITLE="isBHS">isBHS</TD></TR>
<CFOUTPUT QUERY="q_checkStatement"><TR>
	<TD CLASS=TDstatement ALIGN="right">#DecimalFormat(chargesAndCredits)#</TD>
    <TD CLASS=TDstatement>#DecimalFormat(chargesAndCredits0)#</TD>
    <TD CLASS=TDstatement>#DecimalFormat(freight)#</TD>
    <TD CLASS=TDstatement>#DateFormat(paymentDueDate,'m/d/yy')#</TD>
    <TD CLASS=TDstatement>#DateFormat(processedDate,'m/d/yy')#</TD>
    <TD CLASS=TDstatement>#purchaseOrderNum#</TD><!--- 
    <TD CLASS=TDstatement><A HREF="https://obdocs.aceservices.com/ACENETPrintV2/Viewer.aspx?KT110=09053&cqid=125&KT205=#invoiceNumber#">#invoiceNumber#</A></TD> --->
    <CFSET thisStatementDate = DateFormat(DateAdd("D",-10,paymentDueDate),"yymmdd")>
    <TD CLASS=TDstatement><A HREF="http://assets.buyhardwaresupplies.com/statements/invoices/#thisStatementDate#/#invoiceNumber#.pdf">#invoiceNumber#</A></TD>
    <TD CLASS=TDstatement>#vendorNameOrDesc#</TD>
    <TD CLASS=TDstatement>#tonyComment#</TD>
    <TD CLASS=TDstatement>#aceDocNum#</TD>
    <TD CLASS=TDstatement>#vendorNum#</TD>
    <TD CLASS=TDstatement>#microIndexNum#</TD>
    <TD CLASS=TDstatement>#asterisk#</TD>
    <TD CLASS=TDstatement>#j#</TD>
	<TD CLASS=TDstatement ALIGN="right">#DecimalFormat(lineAmtPaid)#</TD>
	<TD CLASS=TDstatement ALIGN="right">#DecimalFormat(openAmt)#</TD>
	<TD CLASS=TDstatement>#comments#</TD>
	<TD CLASS=TDstatement>#o#</TD>
	<TD CLASS=TDstatement>#p#</TD>
	<TD CLASS=TDstatement>#q#</TD>
	<TD CLASS=TDstatement>#isBHS#</TD></TR>
</CFOUTPUT>
</TABLE>

<!--- --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
statements end     =============================================================================
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->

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
            <A HREF="admin_ordersList2.0.cfm?filter=openOnly&daysBack=10" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Open Orders">OO</A>&nbsp;
            <A HREF="admin_ordersList2.0.cfm?filter=actionNeeded" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Action Needed">AN</A>&nbsp;
            <A HREF="admin_ordersList2.0.cfm?filter=checkTransit" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Check Transit">CT</A>&nbsp;
            <A HREF="admin_ordersList2.0.cfm?filter=doClaim" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv" TITLE="load amz Do Claim">DC</A><BR>


            <A HREF="admin_ordersList_ebay.cfm?filter=openOnly&daysBack=90" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">load EBAY "open only" list</A><BR>
            <A HREF="admin_ordersList_ebay.cfm?filter=actionNeeded&daysBack=90" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">action needed EBAY</A><BR>
            <A HREF="admin_ordersList2.0.cfm?filter=openOnly&expeditedOnly=yes" TARGET="frame_list" STYLE="color:black" CLASS="linksInDiv">load "expedited only" list</A><BR>

            <A HREF="http://buyhardwaresupplies.com/admin_ordersList_csBHS_temp.cfm" TARGET="frame_list" STYLE="color:gray" CLASS="linksInDiv">check statment BHS</A><BR>
            <A HREF="admin_ordersList2.0.cfm?filter=checkStatement&daysBack=90" TARGET="frame_list" STYLE="color:gray" CLASS="linksInDiv">check statment AMZ</A><BR>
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
            <A HREF="admin_getAllInfo.cfm?customerPON=#rakPO#" TARGET="frame_local" CLASS="linksInDiv">all info</A><BR>
            <A HREF="admin_noUPStrackingnumber2.cfm" TARGET="frame_local" CLASS="linksInDiv">no ups</A><BR>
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
&emailContent_body=Dear%20Mxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxx%20been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%20have%20voided%20the%20transaction.%20You%20will%20not%20see%20a%20charge%20on%20your%20credit%20card%20statement.  (I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.)%0D%0A%0D%0AHowever, if you're interested, we do have these similar items in stock:%0D%0A%0D%0Ahttp://buyhardwaresuppxxxxxxxxxxxxxx%0D%0A%0D%0AI hope there's one that suits your needs.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued bhs void</A><BR>

(4)<!---discontinued, bhs refund  --->   
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(4) discontinued bhs refund
&instructions=Try to void the transaction first. If you CAN void it, use the %22cust canc bhs void%22 template instead.
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxxxxxxxxxx been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses.%20I%27ve%20issued%20you%20a%20full%20refund%20in%20the%20amount%20of%20%24#DecimalFormat(cust_totalPaid)#.%20It%20should%20appear%20on%20your%20credit%20card%20statement%20within%20the%20next%20couple%20business%20days.%0D%0A%0D%0AI%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued bhs refund</A><BR>

(5)<!---discontinued, bhs refund delayed --->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(5) discontinued bhs refund delayed
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Sorry%2C%20discontinued%20item%2C%20Order%20#thisInvoiceNumber#
&emailContent_body=Dear%20Mxxxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AI%27m%20terribly%20sorry%20but%20the%20%22#URLEncodedFormat(Replace(vc_header1,'"',"","all"))#%22%20you%20ordered%20haxxxxxxxxxxxxxxx been%20discontinued%20and%20we%20no%20longer%20have%20any%20in%20stock%20in%20any%20of%20our%20warehouses. I%20apologize%20the%20item%20hadn%27t%20been%20removed%20from%20our%20website%20in%20time.%0D%0A%0D%0AMay we send you XXXXXXXXXXXX instead?:%0D%0A%0D%0Ahttp://buyhardwaresupplxxxxxxxxxx%0D%0A%0D%0AIf not, I will issue you a full refund right away.  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
&signature=#signature#
">discontinued, bhs refund delayed</A><BR>

(6)<!---wants to return--->
<A CLASS="linksInDiv" TARGET="frame_local"
HREF="admin_emailTemplates.cfm?
title=(6) wants to return
&instructions=
&emailContent_toEmail=#vc_email#
&emailContent_subject=Returning%20Order%20#thisInvoiceNumber#
&emailContent_body=Hello%20Mxxxxxxxx.%20#makeTitleCase(vc_b_nameLast)#%2C%20%0D%0A%0D%0AYou may%20ship%20the%20%22#URLEncodedFormat(Replace(vc_header1,'"',"","all"))#%22%20to%3A%0D%0A%0D%0ABUY HARDWARE SUPPLIES%0D%0ARAN%3A%20B#Mid(thisInvoiceNumber,5,4)#QQR%0D%0A700%20OPA%20LOCKA%20BLVD%0D%0AOPA%20LOCKA%20FL%2033054%0D%0A%0D%0AWe%20will%20issue%20you%20a%20refund for the cost of the merchandise (shipping costs are not refunded) within 10 business days from the day your return is received.%0D%0A%0D%0AAlternately, would you consider keeping your order if we issued a $xxxxxx refund? (Perhaps you can find another use for it? or give it to a friend?)  Please let me know.  Thank you!%0D%0A%0D%0ASincerely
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
&emailContent_body=Sure%20thing.%20%20Please%20click%20here%20to%20track%20your%20order%3A%0D%0A%0D%0Ahttp%3A%2F%2Fwwwapps.ups.com%2FWebTracking%2Ftrack%3Ftrack%3Dyes%26trackNums%3D#q_getAllInfo.ch_upsTrackingN#%0D%0A%0D%0AYou%20can%20also%20use%20the%20following%20information%20if you need to call UPS or if%20the%20above%20link%20does%20not%20work%3A%0D%0A%0D%0Ahttp%3A//www.ups.com/index.html%0D%0ATracking %23%3A #q_getAllInfo.ch_upsTrackingN#%0D%0A1.800.742.5877%0D%0A%0D%0AThank%20you%20for%20your%20business!%0D%0A%0D%0A
&signature=#signature#
">tracking info</A><BR>


<A CLASS="linksInDiv" TARGET="_blank" HREF="https://docs.google.com/a/buyhardwaresupplies.com/Doc?docid=0AXAj_-V9xk5TZGM4cnR3NXhfNTYzZDVkbm16ZjU&hl=en">more...</A>
<BR><BR><BR><BR><BR><BR><BR><BR><!---
<A CLASS="linksInDiv" TARGET="_blank" HREF="file://spring07a/ConS07a/T/buyHardwareSupplies/employees/employeeFolders/sharedFiles/tasks.html">tasks(local)</A>
<A CLASS="linksInDiv" TARGET="_blank" HREF="http://162.255.137.100/sharedFiles/tasks.html">tasks</A>--->
<A CLASS="linksInDiv" TARGET="_blank" HREF="https://docs.google.com/a/buyhardwaresupplies.com/Doc?docid=0AXAj_-V9xk5TZGM4cnR3NXhfNTY3ZzhycWM0ZDg&hl=en">tasks</A>
<br /><br />
<A HREF="http://goo.gl/2r9EDe" TARGET="_blank">RSC map</A><BR><BR>

<A HREF="https://www.upsfreight.com/shipping/tracking/Index.aspx">upsfreight</A><BR>
<A HREF="http://www.peninsulatruck.com/Tools/Track.aspx">peninsulatruck</A><BR>
<A HREF="https://www.daytonfreight.com">daytonfreight</A><BR>
<A HREF="https://www.saia.com/home">saia</A><BR>
<A HREF="http://www.mtsfreight.com/cgi-bin/wbprotrk">mtsfreight</A><BR>
<A HREF="https://app.ltl.xpo.com/appjs/tracking/##/tracking">xpo</A><BR>
<A HREF="https://https://my.yrc.com/tools/track/shipments?referenceNumberType=PO">yrc</A><BR>
<A HREF="http://www.fedexfreight.fedex.com/ca_english/tracking/">fedexfreight</A><BR>
<A HREF="http://speedeedelivery.com/track-a-shipment/">speedeedelivery</A><BR>
<A HREF="https://www.aduiepyle.com/ltl/ShipmentTracking">aduiepyle</A><BR>






    </TD>
</TR></TABLE>
</DIV>
</CFOUTPUT>
<!--- 
<SCRIPT>
    // top.frame_local.location.href = 'http://52.226.68.22/admin2.0/xmlFactory/pricing_slowLoop.cfm?thksSKU=<CFOUTPUT>#vc_SellerSKU#</CFOUTPUT>';
    top.frame_local.location.href = 'http://52.226.68.22/rakuten2.0/price_rak_lookup.cfm?thisSKU=<CFOUTPUT>#Trim(q_scItems_SKU.decryptedSKU)#</CFOUTPUT>';
</SCRIPT> --->
                                <CFIF NOT isDefined("URL.dontLoad")>
                                    <SCRIPT>
    top.frame_local.location.href = 'http://52.226.68.22/rakuten2.0/price_rak_lookup.cfm?thisSKU=<CFOUTPUT>#Trim(q_scItems_SKU.decryptedSKU)#</CFOUTPUT>';
                                    </SCRIPT>
                                </CFIF></TD>


</BODY>
