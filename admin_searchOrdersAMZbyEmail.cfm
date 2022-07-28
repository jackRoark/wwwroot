<!--- ==========================================================================

Template:           admin_searchOrdersEBAY.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/9/2008  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

    <CFQUERY NAME="q_allBHS" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT * 
        FROM tb_mwsOrders 
        WHERE vc_BuyerEmail = '#URL.bhsBuyerEmail#'
    </CFQUERY>
        
	<B style=color:green><CFOUTPUT>#URL.bhsBuyerEmail#</CFOUTPUT></B> is/are:<BR><BR>
	<CFIF q_allBHS.RecordCount EQ 0>
		<DIV align=center style=color:red>(none)</span><br />go <a href="#" onClick="history.go(-3)">Back</a>
    <CFELSEIF q_allBHS.RecordCount EQ 1>
        <CFOUTPUT QUERY="q_allBHS"><!--- 
            <A HREF="admin_orders2.0.cfm?thisInvoiceNumber=#ch_AmazonOrderId#" TARGET="frame_admin">#ch_AmazonOrderId#</A>, #dt_PurchaseDate#<BR> --->
            <SCRIPT>
                top.frame_admin.location.href = 'http://52.226.68.22/admin_orders2.0.cfm?thisInvoiceNumber=#ch_AmazonOrderId#&dontLoad&dontLoad2';
            </SCRIPT>
        </CFOUTPUT>
    <CFELSE>
        <CFOUTPUT QUERY="q_allBHS">
            <A HREF="admin_orders2.0.cfm?thisInvoiceNumber=#ch_AmazonOrderId#" TARGET="frame_admin">#ch_AmazonOrderId#</A>, #dt_PurchaseDate#<BR>
        </CFOUTPUT>
	</CFIF>
