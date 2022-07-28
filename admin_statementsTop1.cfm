<!--- ==========================================================================

Template:           admin_statementsTop1.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               4/9/2006

Description:        totals

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">


<CFQUERY NAME="q_dueDates" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT paymentDueDate
    FROM tb_statements
    WHERE paymentDueDate > '10/17/2004'
    ORDER BY paymentDueDate DESC
</CFQUERY>

<!---get last payment due date in db --->
<CFQUERY NAME="q_lastPaymentDueDate" DBTYPE="query">
    SELECT MAX(paymentDueDate) AS lastPaymentDueDate
    FROM q_dueDates
</CFQUERY>

<!---for default and futureStatementDate, futurePaymentDueDate --->
<CFSET lastPaymentDueDate = DateFormat(q_lastPaymentDueDate.lastPaymentDueDate,"mm/dd/yy")>
<CFPARAM NAME="URL.thisPaymentDueDate" DEFAULT="#lastPaymentDueDate#">
<!---for last option in dropdown--->
<CFSET futurePaymentDueDate = DateFormat(DateAdd("D",14,lastPaymentDueDate),"mm/dd/yy")>
<!---future statement date is futurePaymentDueDate - 10 --->
<CFSET futureStatementDate = DateFormat(DateAdd("D",-10,futurePaymentDueDate),"mm/dd/yy")>

<!--- for this statement****************************************************--->
<CFSET thisPaymentDueDate = DateFormat(URL.thisPaymentDueDate,"mm/dd/yy")>
<!--- statementDate is paymentDueDate minus 10 --->
<CFSET thisStatementDate = DateFormat(DateAdd("D",-10,thisPaymentDueDate),"mm/dd/yy")>

<!--- lastProcessedDate is statementDate --->
<CFSET thisLastProcessedDate = thisStatementDate>
<!--- firstProcessedDate is last minus 13  --->
<CFSET thisFirstProcessedDate = DateFormat(DateAdd("D",-13,thisLastProcessedDate),"mm/dd/yy")>

<!--- lastExtracted is lastProcessed minus -1  --->
<CFSET thisLastEXtractedDate = DateFormat(DateAdd("D",-1,thisLastProcessedDate),"mm/dd/yy")>
<!--- firstExtracted is firstProcessed minus -1  --->
<CFSET thisFirstEXtractedDate = DateFormat(DateAdd("D",-1,thisFirstProcessedDate),"mm/dd/yy")>


<!---statements---------------------------------------------------------------->
<CFQUERY NAME="q_sumBoth_bhs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumBoth_bhs
    FROM tb_statements
    WHERE isBHS = 1
</CFQUERY>
<CFQUERY NAME="q_sumSOAs_bhs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(sm_totalCost) AS sumSOAs_bhs
    FROM tb_specialOrderListings
    WHERE dt_createDate > '#thisLastProcessedDate#'
    AND vc_logonID != 'master'
</CFQUERY>
<CFIF q_sumSOAs_bhs.sumSOAs_bhs IS "">
    <CFSET q_sumSOAs_bhs.sumSOAs_bhs = 0>
</CFIF>
<CFSET total_orders = q_sumBoth_bhs.sumBoth_bhs + q_sumSOAs_bhs.sumSOAs_bhs>

<!---payments------------------------------------------------------------------>
<CFQUERY NAME="q_paymentsTotal" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(sm_paymentAmount) AS paymentsGrandTotal
    FROM tb_acenetPayments
</CFQUERY>


<HEAD>
<TITLE>Statements</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
</HEAD>

<DIV STYLE="padding:2"></DIV>
<!---totals-------------------------------------------------------------------->
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="0" WIDTH="200" STYLE="border:1px solid black;background-color:aliceblue" ALIGN="center">
    <TR>
        <TD CLASS="tableHeaders" COLSPAN="2">BHS Grand Totals</TD>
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
            <CFSET diff = q_paymentsTotal.paymentsGrandTotal - total_orders>
        <TD CLASS="TDheader" STYLE="text-align:right;color:<CFIF diff GT 0>green<CFELSE>red</CFIF>">
            <CFOUTPUT>#DecimalFormat(diff)#</CFOUTPUT>&nbsp;</TD>
    </TR>
</TABLE>
<DIV ALIGN="center" STYLE="font-weight:bold;font-size:13;color:green;padding-top:20">Data is now CURRENT!</SPAN><BR>3/11/11</DIV>