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
<CFSET q_invoiceNumbersDates = QueryNew("invoiceNumber,dateOrder")>   


<!--- bhs --->
<CFQUERY NAME="q_bhsInvoices" DATASOURCE="#application.bhs_cart1#">
	SELECT *
	FROM tb_invoices
    WHERE dt_order > #DateAdd("D",-90,Now())#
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
</STYLE>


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

<CFSET counter = 1>
<CFLOOP QUERY="q_sort">
    <CFQUERY NAME="q_details" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT * 
        FROM tb_orderDetails
        WHERE vc_orderNumber = '#invoiceNumber#'
    </CFQUERY>
    <CFIF q_details.b_checkStatement IS 1 AND q_details.b_statementChecked NEQ 1>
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
                    <A HREF="admin_orders.cfm?thisInvoiceNumber=#invoiceNumber#" 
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