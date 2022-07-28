<!--- ==========================================================================

Template:           admin_searchOrdersEBAY.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/9/2008  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFIF Len(URL.bhsBuyerEmail) GT 0>
    <CFQUERY NAME="q_allBHS" DATASOURCE="#application.bhs_cart1#">
        SELECT * 
        FROM tb_invoices 
        WHERE in_customer_id IN (                                
                                SELECT pk_customer_id
                                FROM tb_customers
                                WHERE vc_username = '#Trim(URL.bhsBuyerEmail)#'
                                ) 
		ORDER BY dt_order DESC
    </CFQUERY>
        
	The BHS order number(s) for <B style=color:green><CFOUTPUT>#URL.bhsBuyerEmail#</CFOUTPUT></B> is/are:<BR><BR>
	<CFIF q_allBHS.RecordCount EQ 0>
		<DIV align=center style=color:red>(none)</span><br />go <a href="#" onClick="history.go(-3)">Back</a>
	</CFIF>
    <CFOUTPUT QUERY="q_allBHS">
        <A HREF="admin_orders.cfm?thisInvoiceNumber=#pk_invoice_id#&dontLoad" TARGET="frame_admin">#pk_invoice_id#</A>, #dt_order#<BR>
    </CFOUTPUT><BR><BR><BR><BR><BR>
<CFELSE>    
    Append the BHS buyer's email to the url above (after the "="), then hit Enter to return the BHS order #
</CFIF>
