<!--- ==========================================================================

Template:           admin_statementsBottom.cfm 
Author:             Tony Bilbao (tbilbao@buyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               1/16/2005  

Description:        bottom frame of statements admin 

Notes:              default to current orders newer than current statement
                    includes CFFUNCTION name="highlightRSC" 
                        
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="notPublic.inc"> --->
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="URL.sort" DEFAULT="aceDocNum">
<CFPARAM NAME="isBHS" DEFAULT="1">


<!--- for dropdown *********************************************************--->
<!--- all payment due dates --->
<CFQUERY NAME="q_dueDates" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT paymentDueDate
    FROM tb_statements
    WHERE paymentDueDate > '10/17/2004' <!---statementDates > 10/7/04--->
    ORDER BY paymentDueDate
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


<CFQUERY NAME="q_newBillings" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    <!---AND (isPreviousBillingsNowDue IS NULL  OR  isPreviousBillingsNowDue = 0)    --->
    AND asterisk = '*'
    ORDER BY #URLDecode(URL.sort)#
</CFQUERY>
            <!---for futureStatement--->
            <CFIF q_newBillings.RecordCount IS 0>
                <CFQUERY NAME="q_SOAs" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT  *
                    FROM tb_specialOrderListings
                    WHERE dt_createDate >= '#thisFirstProcessedDate#'
                    ORDER BY vc_aceInvoiceNumber_acenet
                </CFQUERY>
                <CFQUERY NAME="q_sumSOAs_bhs" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT SUM(sm_totalCost) AS sumSOAs_bhs
                    FROM tb_specialOrderListings
                    WHERE dt_createDate >= '#thisFirstProcessedDate#'
                    AND vc_logonID != 'master'
                </CFQUERY>
                <CFQUERY NAME="q_sumSOAs_opa" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT SUM(sm_totalCost) AS sumSOAs_opa
                    FROM tb_specialOrderListings
                    WHERE dt_createDate >= '#thisFirstProcessedDate#'
                    AND vc_logonID = 'master'
                </CFQUERY>
            </CFIF>        
<CFQUERY NAME="q_previousBillingsNowDue" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND (asterisk <> '*' OR asterisk IS NULL OR asterisk = '')
    <!---since I had erroneously inserted past dues in the past, I can't filter by asterisk = '' so I added the following column---> <!---
    AND isPreviousBillingsNowDue = 1--->
    ORDER BY #URLDecode(URL.sort)#
</CFQUERY>

<CFQUERY NAME="q_sumNewBillings_bhs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumNewBillings_bhs
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND asterisk = '*'
    AND isBHS = 1
</CFQUERY>
<CFQUERY NAME="q_sumNewBillings_opa" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumNewBillings_opa
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND asterisk = '*'
    AND isBHS = 0
</CFQUERY>
<CFQUERY NAME="q_sumNewBillings_both" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumNewBillings_both
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'<!--- 
    AND asterisk = '*' --->
</CFQUERY>

<CFQUERY NAME="q_sumPreviousBillings_bhs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumPreviousBillings_bhs
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND (asterisk <> '*' OR asterisk IS NULL OR asterisk = '')
    AND isBHS = 1
</CFQUERY>
<CFQUERY NAME="q_sumPreviousBillings_opa" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumPreviousBillings_opa
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND (asterisk <> '*' OR asterisk IS NULL OR asterisk = '')
    AND isBHS = 0
</CFQUERY>
<CFQUERY NAME="q_sumPreviousBillings_both" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumPreviousBillings_both
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND (asterisk <> '*' OR asterisk IS NULL OR asterisk = '')
</CFQUERY>

<CFQUERY NAME="q_sumBoth_bhs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumBoth_bhs
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND isBHS = 1
</CFQUERY>
<CFQUERY NAME="q_sumBoth_opa" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumBoth_opa
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
    AND isBHS = 0
</CFQUERY>
<CFQUERY NAME="q_sumBoth_both" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(chargesAndCredits) AS sumBoth_both
    FROM tb_statements
    WHERE paymentDueDate = '#URL.thisPaymentDueDate#'
</CFQUERY>

<CFFUNCTION name="highlightRSC" returnType="string" access="public">      
    <CFARGUMENT name="arg_thisInvoiceNumber" type="string" required="Yes">
    <CFIF Left(ARGUMENTS.arg_thisInvoiceNumber,4) IS "9053" AND Len(ARGUMENTS.arg_thisInvoiceNumber) GT 7>
        <CFIF NOT IsNumeric(Mid(ARGUMENTS.arg_thisInvoiceNumber,7,1))>
            <CFSET invoiceNubmerRSC = Insert("<SPAN STYLE=color:red>", ARGUMENTS.arg_thisInvoiceNumber, 6)>
            <CFSET invoiceNubmerRSC = Insert("</SPAN>", invoiceNubmerRSC, 29)>
        <CFELSE>
            <CFSET invoiceNubmerRSC = ARGUMENTS.arg_thisInvoiceNumber>
        </CFIF>
    <CFELSEIF Left(ARGUMENTS.arg_thisInvoiceNumber,5) IS "09053" AND Len(ARGUMENTS.arg_thisInvoiceNumber) GTE 7>
        <CFIF NOT IsNumeric(Mid(ARGUMENTS.arg_thisInvoiceNumber,8,1))>
            <CFSET invoiceNubmerRSC = Insert("<SPAN STYLE=color:red>", ARGUMENTS.arg_thisInvoiceNumber, 7)>
            <CFSET invoiceNubmerRSC = Insert("</SPAN>", invoiceNubmerRSC, 30)>
        <CFELSE>
            <CFSET invoiceNubmerRSC = ARGUMENTS.arg_thisInvoiceNumber>
        </CFIF>
    <CFELSE>
        <CFSET invoiceNubmerRSC = ARGUMENTS.arg_thisInvoiceNumber>
    </CFIF>
    <CFRETURN invoiceNubmerRSC>
</CFFUNCTION>


<HEAD>
<TITLE>Statements</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<STYLE>TD{white-space:nowrap}</STYLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
</HEAD>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">



<FORM METHOD="post">
<TR>
    <TD COLSPAN="8" STYLE="padding-bottom:3"><B>STATEMENT: </B>
        <SELECT NAME="select_paymentDueDate" STYLE="font-family:tahoma;font-size:11px;font-weight:bold" ONCHANGE="location.href='?thisPaymentDueDate=' + this.options[this.selectedIndex].value;this.disable = true">
         <!---these are in db--->
            <CFOUTPUT QUERY="q_dueDates">
                <CFSET paymentDueDate = DateFormat(paymentDueDate,"mm/dd/yy")>
                <CFSET statementDate = DateFormat(DateAdd("D",-10,paymentDueDate),"mm/dd/yy")>
    	        <OPTION VALUE="#DateFormat(paymentDueDate,"mm/dd/yy")#"<CFIF DateFormat(paymentDueDate,"mm/dd/yy") IS thisPaymentDueDate> SELECTED</CFIF>>#statementDate#</OPTION>       
            </CFOUTPUT>
            <!---and this one not yet--->
            <CFOUTPUT>
    	        <OPTION VALUE="#futurePaymentDueDate#"<CFIF futurePaymentDueDate IS URL.thisPaymentDueDate>SELECTED</CFIF> STYLE="color:gray">#futureStatementDate#</OPTION> 
        </SELECT><B>&nbsp;&nbsp;(Due Date: #thisPaymentDueDate#)</B><SPAN style="padding-left:120px">view the actual
        <B><A HREF="http://assets.buyhardwaresupplies.com/statements/PDFs/#Mid(thisStatementDate,7,2)##Mid(thisStatementDate,1,2)##Mid(thisStatementDate,4,2)#.pdf" TARGET="sameWindow">PDF</A></B>&nbsp;<!--- 
                <A HREF="https://obdocs.aceservices.com/ACENETPrintV2/Viewer.aspx?KT110=09053&KT163=#thisStatementDate#&doctypeid=149" TARGET="sameWindow">_</A> ---></TD></SPAN><BR>
        Invoices processed from #thisFirstProcessedDate# to #thisLastProcessedDate#<BR>
        Orders &nbsp; extracted<IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0" WIDTH="6" HEIGHT="1">from #thisFirstEXtractedDate# to #thisLastEXtractedDate#</TD>	
            </CFOUTPUT>
</TR>
</FORM>
<!---NEW BILLINGS***********************************************************--->
<TR>
    <TD COLSPAN="8" BGCOLOR="black">
        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0" HEIGHT="1"></TD>	
</TR>
<TR>
    <TD COLSPAN="8" BGCOLOR="aliceblue" STYLE="padding:3;font-weight:bold">
        New Billings</TD>	
</TR>
<TR>
    <TD COLSPAN="8" BGCOLOR="black">
        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
</TR>
<TR>
	<TD ALIGN="center"><A HREF="?sort=processedDate&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">processed<BR>date</A></TD>
	<TD ALIGN="center"><A HREF="?sort=purchaseOrderNum&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">po #<BR>(bhs inv. #)</A></TD>
	<TD ALIGN="center"><A HREF="?sort=invoiceNumber&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">ace<BR>inv. #</A></TD>
	<TD ALIGN="center"><A HREF="?sort=aceDocNum&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">ace<BR>doc num</A></TD><!---
	<TD ALIGN="center"><A HREF="?sort=asterisk&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">*</A></TD>
    <TD ALIGN="center"><A HREF="?sort=j&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">j</A></TD>--->
    <TD ALIGN="center"><A HREF="?sort=<CFOUTPUT>#URLEncodedFormat('isBHS,chargesAndCredits')#</CFOUTPUT>&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">+/-<BR>opa-locka</A></TD>
    <TD ALIGN="center"><A HREF="?sort=<CFOUTPUT>#URLEncodedFormat('isBHS DESC,chargesAndCredits')#</CFOUTPUT>&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">+/-<BR>bhs</A></TD>
    <TD ALIGN="center"><A HREF="?sort=vendorNameOrDesc&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">vendor name or desc</A></TD>
    <TD ALIGN="center">&nbsp;<A HREF="?sort=tonyComment&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">tony comment</A></TD><!---
    <TD ALIGN="center"><A HREF="?sort=o&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">o</A></TD>
    <TD ALIGN="center"><A HREF="?sort=p&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">p</A></TD>
    <TD ALIGN="center"><A HREF="?sort=q&thisPaymentDueDate=<CFOUTPUT>#URL.thisPaymentDueDate#</CFOUTPUT>">q</A></TD>--->
    
</TR>
<TR>
    <TD COLSPAN="8" HEIGHT="5"></TD>	
</TR>
<TR>
    <TD COLSPAN="8" BGCOLOR="CCCCCC">
        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
</TR>
<CFIF q_newBillings.RecordCount GT 0>    
    <CFOUTPUT QUERY="q_newBillings">
        <TR<CFIF isBHS NEQ 1> STYLE="color:aaaaaa"</CFIF> ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
        	<TD>#DateFormat(processedDate,"mm/dd/yy")#</TD>
        	<TD STYLE="padding-right:10;padding-left:10">#purchaseOrderNum#</TD>
        	<TD STYLE="padding-left:10"><A 
                HREF="javascript:
                popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=#invoiceNumber#&statementDate=#thisStatementDate#',
                'win_invoiceDetail','900','800','1','1','no','yes');
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes')" 
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE="view invoice">#highlightRSC(invoiceNumber)#</A></TD>

            <!--- try live doc on acenet after logging in --->
        	<TD STYLE="padding-right:10;padding-left:10" ALIGN="center">#aceDocNum#<!--- <A HREF="javascript:
                popWindow('https://obdocs.aceservices.com/ACENETPrintV2/Viewer.aspx?KT205=#invoiceNumber#&KT110=09053&cqid=125',
                'win_invoiceDetail','900','800','1','1','no','yes');
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes')" 
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE="try live doc on acenet after logging in">_</A> ---></TD><!---
        	<TD>#asterisk#</TD>
            <TD>#j#</TD>--->
            <CFIF isBHS>
                <TD>&nbsp;</TD>
                <TD ALIGN="right" BGCOLOR="eeeeee" STYLE="padding-right:8;padding-left:10">
                        #DecimalFormat(chargesAndCredits)#</TD>
            <CFELSE>
                <TD ALIGN="right" STYLE="padding-right:8;padding-left:10">#DecimalFormat(chargesAndCredits)#</TD>
                <TD BGCOLOR="eeeeee">&nbsp;</TD>
            </CFIF>
            <TD STYLE="padding-left:10;padding-right:10">                <A HREF="javascript:
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes');
                popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=#invoiceNumber#&statementDate=#thisStatementDate#',
                'win_invoiceDetail','900','800','1','1','no','yes')"
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE='view/edit "tony comment" (on the right)'>#LCase(vendorNameOrDesc)#</A></TD>
            <TD STYLE="padding-left:10;padding-right:10" BGCOLOR="Ivory"><A HREF="javascript:
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes');
                popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=#invoiceNumber#&statementDate=#thisStatementDate#',
                'win_invoiceDetail','900','800','1','1','no','yes')"
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE='view/edit'><CFIF IsDefined("tonyComment")>#tonyComment#</CFIF></A></TD><!---
            <TD>#o#</TD>
            <TD>#p#</TD>
            <TD>#q#</TD>--->
            
        </TR>
        <CFIF NOT q_newBillings.currentRow MOD 4>
            <TR>
                <TD COLSPAN="8" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="8" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
            </TR>
        </CFIF>
    </CFOUTPUT>
    <TR>
        <TD COLSPAN="4" HEIGHT="20"></TD>
        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10;color:aaaaaa"><CFOUTPUT><B>#DecimalFormat(q_sumNewBillings_opa.sumNewBillings_opa)#</B></CFOUTPUT></TD>	
        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10"><CFOUTPUT><B>#DecimalFormat(q_sumNewBillings_bhs.sumNewBillings_bhs)#</B></CFOUTPUT></TD>	
        <TD COLSPAN="2"></TD>	
    </TR><!--- 
    <TR>
        <TD COLSPAN="4" HEIGHT="20" STYLE="font-weight:bold" align="right">SubTotal of New Billings:</TD>
        <TD COLSPAN="2" ALIGN="center" STYLE="font-weight:bold">
            <CFOUTPUT>#DecimalFormat(q_sumNewBillings_both.sumNewBillings_both)#</CFOUTPUT></TD>	
        <TD COLSPAN="2"></TD>	
    </TR> --->
    <TR>
        <TD COLSPAN="8" BGCOLOR="black">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
    </TR>
    
    <TR>
        <TD COLSPAN="8" STYLE="padding:20">
            &nbsp;</TD>	
    </TR>
    
    <!---PREVIOUS BILLINGS NOW DUE**********************************************--->
    <TR>
        <TD COLSPAN="8" BGCOLOR="black">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
    </TR>
    <TR>
        <TD COLSPAN="8" BGCOLOR="aliceblue" STYLE="padding:3;font-weight:bold">
            Previous Billings Now Due</TD>	
    </TR>
    <TR>
        <TD COLSPAN="8" BGCOLOR="black">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
    </TR>
    <TR>
        <TD COLSPAN="4"></TD>
        <TD STYLE="color:navy;padding-bottom:2;text-align:center">opa</TD>	
        <TD STYLE="color:navy;padding-bottom:2;text-align:center">bhs</TD>	
        <TD COLSPAN="2"></TD>	
    </TR>
    <TR>
        <TD COLSPAN="8" BGCOLOR="CCCCCC">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
    </TR>
    
    <CFOUTPUT QUERY="q_previousBillingsNowDue">
        <TR<CFIF isBHS NEQ 1> STYLE="color:aaaaaa"</CFIF>  ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
        	<TD>#DateFormat(processedDate,"mm/dd/yy")#</TD>
        	<TD STYLE="padding-right:10;padding-left:10">#purchaseOrderNum#</TD>
            <TD STYLE="padding-left:10"><A 
                HREF="javascript:
                popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=#invoiceNumber#&statementDate=#thisStatementDate#',
                'win_invoiceDetail','900','800','1','1','no','yes');
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes')" 
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE="view invoice">#highlightRSC(invoiceNumber)#</A></TD>
                
            <TD STYLE="padding-right:10;padding-left:10" ALIGN="center">#aceDocNum#<!--- <A HREF="javascript:
                popWindow('https://obdocs.aceservices.com/ACENETPrintV2/Viewer.aspx?KT205=#invoiceNumber#&KT110=09053&cqid=125',
                'win_invoiceDetail','900','800','1','1','no','yes');
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes')" 
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE="try live doc on acenet after logging in">_</A> ---></TD><!---
        	<TD>#asterisk#</TD>
            <TD>#j#</TD>--->
            <CFIF isBHS>
                <TD>&nbsp;</TD>
                <TD ALIGN="right" BGCOLOR="eeeeee" STYLE="padding-right:8;padding-left:10">
                    #DecimalFormat(chargesAndCredits)#</TD>
            <CFELSE>
                <TD ALIGN="right" STYLE="padding-right:8;padding-left:10">#DecimalFormat(chargesAndCredits)#</TD>
                <TD BGCOLOR="eeeeee">&nbsp;</TD>
            </CFIF>
            <TD STYLE="padding-left:10;padding-right:10">                <A HREF="javascript:
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes');
                popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=#invoiceNumber#&statementDate=#thisStatementDate#',
                'win_invoiceDetail','900','800','1','1','no','yes')"
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE='view/edit "tony comment" (on the right)'>#LCase(vendorNameOrDesc)#</A></TD>
            <TD STYLE="padding-left:10;padding-right:10" BGCOLOR="Ivory"><A HREF="javascript:
                popWindow('admin_statementUpdateComment.cfm?statementID=#pk_statementID#',
                'win_updateComment','400','400','100','100','yes','yes');
                popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=#invoiceNumber#&statementDate=#thisStatementDate#',
                'win_invoiceDetail','900','800','1','1','no','yes')"
                CLASS="<CFIF isBHS NEQ 1>linkCommentOpa<CFELSE>linkCommentBHS</CFIF>"
                TITLE='view/edit'><CFIF IsDefined("tonyComment")>#tonyComment#</CFIF></A></TD><!---
            <TD>#o#</TD>
            <TD>#p#</TD>
            <TD>#q#</TD>--->
        </TR>
        <CFIF NOT q_newBillings.currentRow MOD 4>
            <TR>
                <TD COLSPAN="8" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="8" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
            </TR>
        </CFIF>
    </CFOUTPUT>
    <CFOUTPUT>
	    <TR>
	        <TD COLSPAN="4" HEIGHT="20"></TD>
	        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10;color:aaaaaa"><B>#DecimalFormat(q_sumPreviousBillings_opa.sumPreviousBillings_opa)#</B></TD>	
	        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10"><B>#DecimalFormat(q_sumPreviousBillings_bhs.sumPreviousBillings_bhs)#</B></TD>	
	        <TD COLSPAN="2"></TD>	
	    </TR><!--- 
	    <TR>
	        <TD COLSPAN="4" HEIGHT="20" STYLE="font-weight:bold" align="right">SubTotal of Previous Billings Now Due:</TD>
	        <TD COLSPAN="2" ALIGN="center" STYLE="font-weight:bold">
	            #DecimalFormat(q_sumPreviousBillings_both.sumPreviousBillings_both)#</TD>	
	        <TD COLSPAN="2"></TD>	
	    </TR> --->
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="black">
	            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
	    </TR>
	    
	    <TR>
	        <TD COLSPAN="8" STYLE="padding:20">
	            &nbsp;</TD>	
	    </TR>
	    
	    <!---CURRENT ITEMS**********************************************************--->
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="black">
	            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
	    </TR>
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="ffefd5" STYLE="padding:3;font-weight:bold;">
	            Current Items <SPAN style="font-weight:200">&nbsp;&nbsp;#thisStatementDate# (due #thisPaymentDueDate#)</SPAN></TD>	
	    </TR>
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="black">
	            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
	    </TR>
	    <TR>
	        <TD COLSPAN="4"></TD>
	        <TD STYLE="color:navy;padding-bottom:2;text-align:center">opa</TD>	
	        <TD STYLE="color:navy;padding-bottom:2;text-align:center">bhs</TD>	
	        <TD COLSPAN="2"></TD>	
	    </TR>
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="CCCCCC">
	            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
	    </TR>
	    <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
	    	<TD COLSPAN="3">&nbsp;</TD>
	    	<TD>New Billings</TD>
	        <TD STYLE="padding-right:8;padding-left:10;color:aaaaaa;text-align:right">#DecimalFormat(q_sumNewBillings_opa.sumNewBillings_opa)#</TD>
	        <TD STYLE="padding-right:8;padding-left:10;background-color:eeeeee;text-align:right">#DecimalFormat(q_sumNewBillings_bhs.sumNewBillings_bhs)#</TD>
	        <TD></TD>
	        <TD></TD>
	    </TR>
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="CCCCCC">
	            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
	    </TR>
	    <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            <TD COLSPAN="3">&nbsp;</TD>
	    	<TD>Previous Billings</TD>
	        <TD STYLE="padding-right:8;padding-left:10;color:aaaaaa;text-align:right">#DecimalFormat(q_sumPreviousBillings_opa.sumPreviousBillings_opa)#</TD>
	        <TD STYLE="padding-right:8;padding-left:10;background-color:eeeeee;text-align:right">#DecimalFormat(q_sumPreviousBillings_bhs.sumPreviousBillings_bhs)#</TD>
	        <TD></TD>
	        <TD></TD>
	    </TR>
	    <TR>
	        <TD COLSPAN="8" BGCOLOR="CCCCCC">
	            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
	    </TR>
	    <TR>
	        <TD COLSPAN="4" HEIGHT="20"></TD>
	        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10;color:aaaaaa"><B>#DecimalFormat(q_sumBoth_opa.sumBoth_opa)#</B></TD>	
	        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10"><B>#DecimalFormat(q_sumBoth_bhs.sumBoth_bhs)#</B></TD>	
	        <TD COLSPAN="2"></TD>	
	    </TR>
	    <TR>
            <TD COLSPAN="4" HEIGHT="20" STYLE="font-weight:bold" align="right">SubTotal of Current Items:</TD>
	        <TD COLSPAN="2" ALIGN="center" STYLE="font-weight:bold">
	            #DecimalFormat(q_sumBoth_both.sumBoth_both)#</TD>	
	        <TD COLSPAN="2"></TD>	
	    </TR>
        <TR>
            <TD COLSPAN="8" BGCOLOR="black">
                <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>  
        </TR>
    </CFOUTPUT>
<CFELSE>
    <CFOUTPUT QUERY="q_SOAs">
        <TR<CFIF vc_logonID EQ "master"> STYLE="color:aaaaaa"</CFIF>  ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
        	<TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD>
            <TD STYLE="padding-right:10;padding-left:10">#vc_customerPON#</TD>
        	<TD>#highlightRSC(vc_aceInvoiceNumber_acenet)#</TD>
            <TD align=center>-</TD>
            <CFIF vc_logonID NEQ "master">
                <TD>&nbsp;</TD>
                <TD ALIGN="right" BGCOLOR="eeeeee" STYLE="padding-right:8;padding-left:10">
                        #DecimalFormat(sm_totalCost)#</TD>
            <CFELSE>
                <TD ALIGN="right" STYLE="padding-right:8;padding-left:10">#DecimalFormat(sm_totalCost)#</TD>
                <TD BGCOLOR="eeeeee">&nbsp;</TD>
            </CFIF>
            <TD STYLE="padding-left:10;padding-right:10"><CFIF vc_logonID EQ "master">#vc_shippingMethod#</CFIF></A></TD>
            <TD STYLE="padding-left:10;padding-right:10" BGCOLOR="Ivory">&nbsp;</TD>
        </TR>
        <CFIF NOT q_SOAs.currentRow MOD 4>
            <TR>
                <TD COLSPAN="8" BGCOLOR="Blue">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
            </TR>
        <CFELSE>
            <TR>
                <TD COLSPAN="8" BGCOLOR="CCCCCC">
                    <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"  HEIGHT="1"></TD>	
            </TR>
        </CFIF>
    </CFOUTPUT>
    <TR>
        <TD COLSPAN="4" HEIGHT="20"></TD>
        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10;color:aaaaaa"><CFOUTPUT><B>#DecimalFormat(q_sumSOAs_opa.sumSOAs_opa)#</B></CFOUTPUT></TD>	
        <TD ALIGN="right" STYLE="padding-right:8;padding-left:10"><CFOUTPUT><B>#DecimalFormat(q_sumSOAs_bhs.sumSOAs_bhs)#</B></CFOUTPUT></TD>	
        <TD COLSPAN="2"></TD>	
    </TR>
</CFIF>
<TR>
    <TD COLSPAN="8" align=center>
        <BR><CFOUTPUT>
                view the actual <B><A HREF="http://assets.buyhardwaresupplies.com/statements/PDFs/#Mid(thisStatementDate,7,2)##Mid(thisStatementDate,1,2)##Mid(thisStatementDate,4,2)#.pdf" TARGET="sameWindow">PDF</A></B>&nbsp;<!--- 
                <A HREF="https://obdocs.aceservices.com/ACENETPrintV2/Viewer.aspx?KT110=09053&KT163=#thisStatementDate#&doctypeid=149" TARGET="sameWindow">_</A> --->
                <BR><BR>
                <A HREF="##">top</A></TD>  
        </CFOUTPUT></TR>
</TABLE>