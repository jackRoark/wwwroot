<!--- ==========================================================================

Template:           admin_orders2.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2006 

Description:        the updates, inserts of admin_orders2.cfm 
                    and the functions 

Notes:              for the employee admin.  taken from admin_orders.inc 
                    
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<!---
<CFDUMP VAR="#FORM#">--->


<!---test for any form element--->
<CFIF IsDefined("FORM.hidden_costDB")>
    <!---if form was submitted and itemCost or shippingCharges or GrandTotal > 0, meaning order was placed on acenet, then insert/update--->
    <!--- AND (temCost GT 0 OR shippingCharges GT 0 OR GrandTotal GT 0)--->
        
    <!---[first update level2 and] make sure there are no descrepancies---------->
    <CFSCRIPT>
        //to check for discrepancies
        costAdmin       = DecimalFormat(FORM.hidden_costDB * FORM.hidden_thisOnlyQty);
        costAcenet      = DecimalFormat(FORM.text_itemCost);
        shipping        = DecimalFormat(FORM.text_shippingCharges);
        grandTotalAdmin = DecimalFormat(costAdmin + 2 + shipping);
        grandTotalAcenet = DecimalFormat(FORM.text_grandTotal);
        //for tb_orderDetails
        thisShipping        = shipping;
        thisNotes           = 'placed by Hope';
        thisDateOrderPlaced = Now();
        thisOrderPlaced     = 1;
        thisOrderClosed     = 1;
        thisGrandTotal      = grandTotalAcenet;
        //for tb_acenetCost
        thisCostOM          = FORM.text_itemCost / FORM.hidden_thisOnlyQty;
    </CFSCRIPT>
    <CFIF thisShipping GT 9>
        <B STYLE="color:red">Please IM me the following: "thisShipping GT 9 <CFOUTPUT>#FORM.orderNumber#</CFOUTPUT>"<BR>--Tony      </B> 
    </CFIF>    
    
    
    <CFIF grandTotalAdmin NEQ grandTotalAcenet OR costAdmin NEQ costAcenet>
        <CFOUTPUT>
        <TABLE CELLPADDING="1" CELLSPACING="0" BORDER="1">
        <TR>
        	<TD COLSPAN="3"><B STYLE="color:red">Discrepancy:</B></TD>
        </TR>
        <TR>
        	<TD>&nbsp;</TD>
        	<TD>should be:</TD>
        	<TD>what you entered:</TD>
        </TR>
        <TR>
        	<TD>cost</TD>
        	<TD>#costAdmin#</TD>
        	<TD>#costAcenet#</TD>
        </TR><!---
        <TR>
        	<TD>line charge</TD>
        	<TD>2.00</TD>
        	<TD>2.00</TD>
        </TR>--->
        <TR>
        	<TD>shipping</TD>
        	<TD>&nbsp;</TD>
        	<TD>#shipping#</TD>
        </TR>
        <TR>
        	<TD>grand total</TD>
        	<TD>#grandTotalAdmin#</TD>
        	<TD>#grandTotalAcenet#</TD>
        </TR>
        </TABLE>
        </CFOUTPUT>
    <CFELSE><!---
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR>
        	<TD COLSPAN="3"><B STYLE="color:green">Done.</B></TD>
        </TR>
        </TABLE>--->
    </CFIF>

    <!---update level 2--->
    <!---did Grand Total match?--->
        
        
        
        
    <!---ORDER DETAILS-------------------------------------------------------->
    <CFPARAM NAME="FORM.checkBox_orderPlaced"       DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_checkTransit"      DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_actionNeeded"      DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_emailedCustomer"   DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_waitingForResponse" DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_refundIssued"      DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_doClaim"           DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_claimDone"         DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_checkStatement"    DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_statementChecked"  DEFAULT="0" TYPE="boolean">
    <CFPARAM NAME="FORM.checkBox_closed"            DEFAULT="0" TYPE="boolean">
    
        <!---check if this invoinceNumber already exists--->
        <CFQUERY NAME="q_checkIfInvoiceNumberPresent" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT pk_orderDetailsID 
            FROM tb_orderDetails
            WHERE vc_orderNumber = '#FORM.orderNumber#'
        </CFQUERY>
        <!---update or insert accordingly--->
        <CFIF q_checkIfInvoiceNumberPresent.RecordCount GT 0>
            <CFQUERY NAME="q_updateIDs" DATASOURCE="#application.bhsOrderInfo1#">
                UPDATE tb_orderDetails
                SET sm_shipping             = #thisShipping#,
                    vc_notes                = '#thisNotes#',<!---
                    dt_dateOrderPlaced      = #thisDateOrderPlaced#,--->
                    b_orderPlaced           = #thisOrderPlaced#,
                    b_checkTransit          = #FORM.checkBox_checkTransit#,
                    b_actionNeeded          = #FORM.checkBox_actionNeeded#,
                    b_emailedCustomer       = #FORM.checkBox_emailedCustomer#,
                    b_waitingForResponse    = #FORM.checkBox_waitingForResponse#,
                    b_refundIssued          = #FORM.checkBox_refundIssued#,
                    b_doClaim               = #FORM.checkBox_doClaim#,
                    b_claimDone             = #FORM.checkBox_claimDone#,
                    b_checkStatement        = #FORM.checkBox_checkStatement#,
                    b_statementChecked      = #FORM.checkBox_statementChecked#,
                    b_closed                = #thisOrderClosed#,
                    sm_grandTotal           = #thisGrandTotal#
                    
                WHERE pk_orderDetailsID     = #q_checkIfInvoiceNumberPresent.pk_orderDetailsID#
            </CFQUERY>
        <CFELSE>
            <CFQUERY Name="q_insertAcenetCost" Datasource="#application.bhsOrderInfo1#">
                INSERT tb_orderDetails(
                    vc_orderNumber,
                    sm_shipping,
                    vc_notes,
                    dt_dateOrderPlaced,
                    b_orderPlaced,
                    b_checkTransit,
                    b_actionNeeded,
                    b_emailedCustomer,
                    b_waitingForResponse,
                    b_refundIssued,
                    b_doClaim,
                    b_claimDone,
                    b_checkStatement,
                    b_statementChecked,
                    b_closed,
                    sm_grandTotal
                    
                    )
                VALUES(
                    '#FORM.orderNumber#',
                    #shipping#,
                    '#thisNotes#',
                    #thisDateOrderPlaced#,
                    #thisOrderPlaced#,
                    #FORM.checkBox_checkTransit#,
                    #FORM.checkBox_actionNeeded#,
                    #FORM.checkBox_emailedCustomer#,
                    #FORM.checkBox_waitingForResponse#,
                    #FORM.checkBox_refundIssued#,
                    #FORM.checkBox_doClaim#,
                    #FORM.checkBox_claimDone#,
                    #FORM.checkBox_checkStatement#,
                    #FORM.checkBox_statementChecked#,
                    #thisOrderClosed#,
                    #thisGrandTotal#
                    )
            </CFQUERY>            
        </CFIF>
            
    <!---ACENET COST----------------------------------------------------------->
        <!---check if this invoinceNumber/aceNumber combination already exists--->
        <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT * 
            FROM tb_acenetCost
            WHERE vc_orderNumber = '#FORM.orderNumber#'
            AND in_aceNumber = #FORM.text_sku#    
        </CFQUERY>        
        <!---update or insert accordingly--->
        <CFIF q_checkIfPresent.RecordCount GT 0>
            <CFQUERY Name="q_updateAcenetCost" Datasource="#application.bhsOrderInfo1#">
                UPDATE tb_acenetCost
                SET sm_acenetCost = #thisCostOM#
                WHERE vc_orderNumber = '#FORM.orderNumber#'        
                AND in_aceNumber = #FORM.text_sku#
            </CFQUERY>
        <CFELSE>
            <CFQUERY Name="q_insertAcenetCost" Datasource="#application.bhsOrderInfo1#">
                INSERT tb_acenetCost(
                    vc_orderNumber,
                    in_aceNumber,
                    sm_acenetCost
                    )
                VALUES(
                    '#FORM.orderNumber#',
                    #FORM.text_sku#,
                    #thisCostOM#
                    )
            </CFQUERY>
        </CFIF>
</CFIF>




        