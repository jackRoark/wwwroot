<!--- ==========================================================================

Template:            
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               4/5/2011  

Description:         

Notes:              
                        
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="notPublic.inc"> --->
<CFSETTING requestTimeOut = "1800">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<CFQUERY NAME="q_dueDates" DATASOURCE="#application.bhsOrderInfo1#" maxrows="16">
    SELECT DISTINCT paymentDueDate
    FROM tb_statements
    WHERE paymentDueDate > '10/17/2004'
    ORDER BY paymentDueDate ASC
</CFQUERY>

<HEAD>
<TITLE>Statements Alex</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>  
</HEAD>

<!---Statements --------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center"><!--- 
    <TR>
        <TD ALIGN="center" COLSPAN="2" CLASS="tableHeaders">
            title</TD>
    </TR> --->
    <TR>
        <TD COLSPAN="13" BGCOLOR="cccccc">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR>
        <TD CLASS="TDheader" ALIGN="center">
            row</TD>
            
        <TD CLASS="TDheader"ALIGN="center">
            statemnet<br />date</TD>	
            
        <TD CLASS="TDheader" ALIGN="center">
            current<br />opa</TD>   
        <TD CLASS="TDheader" ALIGN="center">
            current<br />bhs</TD>   
            
        <TD CLASS="TDheader" ALIGN="center">
            current<br />total</TD>   
        <TD CLASS="TDheader" ALIGN="center">
            past due</TD>   
        <TD CLASS="TDheader" ALIGN="center">
            total<br />due</TD>  
             
        <TD CLASS="TDheader" ALIGN="center">
            opa<br />paid</TD>   
        <TD CLASS="TDheader" ALIGN="center">
            bhs<br />paid</TD>   
             
        <TD CLASS="TDheader" ALIGN="center">
            opa<br />overpaid</TD>   
        <TD CLASS="TDheader" ALIGN="center">
            bhs<br />overpaid</TD>   
             
        <TD CLASS="TDheader" ALIGN="center">
            balance<br />due</TD>   
        <TD CLASS="TDheader" ALIGN="center">
            bhs<br />overpaid<br />total</TD>   
    </TR>
    <TR>
        <TD COLSPAN="13" BGCOLOR="Blue">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    
    <!---statement totals***************************************************--->
    <CFSET counter = 1>
    <CFSET pastDue_starting = 19997.44>
    <CFLOOP QUERY="q_dueDates">
        <CFQUERY NAME="q_sumsOpa" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT SUM(chargesAndCredits) as opaSum
            FROM tb_statements
            WHERE paymentDueDate = '#paymentDueDate#'
            AND (isBHS != 1 OR isBHS IS NULL)
        </CFQUERY>
        <CFQUERY NAME="q_sumsBhs" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT SUM(chargesAndCredits) as bhsSum
            FROM tb_statements
            WHERE paymentDueDate = '#paymentDueDate#'
            AND isBHS = 1
        </CFQUERY>
        <CFSCRIPT>     
            statementDate    = DateFormat(DateAdd("D",  3,  paymentDueDate) - 13,"mm/dd/yy");
            currentOpa       = DecimalFormat(q_sumsOpa.opaSum);
            currentBhs       = DecimalFormat(q_sumsBhs.bhsSum);
            
            currentTotal     = DecimalFormat(cleanFormat(currentOpa) + cleanFormat(currentBhs));
            if(counter EQ 1){
                pastDue      = DecimalFormat(pastDue_starting);                
            }else{
                pastDue      = DecimalFormat(cleanFormat(balanceDue));
            }
            totalDue         = DecimalFormat(cleanFormat(currentTotal) + cleanFormat(balanceDue));
            
    /*
            opaPaid          = DecimalFormat();
            bhsPaid          = DecimalFormat();
            
            opaOverpaid      = DecimalFormat();
            bhsoverPaid      = DecimalFormat();
            
            balanceDue       = DecimalFormat();
            bhsoverPaidTotal = DecimalFormat(); */
        </CFSCRIPT>
        
        <CFOUTPUT>
            <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:15;padding-right:10">
                    #counter#</TD>	
                    
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10">
                    #statementDate#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10;border-left:1px solid black">
                    #currentOpa#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10;border-right:1px solid black">
                    #currentBhs#</TD> 
                    
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10">
                    #currentTotal#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15">
                    #pastDue#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10">
                    #totalDue#</TD> 
                    <!--- 
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10;padding-right:10;border-left:1px solid black">
                    #opaPaid#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10;border-right:1px solid black">
                    #bhsPaid#</TD> 
                    
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10">
                    #opaOverpaid#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10;border-right:1px solid black">
                    #bhsoverPaid#</TD> 
                    
                <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10">
                    #balanceDue#</TD> 
                <TD CLASS="TDdata" ALIGN="right" STYLE="padding-left:15;padding-right:10">
                    #bhsoverPaidTotal#</TD>  --->
            </TR>
        </CFOUTPUT>
        <CFIF NOT counter MOD 4>
            <TR>
                <TD COLSPAN="13" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="13" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        </CFIF>
        <CFSET counter = counter++><!--- 
        <CFSET pastDue = pastDue - opaPaid - bhsPaid> --->
    </CFLOOP>
        <TR>
            <TD COLSPAN="2" BGCOLOR="blue">
                <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
        </TR> 
        
        
     <!---total*************************************************************--->   <!--- 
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
    </TR> --->
</TABLE>