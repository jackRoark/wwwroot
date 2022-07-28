<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               2/20/2006  

Description:        see: 
                    http://www.macromedia.com/cfusion/knowledgebase/index.cfm?id=tn_18656
                    http://msdn.microsoft.com/library/default.asp?url=/library/en-us/off2000/html/acsqlINX.asp


Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<CFSET fileToRead = "E:\sites\buyHardwareSupplies\marketing\amazon\lateOrders\LateOrders_today.txt">

<CFQUERY NAME="q_scUnshippedOrders" DATASOURCE="dsn_csvFiles"><!--- had set up dsn_scLateOrders at tab-delimited but doesn't work now dsn_csvFiles does ?! --->
    SELECT  [order-id]          AS this_orderID,
            [purchase-date]     AS this_purchaseDate,
            [payments-date]     AS this_paymentsDate,
            [reporting-date]    AS this_reportingDate,
            [promise-date]      AS this_promiseDate,
            [days-past-promise] AS this_daysPastPromise
    FROM #fileToRead#
</CFQUERY>

<CFLOOP QUERY="q_scUnshippedOrders">

<!--- update the dates --->
    <CFQUERY NAME="u_dates" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_sellerCentralOrders
        SET 
            ch_PurchaseDate     = '#this_purchaseDate#', 
            ch_PaymentsDate     = '#this_paymentsDate#',
            ch_ReportingDate    = '#this_reportingDate#',
            ch_PromiseDate      = '#this_promiseDate#',
            in_DaysPastPromise  = #this_daysPastPromise#
        
        WHERE ch_AmazonOrderID = '#this_orderID#'
    </CFQUERY>

    <!--- update late orders --->
    <CFIF this_daysPastPromise GTE 0>
        <CFQUERY NAME="u_isLateOrder" DATASOURCE="#application.bhsOrderInfo1#">
            UPDATE tb_sellerCentralOrders
            SET b_isLateOrder = 1
            AND ch_AmazonOrderID = '#this_orderID#'
        </CFQUERY>
    </CFIF>
                
                
</CFLOOP>