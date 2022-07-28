<!--- ==========================================================================

Template:           queryExcel_statementsPaymentsOpaBhs.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               Apr 18, 2011 

Description:        insert opa data, statement dates, etc into tb_acenetPayments
                    from "statements payments opa bhs" google doc

Notes:              from queryExcel.cfm
                        
=========================================================================== --->

<CFSET fileToRead               = "E:\sites\buyhardwaresupplies\testData\statementsPaymentsOpaBhs.xls">
<CFSET worksheetInFileToRead    = "Sheet1">

<cfquery name="q_excelLines" datasource="db_excel">
   SELECT *
   FROM [#worksheetInFileToRead#$]
   IN '#fileToRead#' 'EXCEL 5.0;'
</cfquery>
<HEAD>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
</HEAD><!--- 
<cfdump var="#q_excelLines.ColumnList#"><CFEXIT> --->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
    <TR>
        <TD>statement_date_payment_appeared_in</TD>
        <TD>bhs</TD>
        <TD>opa</TD>
        <TD>payment_date</TD>
        <TD>notes</TD>
        <TD>intendedToPayThisStatementDate</TD>
        <TD>current data</TD>
    </TR>
<CFLOOP QUERY="q_excelLines">
    <CFIF statement_date_payment_appeared_in EQ "">
        <CFSET thisStatementDate = previousStatementDAte>
    <CFELSE>
        <CFSET thisStatementDate = statement_date_payment_appeared_in>
    </CFIF>
    <!--- get either opa or bhs payment --->
    <CFIF bhs EQ "" AND opa EQ "">
        <CFSET thisPayment = 0.00>
    <CFELSEIF bhs NEQ "" AND opa NEQ "">
        <cfabort showerror="#thisStatementDate#FAGGOT! bhs and opa on same line">
    <CFELSEIF bhs NEQ "">
        <CFSET thisPayment = #bhs#>
        <CFSET isBHS = 1>
    <CFELSE>
        <CFSET thisPayment = #opa#>
        <CFSET isBHS = 0>
    </CFIF>
    
    <CFQUERY NAME="q_sameDateAndPayment" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_acenetPayments
        WHERE dt_datePayment = '#thisStatementDate#'
        AND sm_paymentAmount = #thisPayment#
    </CFQUERY>
    <TR>
        <CFOUTPUT>   
            <TD>#thisStatementDate#&nbsp;</TD>
            <TD>#bhs#&nbsp;</TD>
            <TD>#opa#&nbsp;</TD>
            <TD>#payment_date#&nbsp;</TD>
            <TD>#notes#&nbsp;</TD>
            <TD>#intendedToPayThisStatementDate#&nbsp;</TD>
            <CFIF q_sameDateAndPayment.RecordCount EQ 0>
                <TD>no match</TD>
            <CFELSE>
                <TD>#q_sameDateAndPayment.dt_datePayment#,#q_sameDateAndPayment.sm_paymentAmount#,#q_sameDateAndPayment.vc_notes#</TD>
            </CFIF>
        </CFOUTPUT>
    </TR>
    <CFIF statement_date_payment_appeared_in NEQ "">
        <CFSET previousStatementDAte = statement_date_payment_appeared_in>
    </CFIF>
</CFLOOP>

</TABLE>