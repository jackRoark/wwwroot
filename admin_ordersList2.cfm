<!--- ==========================================================================

Template:           admin_ordersList2.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2006 

Description:        list of order numbers for employee admin 

Notes:              copied from admin_ordersList.cfm  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="URL.filter" DEFAULT="none" TYPE="string">
<CFPARAM NAME="URL.daysBack" DEFAULT="7">

<!---create a virtual query to be poplulated from two regular queries--->        
<CFSET q_invoiceNumbersDates = QueryNew("invoiceNumber,dateOrder")>   

<CFQUERY NAME="q_amzInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_amazonOrders
    WHERE dt_dateOrder > '1/20/06'<!---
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
    <CFELSEIF URL.daysBack IS "120">
        WHERE dt_dateOrder > #DateAdd("D",-120,Now())#
    </CFIF>--->
</CFQUERY>
<CFOUTPUT QUERY="q_amzInvoices">
    <CFSET QueryAddRow(q_invoiceNumbersDates)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "invoiceNumber",  vc_orderNumberAMZ)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder", dt_dateOrder)>
</CFOUTPUT>
<CFQUERY NAME="q_bhsInvoices" DATASOURCE="#application.bhs_cart1#">
	SELECT *
	FROM tb_invoices
    WHERE pk_invoice_id > 50004691<!---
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
    </CFIF>--->
</CFQUERY>
<CFOUTPUT QUERY="q_bhsInvoices">
    <CFSET QueryAddRow(q_invoiceNumbersDates)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "invoiceNumber",  ToString(pk_invoice_id))><!---match two data types--->
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder",          dt_order)>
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
</STYLE><!---d
<SPAN CLASS="s" STYLE="padding:0">ays back: <CFOUTPUT>#URL.daysBack#</CFOUTPUT><BR>
filter: <CFOUTPUT>#URL.filter#</CFOUTPUT></SPAN>--->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0"><!---
<TR>
	<TD COLSPAN="8">
        <A HREF="?filter=openOnly&daysBack=all">open only</A>
        <A HREF="?daysBack=7">7</A>
        <A HREF="?daysBack=14">14</A>
        <A HREF="?daysBack=30">30</A>
        <A HREF="?daysBack=60">60</A>
        <A HREF="?daysBack=90">90</A>
        <A HREF="?daysBack=120">120</A>
        <A HREF="?daysBack=all">all</A>
        <A HREF="?filter=doClaim&daysBack=30">doClaim</TD>
</TR>--->
<TR><!---
	<TD ALIGN="center">day</TD>--->
	<TD ALIGN="center">date</TD>
	<TD ALIGN="center">#</TD>
    <!---order placed--->
	<TD ALIGN="center" TITLE="order placed">o.p</TD>
    <!---check transit--->
	<TD ALIGN="center"><A HREF="?filter=checkTransit&daysBack=30" TITLE="check transit">c.t.</TD>
    <!---action needed--->
	<TD ALIGN="center"><A HREF="?filter=actionNeeded&daysBack=30" TITLE="action needed">a.n.</TD>
    <!---check statement--->
	<TD ALIGN="center"><A HREF="?filter=checkStatement&daysBack=120" TITLE="check statement">c.s</A></TD>
    <!---completed--->
	<TD ALIGN="center" TITLE="completed">c.</TD>
</TR><!---
<CFSET counter = 1>--->
<CFLOOP QUERY="q_sort">
    <CFQUERY NAME="q_details" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT * 
        FROM tb_orderDetails
        WHERE vc_orderNumber = '#invoiceNumber#'
    </CFQUERY>
    <CFIF <!---if new --->
          (
          q_details.b_orderPlaced     NEQ 1 AND
          q_details.b_actionNeeded    NEQ 1 AND
          q_details.b_emailedCustomer NEQ 1 AND
          q_details.b_refundIssued    NEQ 1 AND
          q_details.b_closed          NEQ 1 
          )          
          OR
          <!---if placed by hope--->
          (          
          q_details.b_orderPlaced      IS 1 AND
          q_details.b_closed           IS 1 AND
          q_details.dt_dateOrderPlaced NEQ ""
          )>
        <CFOUTPUT>
            <TR ID="currentRow#invoiceNumber#" <CFIF q_sort.currentRow MOD 2>BGCOLOR=eeeeee</CFIF> ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'"><!---
                <TD ALIGN="center"><!---(#counter#)--->
                    #DateFormat(dateOrder, "ddd")#</TD>--->
                <TD ALIGN="center">
                    #DateFormat(dateOrder, "mm/dd")#</TD>
            	<TD STYLE="padding-left:2">
                    <A HREF="admin_orders2.cfm?thisInvoiceNumber=#invoiceNumber#" ONMOUSEDOWN="document.getElementById('currentRow#invoiceNumber#').style.backgroundColor = 'FFFFCC'" TARGET="frame_admin"<CFIF Left(invoiceNumber,4) NEQ "5000">STYLE=color:blue</CFIF>>#Left(RemoveChars(invoiceNumber,1,4),4)#</A></TD>
                <!---order placed--->
            	<TD STYLE="color:<CFIF q_details.b_orderPlaced EQ 1>green<CFELSE>beige</CFIF>">
                    <LI CLASS="dots"></TD>
                <!---check transit--->
            	<TD STYLE="color:<CFIF q_details.b_checkTransit EQ 1>green<CFELSE>beige</CFIF>">
                    <LI CLASS="dots"></TD>
                <!---action needed--->
            	<TD STYLE="color:<CFIF q_details.b_actionNeeded EQ 1>green<CFELSE>beige</CFIF>">
                    <LI CLASS="dots"></TD>
                <!---do claim --->
            	<TD STYLE="color:<CFIF q_details.b_checkStatement EQ 1>green<CFELSE>beige</CFIF>">
                    <LI CLASS="dots"></TD>
                <!--- closed --->
            	<TD STYLE="color:<CFIF q_details.b_closed EQ 1>green<CFELSEIF q_details.b_closed NEQ 1 AND q_details.b_orderPlaced EQ 1>red<CFELSE>beige</CFIF>">
                    <LI CLASS="dots"></TD>
            </TR>
        </CFOUTPUT><!---
        <CFSET counter = counter + 1>---><!---
    <CFELSE>
    <CFOUTPUT>#invoiceNumber#<BR>
          #q_details.b_orderPlaced#      IS 1 AND<BR>
          #q_details.b_closed#           IS 1 AND<BR>
          #q_details.dt_dateOrderPlaced# NEQ ""<HR></CFOUTPUT>--->
    </CFIF>
</CFLOOP>
</TABLE>