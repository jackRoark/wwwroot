<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhsOrderInfo1#">
    	SELECT *
    	FROM tb_sellerCentralOrders    	
    	WHERE ch_AmazonOrderID = '#URL.amzOrderNumber#'
    </CFQUERY>