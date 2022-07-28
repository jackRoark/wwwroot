<!--- ==========================================================================

Template:           admin_statements_invoiceDetail.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               4/4/2006

Description:        popup for invoice detail saved as text from acenet

Notes:              javascript:popWindow('admin_statements_invoiceDetail.cfm?aceInvoiceNumber=09053D2E109&statementDate=05/02/08','win_updateComment','400','400','100','100','no','yes')

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSET folderName = DateFormat(URL.statementDate,  'yymmdd')>


<CFSET browsePath = "http://assets.buyHardwareSupplies.com/statements/invoices/" & folderName & "/" & URL.aceInvoiceNumber & ".pdf">
<CFLOCATION URL="#browsePath#" ADDTOKEN="No">




<CFSET folderPath = "E:\sites\buyHardwareSupplies\acenet\statements\whseClaimAdj\" & folderName & "\">
<CFSET invoiceNumber = URL.aceInvoiceNumber>
<CFSET invoiceNumber_ohneExt = SpanExcluding(invoiceNumber,".")>
<CFSET invoiceNumber_short = Left(invoiceNumber,8)>
<CFSET invoiceNumber_shorter = Left(invoiceNumber,7)>

<CFDIRECTORY ACTION="LIST" DIRECTORY="#folderPath#" NAME="fileList_invoices">

<CFQUERY NAME="q_theFile" dbtype="query">
    SELECT name
    FROM fileList_invoices
    WHERE name LIKE '%#invoiceNumber_ohneExt#%'
</CFQUERY>
<TITLE>Show Invoice</TITLE>

<CFIF q_theFile.RecordCount EQ 1>
    <!--- show the file --->
	<CFSET browsePath = "http://buyhardwaresupplies.com/invoicePDFS/" & folderName & "/" & q_theFile.name>
	<CFLOCATION URL="#browsePath#" ADDTOKEN="No">
<CFELSEIF q_theFile.RecordCount EQ 0>
    0 found<br />
	<cfoutput><B>#invoiceNumber_ohneExt#</B> was NOT found in folder <B>#folderName#</B></cfoutput> <br />
	(<cfdump var="#folderPath#">)<!---

    entire list<br /><br />
	<CFDIRECTORY ACTION="LIST" DIRECTORY="#folderPath#" NAME="dir_all">
    <CFOUTPUT QUERY="dir_all">#name#<br /></CFOUTPUT> --->
<CFELSE>
    record count greater than 1<!---
	<CFOUTPUT QUERY="dir_all">
		<CFSET browsePath = "http://buyhardwaresupplies.com/invoicePDFS/" & #folderName# & "/" & #q_theFile.name#>
		<A HREF="#browsePath#">#q_theFile.name#</A><br />
	</CFOUTPUT> --->
</CFIF>














<!---

<CFDUMP VAR="#invoiceNumber#" LABEL="invoiceNumber">
<BR>
<cfdump var="#q_theFile#" LABEL="q_theFile">
<HL>
<CFQUERY NAME="q_theFiles" dbtype="query">
    SELECT *
    FROM fileList_invoices
    WHERE name LIKE '%#invoiceNumber_short#%'
</CFQUERY>
<CFDUMP VAR="#invoiceNumber_short#">
<BR>
<cfdump var="#q_theFiles#">
<HL>
<CFQUERY NAME="q_theFiless" dbtype="query">
    SELECT *
    FROM fileList_invoices
    WHERE name LIKE '%#invoiceNumber_shorter#%'
</CFQUERY>
<CFDUMP VAR="#invoiceNumber_shorter#">
<BR>
<cfdump var="#q_theFiless#">

<CFIF q_theFile.RecordCount GT 1>
list
<CFELSEIF q_theFile.RecordCount EQ 0>
entire list
<CFELSE>
    show the file
</CFIF>


RemoveChars(string, start, count)

 --->

<!---


<CFSET pdfURL = "http://tonybilbao.com/acenetPDFs/" & folderName & "/" & aceInvoiceNumber & ".pdf" >



<CFIF folderName GT '080124'>
    ONE turd<BR><BR><!---
    <CFLOCATION URL="#pdfURL#" ADDTOKEN="No"> --->
    <SCRIPT>location.href = '<CFOUTPUT>#pdfURL#</CFOUTPUT>'</SCRIPT>
<CFELSE>
    TWO turds<BR><BR>
        <CFSET path = "E:\sites\buyHardwareSupplies\acenet\statements\whseClaimAdj\" & folderName & "\" & aceInvoiceNumber & ".txt">
        <CFFILE ACTION="READ" FILE="#path#" VARIABLE="theContent">
        <BR>
        <SPAN STYLE="font-size:11px"><CFOUTPUT>#HTMLCodeFormat(theContent)#</CFOUTPUT></SPAN>
</CFIF>


 --->