<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              defailt to last 60 days 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="URL.filter" DEFAULT="none" TYPE="string">
<CFPARAM NAME="URL.daysBack" DEFAULT="7">
<CFPARAM NAME="URL.expeditedOnly" DEFAULT="no">


<!---create a virtual query to be poplulated from two regular queries--->        
<CFSET q_invoiceNumbersDates = QueryNew("invoiceNumber,dateOrder,salesRecordNumber")>   

<CFQUERY NAME="q_ebayOrders" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_ebayOrders
</CFQUERY>
<CFOUTPUT QUERY="q_ebayOrders">
    <CFSET QueryAddRow(q_invoiceNumbersDates)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "invoiceNumber",  vc_TransactionID)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder", dt_SaleDate)>
    <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "salesRecordNumber", vc_SalesRecordNumber)>
</CFOUTPUT>



<!---sort the virtual query (q of q )--->
<CFQUERY NAME="q_sort" DBTYPE="query">
    SELECT *
    FROM q_invoiceNumbersDates
    ORDER BY dateOrder DESC<!--- 
    ORDER BY salesRecordNumber DESC --->
</CFQUERY><!--- 
<CFSET asdf = q_sort.invoiceNumber>
<cfdump var="#asdf.toPlainString()#"><CFEXIT> --->
<STYLE>
    BODY{margin:0 0 0 0}
    TD,A,.s{font-family:tahoma, verdana;font-size:10px;color:black;text-decoration:none}
    A:hover{color:red}
    .dots{;position:relative;left:4}
    .columnHeaders{text-decoration:none}
    A.columnHeaders:hover{color:red}
</STYLE>
<SPAN CLASS="s" STYLE="color:green">days back: <CFOUTPUT>#URL.daysBack#</CFOUTPUT><BR>
filter: <CFOUTPUT>#URL.filter#</CFOUTPUT></SPAN><BR><!--- 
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
    <CFSCRIPT>
        invoiceNumber_temp = PrecisionEvaluate(invoiceNumber);
        invoiceNumber_fixed = invoiceNumber_temp.toPlainString();
    </CFSCRIPT>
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
                <TD COLSPAN="5" ALIGN="center"><!---(#counter#)--->
                    #DateFormat(dateOrder, "ddd")#
                    #DateFormat(dateOrder, "mm/dd")#&nbsp;&nbsp;
                    <CFIF Left(invoiceNumber,4) EQ "5000">
                        <CFSET this4digitColor = "black">
                    <CFELSEIF Left(invoiceNumber,4) EQ "058-">
                        <CFSET this4digitColor = "blue">
                    <CFELSE>
                        <CFSET this4digitColor = "orangered">
                    </CFIF>                    
                    <A HREF="admin_orders.cfm?thisInvoiceNumber=#invoiceNumber_fixed#" 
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
        <CFSET counter = counter + 1>
    </CFIF>
</CFLOOP>
</TABLE>
<SPAN CLASS="s">total displayed: <CFOUTPUT>#counter#</CFOUTPUT></SPAN>