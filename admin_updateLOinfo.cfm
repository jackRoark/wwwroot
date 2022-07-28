<!--- ==========================================================================

Template:           admin_updateLOinfo.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/26/2008  

Description:        insert/update unshipped info, i.e. 4 dates, # days late 


Notes:              see: query csv, txt in code folder
                    
                    DEPRECATED, using dts_scLateOrders 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">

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

<CFSET counter_lateOrders = 0>
<CFSET counter_totalOrders = 0>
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
    <CFIF this_daysPastPromise GTE 0><!--- 
        <CFQUERY NAME="u_isLateOrder" DATASOURCE="#application.bhsOrderInfo1#">
            UPDATE tb_sellerCentralOrders
            SET b_isLateOrder = 1
            WHERE ch_AmazonOrderID = '#this_orderID#'
        </CFQUERY> --->
        <CFSET counter_lateOrders = counter_lateOrders + 1>
    </CFIF>                
    <CFSET counter_totalOrders = counter_totalOrders + 1>
</CFLOOP>


<SCRIPT>
    function copyToClipBoard(thisObject){
        thisObject.innerText = thisObject.value;
        thisValue = thisObject.createTextRange();
        thisValue.execCommand("Copy");
        thisObject.style.backgroundColor = 'FFFFCC';
        alert("Text was copied!");
    }
    function selectThis(thisObject){
        thisObject.select();
    }
</SCRIPT>
<BODY STYLE="margin:'10 10 10 10'">
<textarea ID="id_textToCopy" ONCLICK="copyToClipBoard(this)" STYLE="font-size:13px;font-family:verdana;width:250;height:100;border:1px solid green"><CFOUTPUT>#chr(10)##DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmtt")##chr(10)#Late Orders: #counter_lateOrders##chr(10)#Total Unshipped Orders: #q_scUnshippedOrders.Recordcount#</CFOUTPUT>
</textarea>
</BODY>