<!--- ==========================================================================

Template:           admin_checkIfOrderAlreadyPlaced.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/28/2008 

Description:        to make sure orders aren't placed twice

Notes:              see also admin_orders.inc 
                    this is an iframe from admin_orders.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<BODY>


        <!---check if this invoinceNumber already exists--->
        <CFQUERY NAME="q_checkIfInvoiceNumberPresent" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT pk_orderDetailsID 
            FROM tb_orderDetails
            WHERE vc_orderNumber = '#URL.orderNumber#'
        </CFQUERY>
        
        
        <!---update or insert accordingly--->
        <CFIF q_checkIfInvoiceNumberPresent.RecordCount GT 0>
            <!--- update only if  b_nameWasClicked is false --->
            <CFQUERY NAME="q_checkIfNameWasClickedIsTrue" DATASOURCE="#application.bhsOrderInfo1#">
                SELECT b_nameWasClicked
                FROM tb_orderDetails
                WHERE vc_orderNumber = '#URL.orderNumber#'
            </CFQUERY>
            <CFIF q_checkIfNameWasClickedIsTrue.b_nameWasClicked IS 0>
                <CFQUERY NAME="q_updateIDs" DATASOURCE="#application.bhsOrderInfo1#">
                    UPDATE tb_orderDetails
                    SET b_nameWasClicked = 1,                    
                    WHERE vc_orderNumber = '#URL.orderNumber#'
                </CFQUERY>
            <CFELSE>
                <SCRIPT>
                    //win_message = window.open('admin_checkIfOrderAlreadyPlaced_message.cfm?orderNumber=<CFOUTPUT>#URL.orderNumber#</CFOUTPUT>','newWin','width=600,height=600');win_message.focus();
                    top.frame_local.location.href = "admin_checkIfOrderAlreadyPlaced_message.cfm?orderNumber=<CFOUTPUT>#URL.orderNumber#</CFOUTPUT>";
                </SCRIPT>
            </CFIF>
        <CFELSE>
            <HR>
            just for visiting
            <HR>
            <CFQUERY Name="q_insertAcenetCost" Datasource="#application.bhsOrderInfo1#">
                INSERT tb_orderDetails(
                    vc_orderNumber,
                    b_nameWasClicked                    
                    )
                VALUES(
                    '#URL.orderNumber#',
                    1
                    )
            </CFQUERY>
        </CFIF>



</BODY>