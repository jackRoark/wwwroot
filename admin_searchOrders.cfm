<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              4/12/19 3:45A Friday
                    added general search that queries SOL, statements, rak orders
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFPARAM NAME="customerPON" DEFAULT="">
<CFPARAM NAME="stockNumber" DEFAULT="">
<CFPARAM NAME="ordQty" DEFAULT="">
<CFPARAM NAME="createDate_left" DEFAULT="">
<CFPARAM NAME="createDate_right" DEFAULT="">
<CFPARAM NAME="upsTrackingN" DEFAULT="">
<CFPARAM NAME="totalCost" DEFAULT="">
<CFPARAM NAME="shippingPickupInfo" DEFAULT="">
<CFPARAM NAME="orderNumber" DEFAULT="">
<CFPARAM NAME="logonID" DEFAULT="">
<CFPARAM NAME="aceInvoiceNumber" DEFAULT="">
<!--- how the fuck was this supposed to work?
<CFIF IsDefined("URL.amzOrderNumberShortOrLong")>
    <CFQUERY NAME="q_searchSOA" DATASOURCE="#application.bhsOrderInfo1#" cachedwithin="#CreateTimeSpan(0,2,0,0)#">
        SELECT *
        FROM tb_specialOrderListings
        WHERE 1 = 1
            
        <CFIF FORM.customerPON NEQ "">
            AND (
                    vc_customerPON      LIKE '%#Trim(FORM.customerPON)#%' OR 
                    vc_commentsStorePON LIKE '%#Trim(FORM.customerPON)#%'

                )
        </CFIF>
    </CFQUERY>
</CFIF>     --->
<CFIF IsDefined("URL.amzOrderNumberShortOrLong")>
    <CFQUERY NAME="q_searchSOA" DATASOURCE="#application.bhsOrderInfo1#" cachedwithin="#CreateTimeSpan(0,2,0,0)#">
        SELECT *
        FROM tb_specialOrderListings
        WHERE
                    vc_customerPON      LIKE '%#Trim(URL.amzOrderNumberShortOrLong)#%' OR 
                    vc_commentsStorePON LIKE '%#Trim(URL.amzOrderNumberShortOrLong)#%'
    </CFQUERY>
    <CFIF q_searchSOA.RecordCount EQ 0>
        <SPAN STYLE="color:red"><B><CFOUTPUT>|#URL.amzOrderNumberShortOrLong#| returned jack shit</CFOUTPUT></B></SPAN>
    </CFIF>    
</CFIF>    

<CFIF IsDefined("FORM.customerPON")>
    <CFQUERY NAME="q_searchSOA" DATASOURCE="#application.bhsOrderInfo1#" cachedwithin="#CreateTimeSpan(0,2,0,0)#">
        SELECT *
        FROM tb_specialOrderListings
        WHERE 1 = 1
            
        <CFIF FORM.customerPON NEQ "">
            AND (
                    vc_customerPON      LIKE '%#Trim(FORM.customerPON)#%' OR 
                    vc_commentsStorePON LIKE '%#Trim(FORM.customerPON)#%'

                )
        </CFIF>
        <CFIF FORM.stockNumber NEQ "">
            AND vc_stockNumber LIKE '#Trim(FORM.stockNumber)#%'
        </CFIF>
        <CFIF FORM.ordQty NEQ "">
            AND in_ordQty = #Trim(FORM.ordQty)#
        </CFIF>
        
        <CFIF FORM.createDate_left NEQ "">
            AND dt_createDate > '#Trim(FORM.createDate_left)#'
        </CFIF>
        <CFIF FORM.createDate_right NEQ "">
            AND dt_createDate < '#Trim(FORM.createDate_right)#'
        </CFIF>
        <CFIF FORM.upsTrackingN NEQ "">
            AND ch_upsTrackingN LIKE '%#Trim(FORM.upsTrackingN)#%'
        </CFIF>   
         
        <CFIF FORM.totalCost NEQ "">
            AND sm_totalCost = #Trim(FORM.totalCost)#
        </CFIF>
        <CFIF FORM.shippingPickupInfo NEQ "">
            AND 
            (
            (vc_shippingPickupInfo LIKE '%#Trim(FORM.shippingPickupInfo)#%')
            OR (vc_name LIKE '%#Trim(FORM.shippingPickupInfo)#%')
            OR (vc_address1 LIKE '%#Trim(FORM.shippingPickupInfo)#%')
            OR (vc_address2 LIKE '%#Trim(FORM.shippingPickupInfo)#%')
            OR (vc_address3 LIKE '%#Trim(FORM.shippingPickupInfo)#%')
            )
        </CFIF>
        <CFIF FORM.orderNumber NEQ "">
            AND ch_orderNumber LIKE '%#Trim(FORM.orderNumber)#%'
        </CFIF>
        <CFIF FORM.logonID NEQ "">
            AND vc_logonID = '#Trim(FORM.logonID)#'
        </CFIF>
        <CFIF FORM.aceInvoiceNumber NEQ "">
            AND 
            (
               (vc_aceInvoiceNumber_acenet LIKE '%#Trim(FORM.aceInvoiceNumber)#%')
            OR (vc_customerPON             LIKE '%#Trim(FORM.aceInvoiceNumber)#%')
            OR (ch_orderNumber             LIKE '%#Trim(FORM.aceInvoiceNumber)#%')
            OR (vc_commentsStorePON        LIKE '%#Trim(FORM.aceInvoiceNumber)#%')
            )
        </CFIF><!--- 
        ORDER BY sm_totalCost --->
        ORDER BY dt_createDate
    </CFQUERY>
    
    <CFSET customerPON = "#Trim(FORM.customerPON)#">
    <CFSET stockNumber = "#Trim(FORM.stockNumber)#">
    <CFSET ordQty = "#Trim(FORM.ordQty)#">
    <CFSET createDate_left = "#Trim(FORM.createDate_left)#">
    <CFSET createDate_right = "#Trim(FORM.createDate_right)#">
    <CFSET upsTrackingN = "#Trim(FORM.upsTrackingN)#">
    <CFSET totalCost = #Trim(FORM.totalCost)#>
    <CFSET shippingPickupInfo = "#Trim(FORM.shippingPickupInfo)#">
    <CFSET orderNumber = "#Trim(FORM.orderNumber)#">
    <CFSET logonID = "#Trim(FORM.logonID)#">
    <CFSET aceInvoiceNumber = "#Trim(FORM.aceInvoiceNumber)#">
</CFIF>

<CFIF IsDefined("URL.generalSearch")>
    <CFSET generalSearch = Trim(URL.generalSearch)>
    <CFQUERY NAME="q_searchSOA" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT vc_customerPON
              ,vc_stockNumber
              ,ch_rsc
              ,in_ordQty
              ,dt_createDate
              ,dt_extractDate
              ,vc_shippingMethod
              ,ch_upsTrackingN
              ,sm_totalCost
              ,vc_shippingPickupInfo
              ,vc_aceInvoiceNumber_acenet
              ,ch_orderNumber
              ,vc_commentsStorePON
              ,vc_logonID
              ,b_tNrequestSent
              ,pk_specialOrderListingID
              ,dt_delivered
              ,vc_upsService
              ,vc_upsStatusType
        FROM tb_specialOrderListings
        WHERE dt_createDate > '8/1/18'
        AND (
            Right(vc_customerPON,9)        = Right('#generalSearch#',9) 
            OR 
            Right(vc_commentsStorePON,9)   = Right('#generalSearch#',9) 
            OR 
            ch_orderNumber                 = '#generalSearch#'
            OR
            vc_stockNumber                 = '#generalSearch#'
            OR 
            LEFT(vc_shippingPickupInfo,10) LIKE '%#generalSearch#%'
            OR
            vc_aceInvoiceNumber_acenet     = '#generalSearch#'
            )
        ORDER BY dt_createDate DESC
    </CFQUERY>
    <CFQUERY NAME="q_searchStatements" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT TOP (1000) paymentDueDate
            ,processedDate
            ,purchaseOrderNum
            ,invoiceNumber
            ,vendorNum
            ,microIndexNum
            ,vendorNameOrDesc
            ,tonyComment
            ,chargesAndCredits
            ,isBHS
            ,chargesAndCredits0
            ,freight
            ,fuelSurchage
            ,tax
            ,miscCharges
            ,pk_statementID
        FROM tb_statements
        WHERE RIGHT(purchaseOrderNum, 9) = RIGHT('#generalSearch#',9)
        OR    RIGHT(invoiceNumber   , 9) = RIGHT('#generalSearch#',9)
        OR    RIGHT(tonyComment     , 9) = RIGHT('#generalSearch#',9)
        ORDER BY processedDate DESC
    </CFQUERY>
    <CFQUERY NAME="q_searchRak" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT 
            Receipt_ID
            ,ListingID
            ,CAST(date_entered as datetime) as dt_
            ,ReferenceId
            ,Quantity
            ,Title
            ,Price
            ,Product_Rev
            ,Shipping_Cost
            ,Tax_Cost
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
        FROM dbo.tb_ordersRak
        WHERE RIGHT(Receipt_ID, 9)    = RIGHT('%#generalSearch#%',9)
        OR    ReferenceId             = '%#generalSearch#%'
        OR    Title                   LIKE '%#generalSearch#%'
        OR    RIGHT(Bill_To_Phone, 4) = '#generalSearch#'
        OR    Bill_To_Fname           LIKE '%#generalSearch#%'
        OR    Ship_To_Name            LIKE '%#generalSearch#%'
        ORDER BY dt_ DESC
    </CFQUERY>
    <CFDUMP VAR="#q_searchSOA#"        EXPAND="yes" LABEL="SOL"><BR>
    <CFDUMP VAR="#q_searchStatements#" EXPAND="yes" LABEL="statements"><BR>
    <CFDUMP VAR="#q_searchRak#"        EXPAND="yes" LABEL="rak orders">
 </CFIF>

<HEAD>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
<STYLE>INPUT{font-family:tahoma;font-size:11px}
    .TR_searchForm{background-color:white}
    .grayed{color:gray}
</STYLE>
</HEAD>
<CFIF IsDefined("FORM.customerPON") OR IsDefined("URL.amzOrderNumberShortOrLong")>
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
        <CFOUTPUT QUERY="q_searchSOA">
            
            <TR ONCLICK="this.style.backgroundColor = '##ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white'">
            <TD>
                (#CurrentRow#)<A HREF="admin_orders2.1.cfm?thisInvoiceNumber=#vc_commentsStorePON#&dontLoad" TARGET="frame_admin">#vc_customerPON#</A></TD>
            <TD><A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#vc_stockNumber#" TARGET="_blank">#vc_stockNumber#</A></TD>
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
            <TD>
                <A HREF="admin_orders2.1.cfm?thisInvoiceNumber=#vc_commentsStorePON#&dontLoad" TARGET="frame_admin">#vc_commentsStorePON#</A></TD>
            <TD>#vc_logonID#</TD>
            <TD>#vc_aceInvoiceNumber_acenet#</TD>
            </TR>

        </CFOUTPUT>
    </TABLE>
</CFIF>
<A HREF="admin_searchOrders.cfm" STYLE="color:red">new search</A>
<FORM METHOD="post">
<CFOUTPUT>
    <BR>
	<TABLE CELLPADDING="3" CELLSPACING="1" BORDER="0" BGCOLOR="cccccc">
		<TR>
			<TD COLSPAN="3" ALIGN="center" STYLE="background-color:ffefd5"><B>SEARCH: &nbsp;Special Order Listing (acenet2)</B><BR>(orders already placed)</TD>
		</TR>
		<TR STYLE="color:navy" class="TR_searchForm">
			<TD>&nbsp;</TD>
			<TD>
				&nbsp;</TD>
			<TD>example</TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>customerPON</TD>
			<TD>
				<INPUT TYPE="Text" NAME="customerPON" MAXLENGTH="19" VALUE="#customerPON#"></TD>
			<TD>50001165 or 058-3956907-2025126<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>stockNumber</TD>
			<TD>
				<INPUT TYPE="Text" NAME="stockNumber" MAXLENGTH="7" VALUE="#stockNumber#"></TD>
			<TD>2536985<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>ordQty</TD>
			<TD>
				<INPUT TYPE="Text" NAME="ordQty" VALUE="#ordQty#"></TD>
			<TD>12</TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>createDate_left</TD>
			<TD>
				<INPUT TYPE="Text" NAME="createDate_left" VALUE="#createDate_left#"></TD>
			<TD>4/3/06</TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>createDate_right</TD>
			<TD>
				<INPUT TYPE="Text" NAME="createDate_right" VALUE="#createDate_right#"></TD>
			<TD>5/4/07</TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>upsTrackingN</TD>
			<TD>
				<INPUT TYPE="Text" NAME="upsTrackingN" MAXLENGTH="18" VALUE="#upsTrackingN#"></TD>
			<TD>1Z7214710340700291<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>totalCost</TD>
			<TD>
				<INPUT TYPE="Text" NAME="totalCost" VALUE="#totalCost#"></TD>
			<TD>2.99<SPAN CLASS="grayed"> (total cost for a single line)</SPAN></TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>customer name or address</TD>
			<TD>
				<INPUT TYPE="Text" NAME="shippingPickupInfo" VALUE="#shippingPickupInfo#"></TD>
			<TD><SPAN CLASS="grayed">any part</SPAN></TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>orderNumber</TD>
			<TD>
				<INPUT TYPE="Text" NAME="orderNumber" VALUE="#orderNumber#"></TD>
			<TD>R0860905300031<SPAN CLASS="grayed"> (partial ok)</SPAN></TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>logonID</TD>
			<TD>
				<INPUT TYPE="Text" NAME="logonID" VALUE="#logonID#"></TD>
			<TD>hfloyd OR profit11</TD>
		</TR>
		<TR class="TR_searchForm">
			<TD>aceInvoiceNumber<br />
				vc_aceInvoiceNumber_acenet<br />
				vc_customerPON<br />
				ch_orderNumber<br />
				vc_commentsStorePON
				</TD>
			<TD valign=top>
				<INPUT TYPE="Text" NAME="aceInvoiceNumber" VALUE="#aceInvoiceNumber#"></TD>
			<TD valign=top>09053C6R31</TD>
		</TR>
		<TR class="TR_searchForm">
			<TD></TD>
			<TD ALIGN="center">
				<INPUT TYPE="Submit" VALUE="search"></TD>
			<TD></TD>
		</TR>
	</TABLE>
</CFOUTPUT>
</FORM>
