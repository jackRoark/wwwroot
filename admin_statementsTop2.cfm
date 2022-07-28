<!--- ==========================================================================

Template:           admin_statementsTop2.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               4/9/2006  

Description:        statement totals 

Notes:              
                        
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="notPublic.inc"> --->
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



<HEAD>
<TITLE>Statements</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>  
</HEAD>

<!---Statements --------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center">
    <TR>
        <TD ALIGN="center" COLSPAN="2" CLASS="tableHeaders">
            BHS Statement Totals</TD>
    </TR>
    <TR>
        <TD COLSPAN="2" BGCOLOR="cccccc">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR><!---
        <TD CLASS="TDheader" ALIGN="center" WIDTH="20">
            </TD>		--->
        <TD CLASS="TDheader"ALIGN="center">
            date</TD>	
        <TD CLASS="TDheader" ALIGN="center">
            amount</TD>	
    </TR>
    <TR>
        <TD COLSPAN="2" BGCOLOR="Blue">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <!---for futureStatement************************************************--->
    <CFQUERY NAME="q_sumSOAs_bhs" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT SUM(sm_totalCost) AS sumSOAs_bhs
        FROM tb_specialOrderListings
        WHERE dt_createDate > '#thisLastProcessedDate#'
        AND vc_logonID != 'master'
    </CFQUERY>
    <CFIF q_sumSOAs_bhs.sumSOAs_bhs IS "">
        <CFSET q_sumSOAs_bhs.sumSOAs_bhs = 0>
    </CFIF>
    <CFOUTPUT>
        <TR STYLE="color:gray" ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'"><!---
            <TD CLASS="TDdata">
                #q_payments.currentRow#</TD>--->	
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10">
                #futureStatementDate#</TD>
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10">
                #DecimalFormat(q_sumSOAs_bhs.sumSOAs_bhs)#</TD>	
        </TR>
    </CFOUTPUT>
    <TR>
        <TD COLSPAN="2" BGCOLOR="blue">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR> 
    
    <!---statement totals***************************************************--->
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
            <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'"><!---
                <TD CLASS="TDdata">
                    #q_payments.currentRow#</TD>--->	
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10">
                    <CFSET statementDate = DateAdd("D",  3,  paymentDueDate) - 13>
                    #DateFormat(statementDate,"mm/dd/yy")#</TD>	
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10">
                    #DecimalFormat(q_sums.bhsSum)#</TD>	
            </TR>
        </CFOUTPUT>
        <CFIF NOT counter MOD 4>
            <TR>
                <TD COLSPAN="2" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="2" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        </CFIF>
        <CFSET counter = counter + 1>
    </CFLOOP>
        <TR>
            <TD COLSPAN="2" BGCOLOR="blue">
                <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
        </TR> 
        
        
     <!---total*************************************************************--->   
    <CFQUERY NAME="q_sumBoth_bhs" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT SUM(chargesAndCredits) AS sumBoth_bhs
        FROM tb_statements
        WHERE isBHS = 1
    </CFQUERY>
    <CFSET total_orders = q_sumBoth_bhs.sumBoth_bhs + q_sumSOAs_bhs.sumSOAs_bhs>
    <TR><!---
        <TD CLASS="TDdata"></TD>	--->
        <TD CLASS="TDdata" ALIGN="center">
            </TD>	
        <TD CLASS="TDdata" ALIGN="right" STYLE="padding-right:10">
            <CFOUTPUT>#DecimalFormat(total_orders)#</CFOUTPUT></TD>	
    </TR>
</TABLE>