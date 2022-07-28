<!--- ==========================================================================

Template:           admin_orders.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/19/2004 

Description:        the updates, inserts of admin_orders.cfm 
                    and the functions 

Notes:              update, insert by orderNumber, not by thisInvoiceNumber, 
                    because orderNumber can't be altered and thisInvoiceNumber
                    can because it's used for finding invoices 
                    
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFIF IsDefined("FORM.text_grandTotalAcenet")>
    <CFIF (FORM.hidden_runningTotal_cost + (FORM.hidden_runningTotal_line * 2) + FORM.text_shipping) NEQ FORM.text_grandTotalAcenet>
        <SCRIPT>alert('Amounts in admin DO NOT EQUAL Grand total in acenet.\n\n(Nothing was saved.')</SCRIPT>
        <CFEXIT>
    </CFIF>
    
<CFELSE><!--- 
        <SCRIPT>alert('form didn\'t go')</SCRIPT> --->
</CFIF>

<!---test for any form element--->
<CFIF IsDefined("FORM.TEXT_SHIPPING")><!---
<CFDUMP VAR="#FORM#">--->
        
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
                SET sm_shipping             = #FORM.text_shipping#,
                    vc_notes                = '#FORM.textArea_notes#',
                    b_orderPlaced           = #FORM.checkBox_orderPlaced#,
                    b_checkTransit          = #FORM.checkBox_checkTransit#,
                    b_actionNeeded          = #FORM.checkBox_actionNeeded#,
                    b_emailedCustomer       = #FORM.checkBox_emailedCustomer#,
                    b_waitingForResponse    = #FORM.checkBox_waitingForResponse#,
                    b_refundIssued          = #FORM.checkBox_refundIssued#,
                    b_doClaim               = #FORM.checkBox_doClaim#,
                    b_claimDone             = #FORM.checkBox_claimDone#,
                    b_checkStatement        = #FORM.checkBox_checkStatement#,
                    b_statementChecked      = #FORM.checkBox_statementChecked#,
                    b_closed                = #FORM.checkBox_closed#
                    
                WHERE pk_orderDetailsID     = #q_checkIfInvoiceNumberPresent.pk_orderDetailsID#
            </CFQUERY>
        <CFELSE>
            <CFQUERY Name="q_insertAcenetCost" Datasource="#application.bhsOrderInfo1#">
                INSERT tb_orderDetails(
                    vc_orderNumber,
                    sm_shipping,
                    vc_notes,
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
                    b_closed
                    
                    )
                VALUES(
                    '#FORM.orderNumber#',
                    #FORM.text_shipping#,
                    '#FORM.textArea_notes#',
                    #FORM.checkBox_orderPlaced#,
                    #FORM.checkBox_checkTransit#,
                    #FORM.checkBox_actionNeeded#,
                    #FORM.checkBox_emailedCustomer#,
                    #FORM.checkBox_waitingForResponse#,
                    #FORM.checkBox_refundIssued#,
                    #FORM.checkBox_doClaim#,
                    #FORM.checkBox_claimDone#,
                    #FORM.checkBox_checkStatement#,
                    #FORM.checkBox_statementChecked#,
                    #FORM.checkBox_closed#
                    )
            </CFQUERY>
            
        </CFIF>
            
    <!---ACENET COST----------------------------------------------------------->
    <!---get all costs and skus which all have the same name--->         
    <CFSCRIPT>
        list_cost = FORM.text_cost;
        list_sku = FORM.text_sku;
        length = ListLen(list_cost);
    </CFSCRIPT>
    
    <CFLOOP INDEX="i" FROM="1" TO="#length#">
        <!---get the list elements one by one--->
        <CFSCRIPT>
            thisCost    = ListGetAt(list_cost, i);
            thisSKU     = ListGetAt(list_sku, i);
        </CFSCRIPT>
        <!---check if this invoinceNumber/aceNumber combination already exists--->
        <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT * 
            FROM tb_acenetCost
            WHERE vc_orderNumber = '#FORM.orderNumber#'
            AND in_aceNumber = #thisSKU#    
        </CFQUERY>
        
        <!---update or insert accordingly--->
        <CFIF q_checkIfPresent.RecordCount GT 0>
            <CFQUERY Name="q_updateAcenetCost" Datasource="#application.bhsOrderInfo1#">
                UPDATE tb_acenetCost
                SET sm_acenetCost = #thisCost#
                    
                WHERE in_aceNumber = #thisSKU#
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
                    #thisSKU#,
                    #thisCost#
                    )
            </CFQUERY>
        </CFIF>
    </CFLOOP>
</CFIF>






<CFFUNCTION NAME="getCost" RETURNTYPE="any">

    <CFARGUMENT NAME="arg_aceNumber" TYPE="any" REQUIRED="Yes">
    
    <CFQUERY NAME="q_costDB" DATASOURCE="#application.bhs_inventory1#">
        SELECT each_cost, dom_qty
        FROM tb_detail
        WHERE stk_num = '#arg_aceNumber#'    
    </CFQUERY>
    <CFIF q_costDB.each_cost GT 0>
        <CFSET costDB = (q_costDB.each_cost + (q_costDB.each_cost * .10)) *  q_costDB.dom_qty>
    <CFELSE>
        <CFSET costDB = 0>
    </CFIF>
    
    
    <CFQUERY NAME="q_costAcenet" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT sm_acenetCost
        FROM tb_acenetCost
        WHERE in_aceNumber = '#Trim(arg_aceNumber)#'    
        AND vc_orderNumber = '#Trim(thisInvoiceNumber)#'  
    </CFQUERY>
    <CFIF q_costAcenet.RecordCount EQ 0>
        <CFSET costAcenet = costDB>
    <CFELSE>
        <CFSET costAcenet = q_costAcenet.sm_acenetCost>
    </CFIF>
    
    
    
    <CFSET cost = StructNew()> 
    <CFSET cost.DB     = DecimalFormat(costDB)>
    <CFSET cost.acenet = DecimalFormat(costAcenet)>
    <CFRETURN cost>


</CFFUNCTION>

        