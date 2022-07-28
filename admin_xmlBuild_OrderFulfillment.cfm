<!--- ==========================================================================

Template:           admin_xmlBuild_OrderFulfillment.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/31/2006 

Description:        send tracking info, ship date to amz

Notes:              ch_OrderDate always equals ch_OrderPostedDate, so WTF 

                    Starting in 2007, daylight time begins in the United States 
                    on the second Sunday in March and ends on the first Sunday 
                    in November. On the second Sunday in March, clocks are set 
                    ahead one hour at 2:00 a.m. local standard time, which 
                    becomes 3:00 a.m. local daylight time. On the first Sunday 
                    in November, clocks are set back one hour at 2:00 a.m. local 
                    daylight time, which becomes 1:00 a.m. local standard time. 
                    from http://aa.usno.navy.mil/faq/docs/daylight_time.php
                    
                    https://sellercentral.amazon.com/gp/help/help-page.html?ie=UTF8&itemID=31991

                    https://www.timeanddate.com/time/map/
                        
=========================================================================== ---><!--- 
<CFABORT SHOWERROR="do not do xml today"> --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="writeFile" DEFAULT="false">
<CFXML VARIABLE="xml_orderFulfillment">
    <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
        <Header>
            <DocumentVersion>1.01</DocumentVersion>
            <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
        </Header>
        <MessageType>OrderFulfillment</MessageType>
        <CFQUERY NAME="q_SOAs" DATASOURCE="#application.bhsOrderInfo1#" CACHEDWITHIN="#CreateTimeSpan(0, 1, 0, 0)#">
            SELECT  tb_sellerCentralOrders.pk_sellerCentralOrderID, 
                    tb_sellerCentralOrders.ch_AmazonOrderID, 
                    tb_sellerCentralOrders.ch_OrderPostedDate, 
                    tb_sellerCentralOrders.b_isLateOrder,
                    tb_sellerCentralOrders.b_isFulfilled1_justShipConfirmed,
                    tb_sellerCentralOrders.b_isFulfilled2_mitTrackingNumberAsWell,
                    
                    tb_sellerCentralOrderLines.ch_AmazonOrderItemCode, 
                    tb_sellerCentralOrderLines.vc_SKU,   
                    tb_sellerCentralOrderLines.in_Quantity,
                    
                    tb_specialOrderListings.dt_extractDate, 
                    tb_specialOrderListings.ch_upsTrackingN<!--- ,
                    
                    tb_scLateOrders.ch_PromiseDate --->
                    
            FROM tb_sellerCentralOrders, tb_sellerCentralOrderLines, tb_specialOrderListings<!--- , tb_scLateOrders --->
            
            <!--- link orders to orderLines --->
            WHERE tb_sellerCentralOrders.pk_sellerCentralOrderID = tb_sellerCentralOrderLines.fk_orderID            
            <!--- link orders to SOAs --->
            AND   tb_sellerCentralOrders.ch_AmazonOrderID        = tb_specialOrderListings.vc_commentsStorePON
            <!--- link SOAs to orderLines --->
            AND tb_specialOrderListings.vc_stockNumber           = tb_sellerCentralOrderLines.vc_SKU
            <!--- link orders to LOs ---><!--- no, because it will only get LOs and we won't be able to update the ones only waiting on t#s
            AND tb_sellerCentralOrders.ch_AmazonOrderID          = tb_scLateOrders.ch_orderID --->
            <!--- get only if t# is available and hasn't been XML-ized ---> <!--- 
            AND tb_specialOrderListings.ch_upsTrackingN NOT LIKE '1Z%' ---><!--- 
            AND tb_sellerCentralOrderLines.b_isFulfilled = 0 --->
            AND tb_sellerCentralOrderLines.b_isCanceled  = 0
            AND tb_sellerCentralOrders.ch_AmazonOrderID NOT IN (
                                                                    SELECT vc_orderNumber
                                                                    FROM tb_orderDetails
                                                                    WHERE vc_notes LIKE '%cancel%'
                                                                )
            <!--- if tracking number is missing (not shipconfirmed) or still missing, it covers orders not confirmed at all and orders still needing t#s  --->
            AND tb_sellerCentralOrders.b_isFulfilled2_mitTrackingNumberAsWell  = 0
            
            <!--- don't get ones that are all set ---><!--- 
            AND NOT (tb_sellerCentralOrderLines.b_isFulfilled = 1 AND tb_sellerCentralOrders.b_isLateOrder = 0) --->
         
         
            AND ch_OrderPostedDate >= '2008-12-17'
            
            <!--- so as to not get canceled ? no because want to update t#--->
            <!--- AND orderNumber in lateORders --->
         <!--- 
            AND dt_extractDate > '2006-09-07 00:00:00.000'
            AND ch_OrderPostedDate <= '20089-12-15T00:00:00-07:00' ---> 
            ORDER BY ch_OrderPostedDate
        </CFQUERY>
        <CFIF q_SOAs.RecordCount EQ 0>
            <CFSET writeFile = false>
        <CFELSE>
            <CFLOOP QUERY="q_SOAs">        
                <!--- if tracking # is now available and wasn't before OR if first time being ship confirmed --->
                <CFIF (Left(ch_upsTrackingN,2) IS "1Z" AND b_isfulfilled2_mitTrackingNumberAsWell IS 0) OR b_isFulfilled1_justShipConfirmed IS 0>
                    <CFSET writeFile = true>
                    <CFOUTPUT>
                        <Message>
                            <MessageID>
                                #CurrentRow#
                            </MessageID>
                             <OrderFulfillment>
                                <!--- choice: AmazonOrderID or MerchantOrderID --->
                                <AmazonOrderID>#ch_AmazonOrderID#</AmazonOrderID>
                                
                                <!--- build date: date + 6pm if shipped yesterday or before
                                if today, then say it shipped now
                                if extract date is 1900, set as now
                                if extract date is after promise date, set as promise date --->
                                
                                <!--- date from SOL --->
                                <CFSET extractDate_raw          = "#dt_extractDate#">
                                <!--- date from SOL formatted --->
                                <CFSET extractDate_formatted    = DateFormat(extractDate_raw,  "yyyy-mm-dd")>
                                <!--- if SOL date after promise date, use promise date --->
                                <CFQUERY NAME="q_promiseDate"  DATASOURCE="#application.bhsOrderInfo1#">
                                    SELECT ch_PromiseDate
                                    FROM tb_scLateORders
                                    WHERE ch_OrderID = '#ch_AmazonOrderID#'
                                </CFQUERY>
                                <CFIF q_promiseDate.RecordCount EQ 0>
                                    <CFSET this_ch_PromiseDate = "#DateFormat(DateAdd("D",2,Left(ch_OrderPostedDate,10)),'yyyy-mm-dd')#" & "T20:00:00-05:00">
                                <CFELSE>
                                    <CFSET this_ch_PromiseDate = q_promiseDate.ch_PromiseDate>
                                </CFIF><!--- 
                                <CFABORT SHOWERROR="0[#ch_AmazonOrderID#](#extractDate_formatted#) #this_ch_PromiseDate#,~">   --->
                                <CFIF extractDate_formatted GT this_ch_PromiseDate>               
                                    <CFSET date_forSC = this_ch_PromiseDate>                         <!--- 
                                    <CFABORT SHOWERROR="1[#ch_AmazonOrderID#](#extractDate_formatted#) #this_ch_PromiseDate#, #date_forSC#">   --->
                                <!--- if SOL extract date from today, or it's fucked because it's not extracted yet, use now() --->
                                <CFELSEIF extractDate_formatted IS DateFormat(Now(), "yyyy-mm-dd") OR extractDate_formatted IS "1900-01-01">   
                                    <CFSET date_forSC = DateFormat(Now(), "yyyy-mm-dd") & "T" & TimeFormat(Now(),"HH:mm:ss") & "-05:00">        <!---                        
                                    <CFABORT SHOWERROR="2[#ch_AmazonOrderID#](#extractDate_formatted#) #this_ch_PromiseDate#, #date_forSC#">     --->  
                                <!--- otherwise use yesterday or before, saying it shipped at 8p, non daylight savings time --->
                                <CFELSE>                                     
                                    <CFSET date_forSC = extractDate_formatted & "T20:00:00-05:00"><!--- 
                                    <CFABORT SHOWERROR="3[#ch_AmazonOrderID#](#extractDate_formatted#) #this_ch_PromiseDate#, #date_forSC#">   --->
                                </CFIF>                
                                <FulfillmentDate>#date_forSC#</FulfillmentDate>
                                
                                <FulfillmentData>
                                    <CarrierCode>UPS</CarrierCode>
                                    <!--- xml accepts blank t#--->
                                    <ShipperTrackingNumber><CFIF Left(ch_upsTrackingN,2) IS "1Z">#ch_upsTrackingN#</CFIF></ShipperTrackingNumber>
                                </FulfillmentData>
                                
                                <Item>
                                    <!--- choice: AmazonOrderItemCode (from orderLines table) or MerchantOrderItemCode --->
                                    <AmazonOrderItemCode>#ch_AmazonOrderItemCode#</AmazonOrderItemCode>
                                    <Quantity>#in_Quantity#</Quantity>
                                </Item>
                            </OrderFulfillment>    
                        </Message>
                    </CFOUTPUT>
                    <CFQUERY NAME="u_isFulfilled" DATASOURCE="#application.bhsOrderInfo1#">
                        UPDATE tb_sellerCentralOrderLines
                        SET b_isFulfilled = 1
                        WHERE fk_orderID = #q_SOAs.pk_sellerCentralOrderID#
                        AND vc_SKU = '#vc_SKU#'
                    </CFQUERY>
                    <CFQUERY NAME="u_isLateOrder" DATASOURCE="#application.bhsOrderInfo1#">
                        UPDATE tb_sellerCentralOrders
                        SET 
                        <!--- deprecated --->
                        b_isLateOrder = 0,
                        
                        b_isFulfilled1_justShipConfirmed = 1
                        <CFIF Left(ch_upsTrackingN,2) IS "1Z">
                            ,
                            b_isFulfilled2_mitTrackingNumberAsWell = 1
                        </CFIF>
                        WHERE ch_AmazonOrderID = '#ch_AmazonOrderID#'
                    </CFQUERY>
                </CFIF>
            </CFLOOP>
        </CFIF>
    </AmazonEnvelope>
</CFXML>

<CFSET jobName = "">
<CFSET records = "#q_SOAs.RecordCount#">
<CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & records>
<CFSET fileName = "OrderFulfillment_" & fileNameSuffix & ".xml">
<CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\">
<CFSET fullPath = path & fileName>
<CFSET string_orderFulfillment = ToString(xml_orderFulfillment)>
<CFIF writeFile IS true>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_orderFulfillment#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing. <!--- 
    <CFDUMP VAR="#xml_orderFulfillment#"> --->
<CFELSE>
    <BR><B STYLE="color:red"><CFOUTPUT>#fileName#</CFOUTPUT></B> was NOT written.
</CFIF>