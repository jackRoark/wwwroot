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
            SELECT pk_orderDetailsID, dt_dateOrderPlaced
            FROM tb_orderDetails
            WHERE vc_orderNumber = '#FORM.orderNumber#'
        </CFQUERY>
        <!--- <CFDUMP VAR="#q_checkIfInvoiceNumberPresent#" EXPAND="yes"> --->

        <!--- determine wheter to record date order was placed ---><!--- 
        <CFSCRIPT>
            if(FORM.checkBox_orderPlaced IS 1 AND q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced IS ""){
                thisDateOrderPlaced = "GetDate()";
            }else{
                // update with whatever was there. iow, no update
                thisDateOrderPlaced = '"#q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced#"';
            }
        </CFSCRIPT> --->
        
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
                    b_closed                = #FORM.checkBox_closed#,
<!--- 
                    dt_dateOrderPlaced      = #thisDateOrderPlaced#, --->
                    <CFIF FORM.checkBox_orderPlaced IS 1 AND q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced IS "">
                        dt_dateOrderPlaced = DATEADD(hour, -4, GetDate()),
                    <CFELSE>
                        dt_dateOrderPlaced = '#q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced#',                        
                    </CFIF>    


                    dt_thisUpdated          = DATEADD(hour, -4, GetDate())
                    
                WHERE pk_orderDetailsID     = #q_checkIfInvoiceNumberPresent.pk_orderDetailsID#
            </CFQUERY>
<!--- THIS ISN'T WORKING!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! --->
            <!--- insert date the first time ---><!--- 
            <CFIF IsNull(q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced) 
                  AND
                  FORM.checkBox_orderPlaced IS 1>
                <CFQUERY Name="q_insertAcenetCost" Datasource="#application.bhsOrderInfo1#">
                    UPDATE tb_orderDetails
                    SET dt_dateOrderPlaced = #Now()#
                    WHERE pk_orderDetailsID     = #q_checkIfInvoiceNumberPresent.pk_orderDetailsID#
                </CFQUERY>  
            </CFIF>         --->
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
                    b_closed,

                    dt_dateOrderPlaced,
                    dt_thisInserted
                    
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
                    #FORM.checkBox_closed#,

                    <CFIF FORM.checkBox_orderPlaced IS 1 AND q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced IS "">
                        DATEADD(hour, -4, GetDate()),
                    <CFELSE>
                        '#q_checkIfInvoiceNumberPresent.dt_dateOrderPlaced#',                        
                    </CFIF>    
                    
                    DATEADD(hour, -4, GetDate())

                    )
            </CFQUERY>
<!--- THIS ISN'T WORKING!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! --->
            <!--- insert date the first time ---><!--- 
            <CFIF FORM.checkBox_orderPlaced IS 1>
                <CFQUERY Name="q_insertAcenetCost" Datasource="#application.bhsOrderInfo1#">
                    UPDATE tb_orderDetails
                    SET dt_dateOrderPlaced = #Now()#
                    WHERE pk_orderDetailsID     = #q_checkIfInvoiceNumberPresent.pk_orderDetailsID#
                </CFQUERY>  
            </CFIF> --->
        </CFIF>
            
    <!---ACENET COST----------------------------------------------------------->
</CFIF>






<CFFUNCTION NAME="getCost" RETURNTYPE="any">

    <CFARGUMENT NAME="arg_aceNumber" TYPE="string" REQUIRED="Yes">
    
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
        WHERE in_aceNumber = '#Trim(Replace(arg_aceNumber,"x",""))#'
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

        