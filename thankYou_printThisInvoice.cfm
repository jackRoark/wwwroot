<!--- ==========================================================================

Template:           thankYou_printThisInvoice.cfm 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com 
Date:               5/14/2004 

Description:        contents of popup from thankYou.cfm 

Notes:              copied over from NP 9/04
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="superTop.inc">
<CFINCLUDE TEMPLATE="udf_makeTitleCase.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<HTML>
<HEAD>
<TITLE>BuyHardwareSupplies.com - Invoice #<CFOUTPUT>#URL.invoiceNumber#</CFOUTPUT></TITLE>
<link rel="stylesheet" href="styleSheet.css" type="text/css">
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="printThisPage.js"></SCRIPT>
</HEAD>
<BODY ONLOAD="printThisPage()">

<CFINCLUDE TEMPLATE="invoicePuller.inc">

<BR>
<DIV ALIGN="center">
    <CFINCLUDE TEMPLATE="thankYou_content.inc">
</DIV>
<BR>
</BODY>
</HTML>