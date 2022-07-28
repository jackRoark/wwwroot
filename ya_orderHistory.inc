<!--- ==========================================================================

Template:           ya_orderHistory.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com
Date:               9/5/2004

Description:        display an invoice from the past

Notes:              the code that grabs info is the same from
                    thankYou_printThisInvoice.cfm, hence include
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="invoicePuller.inc">
<TABLE ALIGN="center" CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="600">
    <TR>
        <TD ALIGN="right">
            <A HREF="template_yourAccount.cfm" CLASS="printThisInvoice">Back to Your Account</A><BR><BR>
            <A HREF="javascript:popWindow('thankYou_printThisInvoice.cfm?invoiceNumber=<CFOUTPUT>#this_invoiceNumber#</CFOUTPUT>','win_invoice','700','450','0','0','no','yes')"><IMG SRC="images/printer.gif" WIDTH="19" HEIGHT="11" ALT="" BORDER="0" ALIGN="absmiddle"></A> <A HREF="javascript:popWindow('thankYou_printThisInvoice.cfm?invoiceNumber=<CFOUTPUT>#this_invoiceNumber#</CFOUTPUT>','win_invoice','700','450','0','0','no','yes')" CLASS="printThisInvoice">Print This Invoice</A><BR><BR></TD>	
    </TR>
</TABLE>
<CFINCLUDE TEMPLATE="thankYou_content.inc">

<DIV ALIGN="center" STYLE="padding:100"></DIV>