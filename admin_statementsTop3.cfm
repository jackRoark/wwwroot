<!--- ==========================================================================

Template:           admin_statementsTop3.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               4/9/2006 

Description:        payments 

Notes:              
                        
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="notPublic.inc"> --->
<CFSETTING requestTimeOut = "1800">

<!---payments--->
<CFQUERY NAME="q_payments" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_acenetPayments
    ORDER BY dt_datePayment ASC
</CFQUERY>
<CFQUERY NAME="q_paymentsTotal" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(sm_paymentAmount) AS paymentsGrandTotal
    FROM tb_acenetPayments
</CFQUERY>


<HEAD>
<TITLE>Statements</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
</HEAD>

<!---payments----------------------------------------------------------------->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <TD ALIGN="center" COLSPAN="4" CLASS="tableHeaders">
            BHS Payments</TD>
    </TR>
    <TR>
        <TD COLSPAN="4" BGCOLOR="cccccc">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    <TR>
        <TD CLASS="TDheader" ALIGN="center">
            </TD>		
        <TD CLASS="TDheader"ALIGN="center">
            date</TD>	
        <TD CLASS="TDheader" ALIGN="center">
            amount</TD>	
        <TD CLASS="TDheader" ALIGN="center">
            notes</TD>	
    </TR>
    <TR>
        <TD COLSPAN="4" BGCOLOR="Blue">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
    
    <CFOUTPUT QUERY="q_payments">
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            <TD CLASS="TDdata"><!---
                #q_payments.currentRow#---></TD>	
            <TD CLASS="TDdata" ALIGN="center" STYLE="padding-left:10;padding-right:5">
                #DateFormat(dt_datePayment,"mm/dd/yy")#</TD>	
            <TD CLASS="TDdata" ALIGN="right" STYLE="padding-right:10">
                #DecimalFormat(sm_paymentAmount)#</TD>	
            <TD CLASS="TDdata" STYLE="padding-left:10;background-color:Ivory;white-space:nowrap">
                #vc_notes#</TD>	
        </TR>
        <CFIF NOT q_payments.currentRow MOD 4>
            <TR>
                <TD COLSPAN="4" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="4" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
            </TR>
        </CFIF>
    </CFOUTPUT>
    <TR>
        <TD COLSPAN="4" BGCOLOR="black">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>
        <TR>
            <TD CLASS="TDdata">
                &nbsp;</TD>	
            <TD CLASS="TDdata" ALIGN="center"></TD>	
            <TD CLASS="TDdata" ALIGN="right" STYLE="padding-right:10">
                <CFOUTPUT>#DecimalFormat(q_paymentsTotal.paymentsGrandTotal)#</CFOUTPUT></TD>	
        </TR>
    
</TABLE>