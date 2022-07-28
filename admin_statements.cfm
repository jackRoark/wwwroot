<!--- ==========================================================================

Template:           admin_statements.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/16/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFPARAM NAME="URL.sort" DEFAULT="processedDate">
<CFINCLUDE TEMPLATE="admin_orders.inc">


<!---for dropdown--->
<CFQUERY NAME="q_dueDates" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT paymentDueDate
    FROM tb_statements
    WHERE paymentDueDate > '10/17/2004'
    ORDER BY paymentDueDate
</CFQUERY>

<!---for latest stuff not in statement yet--->
<CFQUERY NAME="q_maxDate" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT MAX(paymentDueDate) AS lastDate
    FROM tb_statements
</CFQUERY>
<!---statement date--->
<CFSET startExtractDate         = DateFormat(DateAdd("D",  -10,  q_maxDate.lastDate),"yyyy-mm-dd 10:35:26.0")>

<!---future-------------------------------------------------------------------->
<CFSET latestStatementDate      = DateAdd("D",  4,  q_maxDate.lastDate)>
<CFSET latestStatementDueDate   = DateAdd("D",  14,  q_maxDate.lastDate)>
<CFPARAM NAME="URL.thisPaymentDueDate" DEFAULT="#DateFormat(latestStatementDueDate,"mm/dd/yy")#">

<!---USE EITHER THE QUERY OF STATEMENTS TABLE OR THE QUERY OF RECENT ORDERS--->
<CFIF URL.thisPaymentDueDate NEQ DateFormat(latestStatementDueDate,"mm/dd/yy")>
    <!---last statement on acenet*******************************************--->
    <CFSET isCurrentStatement = false>
    <CFQUERY NAME="q_monthlyStatement" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_statements
        WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
        ORDER BY #sort#
    </CFQUERY>
<CFELSE>
    <!---orders newer than last statement***********************************---><!------replace this with soa list--->
    <CFSET isCurrentStatement = true>
    <!---get from orders--->
    <!---create a virtual query to be poplulated from two regular queries--->        
    <CFSET q_invoiceNumbersDates = QueryNew("BHSinvoiceNumber,dateOrder")>    
    <CFQUERY NAME="q_amzInvoices" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_amazonOrders
    </CFQUERY>
    <CFOUTPUT QUERY="q_amzInvoices">
        <CFSET QueryAddRow(q_invoiceNumbersDates)>
        <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "BHSinvoiceNumber",  vc_orderNumberAMZ)>
        <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder", dt_dateOrder)>
    </CFOUTPUT>
    <CFQUERY NAME="q_bhsInvoices" DATASOURCE="#application.bhs_cart1#">
    	SELECT *
    	FROM tb_invoices
        WHERE pk_invoice_id > 50001148
    </CFQUERY>
    <CFOUTPUT QUERY="q_bhsInvoices">
        <CFSET QueryAddRow(q_invoiceNumbersDates)>
        <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "BHSinvoiceNumber",  ToString(pk_invoice_id))><!---match two data types--->
        <CFSET temp = QuerySetCell(q_invoiceNumbersDates, "dateOrder",          dt_order)>
    </CFOUTPUT>    
    <!---sort the virtual query (q of q )--->
    <CFQUERY NAME="q_monthlyStatement" DBTYPE="query"><!---calling this q_monthlyStatement instead of q_sort, to match first condition --->
        SELECT *
        FROM q_invoiceNumbersDates
        WHERE dateOrder >= '#startExtractDate#'
        ORDER BY dateOrder 
    </CFQUERY>
</CFIF>

<!---payments--->
<CFQUERY NAME="q_payments" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_acenetPayments
    ORDER BY dt_datePayment DESC
</CFQUERY>
<CFQUERY NAME="q_paymentsTotal" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(sm_paymentAmount) AS paymentsGrandTotal
    FROM tb_acenetPayments
</CFQUERY>


<HEAD>
<TITLE>Statements</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>  
</HEAD>


<TABLE><TR>
<TD VALIGN="top">


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
<FORM METHOD="post">
<TR>
    <TD COLSPAN="12" STYLE="padding-bottom:3"><B>STATEMENT: </B>
        <SELECT NAME="select_paymentDueDate" STYLE="font-family:tahoma;font-size:11px;font-weight:bold" ONCHANGE="location.href='?thisPaymentDueDate=' + this.options[this.selectedIndex].value;this.disable = true">
            <CFOUTPUT QUERY="q_dueDates">
                <CFSET statementDate = DateAdd("D",  3,  paymentDueDate) - 13>
    	        <OPTION VALUE="#DateFormat(paymentDueDate,"mm/dd/yy")#"<CFIF DateFormat(paymentDueDate,"mm/dd/yy") IS URL.thisPaymentDueDate>SELECTED</CFIF>>#DateFormat(statementDate,"mm/dd/yy")#</OPTION>            
            </CFOUTPUT>
            <CFOUTPUT>
    	        <OPTION VALUE="#DateFormat(latestStatementDueDate,"mm/dd/yy")#"<CFIF DateFormat(latestStatementDueDate,"mm/dd/yy") IS URL.thisPaymentDueDate>SELECTED</CFIF>>#DateFormat(latestStatementDate,"mm/dd/yy")#</OPTION> 
            </CFOUTPUT>
        </SELECT><B>&nbsp;&nbsp;(Due Date <CFOUTPUT>#DateFormat(URL.thisPaymentDueDate,"mm/dd/yy")#</CFOUTPUT>)</B></TD>	
</TR>
</FORM>
<TR>
    <TD COLSPAN="12" BGCOLOR="black">
        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
</TR>
<TR>
	<TD ALIGN="center"><A HREF="?sort=processedDate&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">processed<BR>date</A></TD>
	<TD ALIGN="center"><A HREF="?sort=purchaseOrderNum&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">po #<BR>(bhs inv. #)</A></TD>
	<TD ALIGN="center"><A HREF="?sort=invoiceNumber&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">ace<BR>inv. #</A></TD><!---
	<TD ALIGN="center"><A HREF="?sort=aceDocNum&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">ace<BR>doc num</A></TD>
	<TD ALIGN="center"><A HREF="?sort=asterisk&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">*</A></TD>
    <TD ALIGN="center"><A HREF="?sort=j&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">j</A></TD>--->
    <TD ALIGN="center"><A HREF="?sort=chargesAndCredits&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">+/-<BR>opa-locka</A></TD>
    <TD ALIGN="center"><A HREF="?sort=isBHS&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">+/-<BR>bhs</A></TD>
    <TD ALIGN="center"><A HREF="?sort=vendorNameOrDesc&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">vendor name or desc</A></TD>
    <TD ALIGN="center"><A HREF="?sort=tonyComment&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">tony comment</A></TD><!---
    <TD ALIGN="center"><A HREF="?sort=o&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">o</A></TD>
    <TD ALIGN="center"><A HREF="?sort=p&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">p</A></TD>
    <TD ALIGN="center"><A HREF="?sort=q&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">q</A></TD>--->
    
</TR>
<TR>
    <TD COLSPAN="12"></TD>	
</TR>
<CFSET bhsTotal = 0>
<CFSET opaTotal = 0>
<CFSET sumCurrent = 0>  
<CFLOOP QUERY="q_monthlyStatement">
            <CFOUTPUT>
                <!---IF NOT USING STATEMNTS TABLE, CALCULATE VALUES FROM RECENT ORDERS--->
                <CFIF URL.thisPaymentDueDate EQ DateFormat(latestStatementDueDate,"mm/dd/yy")>
                    <!---for getCost function--->
                    <CFSET thisInvoiceNumber = BHSinvoiceNumber>
                    <!---for getting order total--->
                    <CFSET runningTotal_cost = 0>
                    <CFSET runningTotal_lines = 0>
                    <CFIF Len(BHSinvoiceNumber) EQ 8>
                        <!---B H S--->
                        <CFQUERY NAME="q_cart" DATASOURCE="#application.bhs_cart1#">
                        	SELECT *
                        	FROM tb_customers, tb_invoices, tb_payments, tb_orders            	
                        	WHERE tb_invoices.pk_invoice_id         = '#BHSinvoiceNumber#'
                        	AND   tb_invoices.in_customer_id        = tb_customers.pk_customer_id
                        	AND   tb_invoices.pk_invoice_id         = tb_orders.in_invoice_id
                        	AND   tb_customers.pk_customer_id       = tb_payments.in_customer_id
                        </CFQUERY>
                        <CFLOOP QUERY="q_cart">
                            <CFSET costPaid         = getCost(q_cart.vc_sku)>
                            <CFSET lineTotal        = q_cart.in_quantity * costPaid.acenet>
                            <CFSET runningTotal_cost = runningTotal_cost + lineTotal>
                            <CFSET runningTotal_lines = runningTotal_lines + 1>
                        </CFLOOP>
                    <CFELSE>
                        <!---A M Z--->
                        <CFQUERY NAME="q_cart" DATASOURCE="#application.bhsOrderInfo1#">
                        	SELECT *
                        	FROM tb_amazonOrders    	
                        	WHERE vc_orderNumberAMZ = '#BHSinvoiceNumber#'
                        </CFQUERY>
                        <CFSCRIPT>
                            vc_sku          = q_cart.in_aceNumber;
                            in_quantity     = q_cart.in_qty;
                            costPaid        = getCost(vc_sku);
                            lineTotal       = in_quantity * costPaid.acenet;
                            runningTotal_cost = lineTotal;
                            runningTotal_lines = 1;//only one line for AMZ --need to change
                        </CFSCRIPT>
                    </CFIF>
                    <CFQUERY NAME="q_shipping" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT sm_shipping
                        FROM tb_orderDetails
                        WHERE vc_orderNumber = '#BHSinvoiceNumber#'  
                    </CFQUERY>
                    <CFSCRIPT>
                        processedDate = DateAdd("D",  1,  dateOrder);
                        purchaseOrderNum = Left(BHSinvoiceNumber,10);
                        invoiceNumber = "<IMG SRC=http://www.buyhardwaresupplies.com/images/blank.gif WIDTH=60 HEIGHT=1 BORDER=0>";
                        //new orders contain zeros somewhere 
                        try{
                            chargesAndCredits = runningTotal_cost + runningTotal_lines * 2.00 + q_shipping.sm_shipping;
                        }catch(Any excpt){
                             chargesAndCredits = "0";
                        }
                        vendorNameOrDesc = "whse order";
                        isBHS = 1;
                        
                        sumCurrent = sumCurrent + chargesAndCredits;
                        
                        pk_statementID = 0;
                    </CFSCRIPT>
                </CFIF>
            
                <TR<CFIF isBHS NEQ 1> STYLE="color:aaaaaa"</CFIF> onclick="this.style.backgroundColor = 'ffffc0'">
                	<TD>#DateFormat(processedDate,"mm/dd/yy")#</TD>
                	<TD STYLE="padding-right:10;padding-left:10">#purchaseOrderNum#</TD>
                	<TD>#invoiceNumber#</TD><!---
                	<TD>#aceDocNum#</TD>
                	<TD>#asterisk#</TD>
                    <TD>#j#</TD>--->
                    <CFIF isBHS>
                        <TD>&nbsp;</TD>
                        <TD ALIGN="right" BGCOLOR="eeeeee" STYLE="padding-right:8;padding-left:10">
                            <CFIF chargesAndCredits IS 0 AND DateFormat(DateAdd("D",1,now()),"mm/dd/yy") EQ DateFormat(processedDate,"mm/dd/yy")>
                                <SPAN STYLE="color:green">new</SPAN>
                            <CFELSEIF  chargesAndCredits IS 0>
                                <SPAN STYLE="font-size:10px;color:purple">no sale</SPAN>
                            <CFELSE>
                                #DecimalFormat(chargesAndCredits)#
                            </CFIF></TD>
                        <CFSET bhsTotal = bhsTotal + chargesAndCredits>
                    <CFELSE>
                        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10">#DecimalFormat(chargesAndCredits)#</TD>
                        <CFSET opaTotal = opaTotal + chargesAndCredits>
                        <TD BGCOLOR="eeeeee">&nbsp;</TD>
                    </CFIF>
                    <TD STYLE="padding-left:10;padding-right:10"><A HREF="javascript:popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#','win_updateComment','400','400','100','100','yes','yes')" CLASS="linkComment"<CFIF isBHS NEQ 1> STYLE="color:aaaaaa"</CFIF>>#LCase(vendorNameOrDesc)#</A></TD>
                    <TD STYLE="padding-left:10;padding-right:10;background-color:ivory"><A HREF="javascript:popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#','win_updateComment','400','400','100','100','yes','yes')" CLASS="linkComment"<CFIF isBHS NEQ 1> STYLE="color:aaaaaa"</CFIF>><CFIF  IsDefined("tonyComment")>#tonyComment#</CFIF></A></TD><!---
                    <TD>#o#</TD>
                    <TD>#p#</TD>
                    <TD>#q#</TD>--->
                    
                </TR>
                <CFIF NOT q_monthlyStatement.currentRow MOD 4>
                    <TR>
                        <TD COLSPAN="11" BGCOLOR="Blue">
                            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
                    </TR>
                <CFELSE>
                    <TR>
                        <TD COLSPAN="11" BGCOLOR="CCCCCC">
                            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
                    </TR>
                </CFIF>
            </CFOUTPUT>
</CFLOOP>
<TR>
    <TD COLSPAN="11" BGCOLOR="black">
        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
</TR>
<TR>
    <TD COLSPAN="3"></TD>
    <TD ALIGN="right" STYLE="padding-right:8;padding-left:10;color:aaaaaa"><CFOUTPUT><B>#opaTotal#</B></CFOUTPUT></TD>	
    <TD ALIGN="right" STYLE="padding-right:8;padding-left:10"><CFOUTPUT><B>#bhsTotal#</B></CFOUTPUT></TD>	
    <TD></TD>	
</TR>
</TABLE>

<CFIF isCurrentStatement>


</TD>
<TD WIDTH="50"></TD>
<TD VALIGN="top">

<BR><BR><BR>
<!---Statements --------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center">
    <TR>
        <TD ALIGN="center" COLSPAN="3" CLASS="tableHeaders">
            Statement Totals</TD>
    </TR>
    <TR>
        <TD COLSPAN="3" BGCOLOR="cccccc">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR>
        <TD CLASS="TDheader" ALIGN="center" WIDTH="20">
            </TD>		
        <TD CLASS="TDheader"ALIGN="center" WIDTH="70">
            date</TD>	
        <TD CLASS="TDheader" WIDTH="70" ALIGN="center">
            amount</TD>	
    </TR>
    <TR>
        <TD COLSPAN="3" BGCOLOR="Blue">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    
<CFSET counter = 1>
    <CFSET total_pastStatements = 0>
    <CFLOOP QUERY="q_dueDates">
        <CFQUERY NAME="q_sums" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT SUM(chargesAndCredits) as bhsSum
            FROM tb_statements
            WHERE paymentDueDate = '#paymentDueDate#'
            AND isBHS = 1
        </CFQUERY>
        <CFOUTPUT>
            <TR>
                <TD CLASS="TDdata"><!---
                    #q_payments.currentRow#---></TD>	
                <TD CLASS="TDdata" ALIGN="center">
                    <CFSET statementDate = DateAdd("D",  3,  paymentDueDate) - 13>
                    #DateFormat(statementDate,"mm/dd/yy")#</TD>	
                <TD CLASS="TDdata" ALIGN="right">
                    #DecimalFormat(q_sums.bhsSum)#</TD>	
            </TR>
        </CFOUTPUT>
        <CFIF NOT q_payments.currentRow MOD 4>
            <TR>
                <TD COLSPAN="3" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="3" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        </CFIF>
        <CFSET total_pastStatements = total_pastStatements + q_sums.bhsSum>
    </CFLOOP>
    <CFOUTPUT>
        <TR>
            <TD CLASS="TDdata"><!---
                #q_payments.currentRow#---></TD>	
            <TD CLASS="TDdata" ALIGN="center">
                #DateFormat(latestStatementDueDate,"mm/dd/yy")#</TD>	
            <TD CLASS="TDdata" ALIGN="right">
                #DecimalFormat(sumCurrent)#</TD>	
        </TR>
            <TR>
                <TD COLSPAN="3" BGCOLOR="blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR> 
    <CFSET total_orders = total_pastStatements + sumCurrent>
        <TR>
            <TD CLASS="TDdata"></TD>	
            <TD CLASS="TDdata" ALIGN="center">
                </TD>	
            <TD CLASS="TDdata" ALIGN="right">
                #DecimalFormat(total_orders)#</TD>	
        </TR>
    </CFOUTPUT>   
</TABLE>

<BR><BR><BR>
<!---totals--------------------------------------------------------------------> 
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="0" WIDTH="200" STYLE="border:1px solid black;background-color:aliceblue" ALIGN="center">
    <TR>
        <TD CLASS="tableHeaders" COLSPAN="2">Totals</TD>
    </TR>
    <TR>
        <TD CLASS="TDheader">
            &nbsp;Orders</TD>	
        <TD CLASS="TDheader" ALIGN="right">
            <CFOUTPUT>#DecimalFormat(total_orders)#</CFOUTPUT>&nbsp;</TD>	
    </TR>
    <TR>
        <TD COLSPAN="2" BGCOLOR="CCCCCC" STYLE="padding:0">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR>
        <TD CLASS="TDheader">
            &nbsp;Payments</TD>	
        <TD CLASS="TDheader" ALIGN="right">
            <CFOUTPUT>#DecimalFormat(q_paymentsTotal.paymentsGrandTotal)#</CFOUTPUT>&nbsp;</TD>	
    </TR>
    <TR>
        <TD COLSPAN="2" BGCOLOR="blue" STYLE="padding:0">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR>
        <TD CLASS="TDheader">
            &nbsp;Difference</TD>	
        <TD CLASS="TDheader" ALIGN="right">
            <CFSET diff = q_paymentsTotal.paymentsGrandTotal - total_orders>
            <CFOUTPUT>#DecimalFormat(diff)#</CFOUTPUT>&nbsp;</TD>	
    </TR>
</TABLE>

<BR><BR><BR>
<!---payments----------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center">
    <TR>
        <TD ALIGN="center" COLSPAN="3" CLASS="tableHeaders">
            Payments</TD>
    </TR>
    <TR>
        <TD COLSPAN="3" BGCOLOR="cccccc">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR>
        <TD CLASS="TDheader" ALIGN="center" WIDTH="20">
            </TD>		
        <TD CLASS="TDheader"ALIGN="center" WIDTH="70">
            date</TD>	
        <TD CLASS="TDheader" WIDTH="70" ALIGN="center">
            amount</TD>	
    </TR>
    <TR>
        <TD COLSPAN="3" BGCOLOR="Blue">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    
    <CFOUTPUT QUERY="q_payments">
        <TR>
            <TD CLASS="TDdata">
                #q_payments.currentRow#</TD>	
            <TD CLASS="TDdata" ALIGN="center">
                #DateFormat(dt_datePayment,"mm/dd/yy")#</TD>	
            <TD CLASS="TDdata" ALIGN="right">
                #DecimalFormat(sm_paymentAmount)#</TD>	
        </TR>
        <CFIF NOT q_payments.currentRow MOD 4>
            <TR>
                <TD COLSPAN="3" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="3" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        </CFIF>
    </CFOUTPUT>
    <TR>
        <TD COLSPAN="3" BGCOLOR="black">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
        <TR>
            <TD CLASS="TDdata">
                </TD>	
            <TD CLASS="TDdata" ALIGN="center"></TD>	
            <TD CLASS="TDdata" ALIGN="right">
                <CFOUTPUT>#DecimalFormat(q_paymentsTotal.paymentsGrandTotal)#</CFOUTPUT></TD>	
        </TR>
    
</TABLE>

</CFIF><!---if isCurrentStatement--->

</TR></TABLE>