<!--- ==========================================================================

Template:           admin_ordersList2.0.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               zuhof/amz
Date:               11/28/17 2:05A Tuesday

Description:        

Notes:              from admin_ordersList.cfm
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="URL.filter" DEFAULT="none" TYPE="string">
<CFPARAM NAME="URL.daysBack" DEFAULT="10">
<CFPARAM NAME="URL.expeditedOnly" DEFAULT="no">


<!---create a virtual query to be poplulated from two regular queries--->        
<CFSET q_invoiceNumbersDates = QueryNew("invoiceNumber,dateOrder")>   

<!--- amz1 ---><!--- 
<CFQUERY NAME="q_amzInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_amazonOrders
    <CFIF URL.daysBack IS "7">
        WHERE dt_dateOrder > #DateAdd("D",-7,Now())#
    <CFELSEIF URL.daysBack IS "14">
        WHERE dt_dateOrder > #DateAdd("D",-14,Now())#
    <CFELSEIF URL.daysBack IS "30">
        WHERE dt_dateOrder > #DateAdd("D",-30,Now())#
    <CFELSEIF URL.daysBack IS "60">
        WHERE dt_dateOrder > #DateAdd("D",-60,Now())#
    <CFELSEIF URL.daysBack IS "90">
        WHERE dt_dateOrder > #DateAdd("D",-90,Now())#
    <CFELSEIF URL.daysBack IS "1">
        WHERE dt_dateOrder > #DateAdd("D",-1,Now())#
    </CFIF>
</CFQUERY>
<CFOUTPUT QUERY="q_amzInvoices">
    <CFSET QueryAddRow(q_invoiceNumbersDates)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "invoiceNumber",  vc_orderNumberAMZ)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder", dt_dateOrder)>
</CFOUTPUT> --->

<!--- bhs ---><!--- 
<CFQUERY NAME="q_bhsInvoices" DATASOURCE="#application.bhs_cart1#">
	SELECT *
	FROM tb_invoices
    WHERE pk_invoice_id > 50001148
    <CFIF URL.daysBack IS "7">
        AND dt_order > #DateAdd("D",-7,DateFormat(Now(),'yyyy-mm-dd 00:00:00.0'))#
    <CFELSEIF URL.daysBack IS "14">
        AND dt_order > #DateAdd("D",-14,Now())#
    <CFELSEIF URL.daysBack IS "30">
        AND dt_order > #DateAdd("D",-32,Now())#
    <CFELSEIF URL.daysBack IS "60">
        AND dt_order > #DateAdd("D",-60,Now())#
    <CFELSEIF URL.daysBack IS "90">
        AND dt_order > #DateAdd("D",-90,Now())#
    <CFELSEIF URL.daysBack IS "90">
        WHERE dt_order > #DateAdd("D",-120,Now())#
    </CFIF>
</CFQUERY>
<CFOUTPUT QUERY="q_bhsInvoices">
    <CFSET QueryAddRow(q_invoiceNumbersDates)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "invoiceNumber",  ToString(pk_invoice_id))><!---match two data types--->
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder",          dt_order)>
</CFOUTPUT> --->

<!--- seller central --->
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_mwsOrders--, tb_specialOrderListings 
    <CFIF URL.daysBack IS "7">
        WHERE dt_PurchaseDate > #DateAdd("D",-7,Now())#
    <CFELSEIF URL.daysBack IS "14">
        WHERE dt_PurchaseDate > #DateAdd("D",-14,Now())#
    <CFELSEIF URL.daysBack IS "30">
        WHERE dt_PurchaseDate > #DateAdd("D",-30,Now())#
    <CFELSEIF URL.daysBack IS "60">
        WHERE dt_PurchaseDate > #DateAdd("D",-60,Now())#    
    <CFELSEIF URL.daysBack IS "90">
        WHERE dt_PurchaseDate > #DateAdd("D",-90,Now())#
    <CFELSEIF URL.daysBack IS "120">
        WHERE dt_PurchaseDate > #DateAdd("D",-120,Now())#
    <CFELSE>
        WHERE dt_PurchaseDate > #DateAdd("D",-80,Now())#
    </CFIF>
    <CFIF URL.expeditedOnly IS "yes">
        AND (
               vc_ShipmentServiceLevelCategory = 'Expedited'
            OR vc_ShipmentServiceLevelCategory = 'SecondDay'
            )
    </CFIF>
    AND vc_OrderStatus <> 'Pending'

--     <!--- special --->
--     AND dt_createDate > '12/07/17'
-- AND ch_upsTrackingN = 'notShipped'
-- AND vc_commentsStorePON NOT IN(
--     '113-4036023-7010656',
--     '113-8290546-7156264',
--     '112-6840555-8408240',
--     '111-0016327-8298640'
-- )
--    AND ch_AmazonOrderID = vc_commentsStorePON
--ORDER BY vc_stockNumber DESC, dt_createDate ASC
</CFQUERY>
<CFOUTPUT QUERY="q_scInvoices"><!--- 
     <CFSET scDate_ISO = "#dt_PurchaseDate#">
     <CFSET timeZoneAugend = Mid(scDate_ISO,  22, 1) - 3>
     <CFSET scDate_USA = ReplaceList(scDate_ISO, "T,-07:00,-08:00,+00:00",  " ")>
     <CFSET scDate_EST = DateAdd("H",  -timeZoneAugend, scDate_USA)> --->
     <CFSET scDate_bhs_date = DateFormat(dt_PurchaseDate,  "m/d/yyyy")>
     <CFSET scDate_bhs_time = TimeFormat(dt_PurchaseDate,  "h:mm:ss tt")>
     <CFSET scDate_bhs = DateFormat(scDate_bhs_date & " " & scDate_bhs_time,"yyyy-mm-dd hh:mm:ss")>
     
    <CFSET QueryAddRow(q_invoiceNumbersDates)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "invoiceNumber",  ch_AmazonOrderID)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder", dt_PurchaseDate)>
</CFOUTPUT>



<!---sort the virtual query (q of q )--->
<CFQUERY NAME="q_sort" DBTYPE="query">
    SELECT *
        FROM q_invoiceNumbersDates
           ORDER BY dateOrder DESC
</CFQUERY>

<STYLE>
    BODY{margin:0 0 0 0}
    TD,A,.s{font-family:tahoma, verdana;font-size:10px;color:black;text-decoration:none}
    A:hover{color:red}
    .dots{;position:relative;left:4}
    .columnHeaders{text-decoration:none}
    A.columnHeaders:hover{color:red}
</STYLE>
<SPAN CLASS="s" STYLE="color:green">
    days back: <CFOUTPUT>#URL.daysBack#</CFOUTPUT><BR>
    filter: <CFOUTPUT>#URL.filter#</CFOUTPUT><BR>
    filter: <CFOUTPUT>#URL.expeditedOnly#</CFOUTPUT></SPAN><BR><!--- 
        <A HREF="?filter=openOnly&daysBack=90">open only</A><BR>
        <A HREF="?filter=openOnly&expeditedOnly=yes" STYLE="color:red;font-weight:bold">expeditedOnly</A><BR> --->
        <A HREF="?filter=doClaim&daysBack=30">doClaim<BR><!--- 
        <A HREF="?filter=scOnly&daysBack=30">scOnly<BR> --->
        <A HREF="?daysBack=1">1</A>
        <A HREF="?daysBack=7">7</A>
        <A HREF="?daysBack=14">14</A>
        <A HREF="?daysBack=30">30</A>
        <A HREF="?daysBack=60">60</A>
        <A HREF="?daysBack=90">90</A><!---
        <A HREF="?daysBack=120">120</A>
        <A HREF="?daysBack=all">all</A>--->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <!---order placed--->
    	<TD ALIGN="center" TITLE="order placed">o<BR>p</TD>
        <!---check transit--->
    	<TD ALIGN="center"><A HREF="?filter=checkTransit&daysBack=30" TITLE="check transit">c<BR>t</A></TD>
        <!---action needed--->
    	<TD ALIGN="center"><A HREF="?filter=actionNeeded&daysBack=90" TITLE="action needed">a<BR>n</A></TD>
        <!---check statement--->
    	<TD ALIGN="center"><A xHREF="?filter=checkStatement&daysBack=120" TITLE="check statement">c<BR>s</A></TD>
        <!---completed--->
    	<TD ALIGN="center" TITLE="completed/closed">c</TD>
    </TR>

<CFSET counter = 0>
<CFLOOP QUERY="q_sort">
    <CFQUERY NAME="q_details" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT * 
        FROM tb_orderDetails
        WHERE vc_orderNumber = '#invoiceNumber#'
    </CFQUERY>
    <CFIF (URL.filter EQ "none") 
          OR (URL.filter IS "openOnly" AND q_details.b_closed NEQ 1) 
          OR (URL.filter IS "doClaim" AND q_details.b_doClaim IS 1 AND q_details.b_claimDone NEQ 1)
          OR (URL.filter IS "checkStatement" AND q_details.b_checkStatement IS 1 AND q_details.b_statementChecked NEQ 1)
          OR (URL.filter IS "actionNeeded" AND q_details.b_actionNeeded IS 1)
          OR (URL.filter IS "checkTransit" AND q_details.b_checkTransit IS 1)
          OR (Left(invoiceNumber,4) NEQ '5000' AND Left(invoiceNumber,4) NEQ '058-' AND URL.filter IS "scOnly")
          >
        <CFOUTPUT>
            <TR ID="currentRow#invoiceNumber#1" BGCOLOR="<CFIF q_sort.currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
                ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#invoiceNumber#2').style.backgroundColor = 'ffffc0';" 
                ONDBLCLICK="this.style.backgroundColor = '<CFIF q_sort.currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';getElementById('currentRow#invoiceNumber#2').style.backgroundColor = '<CFIF q_sort.currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
                <TD COLSPAN="5" ALIGN="center" NOWRAP><SPAN STYLE="color:gray">#counter#</SPAN>
                    <CFIF DateFormat(dateOrder, "ddd") IS "Thu">
                        R
                    <CFELSE>
                        #Left(DateFormat(dateOrder, "ddd"),1)#
                    </CFIF>
                    #DateFormat(dateOrder, "mm/dd")#
                    <CFIF Left(invoiceNumber,3) EQ "500">
                        <CFSET this4digitColor = "orangered">
                    <CFELSEIF Left(invoiceNumber,4) EQ "058-">
                        <CFSET this4digitColor = "blue">
                    <CFELSE>
                        <CFSET this4digitColor = "purple">
                    </CFIF>                    
                    <A HREF="admin_orders2.0.cfm?thisInvoiceNumber=#invoiceNumber#" 
                    TARGET="frame_admin" STYLE=color:<CFOUTPUT>#this4digitColor#</CFOUTPUT>>#Left(RemoveChars(invoiceNumber,1,4),4)#</A></TD>
            </TR>
            <TR ID="currentRow#invoiceNumber#2" BGCOLOR="<CFIF q_sort.currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
                ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#invoiceNumber#1').style.backgroundColor = 'ffffc0';" 
                ONDBLCLICK="this.style.backgroundColor = '<CFIF q_sort.currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';getElementById('currentRow#invoiceNumber#1').style.backgroundColor = '<CFIF q_sort.currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
                <!---order placed--->
            	<TD STYLE="color:<CFIF q_details.b_orderPlaced EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="order placed">
                    <LI CLASS="dots" TITLE="order placed"></TD>
                <!---check transit--->
            	<TD STYLE="color:<CFIF q_details.b_checkTransit EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="check transit">
                    <LI CLASS="dots"></TD>
                <!---action needed--->
            	<TD STYLE="color:<CFIF q_details.b_actionNeeded EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="action needed">
                    <LI CLASS="dots"></TD>
                <!---do claim --->
            	<TD STYLE="color:<CFIF q_details.b_checkStatement EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="do claim">
                    <LI CLASS="dots"></TD>
                <!--- closed --->
            	<TD STYLE="color:<CFIF q_details.b_closed EQ 1>green<CFELSEIF q_details.b_closed NEQ 1 AND q_details.b_orderPlaced EQ 1>red<CFELSE>ffffc0</CFIF>" TITLE="closed/completed">
                    <LI CLASS="dots"></TD>
            </TR>
        </CFOUTPUT>
        <CFSET counter = counter + 1><!--- 
        didn't work
        <CFIF counter EQ 10>
            sleeping?
            <CFSCRIPT>sleep(4000);</CFSCRIPT>
        </CFIF>     --->
    </CFIF>
</CFLOOP>
</TABLE>
<SPAN CLASS="s">total displayed: <CFOUTPUT>#counter#</CFOUTPUT></SPAN>