<!--- ==========================================================================

   Template:    fulfillment.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    1/24/17 2:05P Tuesday 

Description:    the xml generated for _POST_ORDER_FULFILLMENT_DATA_ included in
                mws_xmlFeed_SubmitFeed_TEMPLATE.cfm (formmerly
                mws_xmlFeed_SubmitFeed_POST_ORDER_FULFILLMENT_DATA_.cfm)
                
      Notes:    born in fulfillment.sql
                    
=========================================================================== --->
<CFQUERY NAME="q_3fulfillmentTables" DATASOURCE="#application.bhsOrderInfo1#">
-- see C:\_\currentProjects2015\aws\SQLcode\amz2.0\orders_unshipped.sql
----------------------------------------------------------------------------------------------------------live
--***** FIRST DOING ONES WITH 1Z
--***** (DOING WITHOUT 1Z BUT EXIST IN SOL TAKE A COULPLE LINES MORE CODE
--*****
--**********************************************************************************************************
SELECT --TOP 5 
    tb_mwsOrders.ch_AmazonOrderId                   AS AmazonOrderID,
    tb_mwsOrders.vc_ShipServiceLevel                AS ShippingMethodL,
    tb_mwsOrders.vc_ShipmentServiceLevelCategory    AS ShippingMethodLC,
    tb_mwsOrderItems.ch_OrderItemId                 AS AmazonOrderItemCode,
    tb_mwsOrderItems.in_QuantityOrdered             AS Quantity,
  --tb_specialOrderListings.dt_extractDate          AS FulfillmentDate,
    tb_mwsOrders.dt_PurchaseDate                    AS purchaseDate, 
    tb_mwsOrders.dt_EarliestShipDate                AS EarliestShip, 
    tb_specialOrderListings.dt_createDate           AS createDate,
    
    --when placed sat/sun, say it's shipping mon
    
    CASE 
         --if earliestShipDate is in the future, say you shipped now
         WHEN tb_mwsOrders.dt_EarliestShipDate > GETUTCDATE()
            THEN GETUTCDATE() --'12/7/17' 
         --WHEN tb_specialOrderListings.dt_createDate < tb_mwsOrders.dt_EarliestShipDate
         --   THEN tb_specialOrderListings.dt_createDate
    ELSE
        --if earliestShipDate passed, say you shipped on earliestShipDate
        tb_mwsOrders.dt_EarliestShipDate
    END AS FulfillmentDate,
      
    GETUTCDATE() AS this_now, 
    
    CASE 
         WHEN tb_mwsOrders.dt_EarliestShipDate > GETUTCDATE()
            THEN 'earliestShip still in future'
    ELSE
        'earliestShip passed'
    END AS [check conditional],
    
    Left(LTrim(tb_specialOrderListings.ch_upsTrackingN),18) AS ShipperTrackingNumber
    
FROM tb_mwsOrders, tb_mwsOrderItems, tb_specialOrderListings
WHERE tb_mwsOrders.ch_AmazonOrderId = tb_mwsOrderItems.ch_AmazonOrderId
    
--this was killing it
--AND  bhs_inventory1.dbo.decryptSKU(tb_mwsOrderItems.vc_SellerSKU)      = tb_specialOrderListings.vc_stockNumber
AND (
        Left(tb_mwsOrderItems.ch_AmazonOrderID,10) = Left(tb_specialOrderListings.vc_customerPON,10) 
         OR  tb_mwsOrderItems.ch_AmazonOrderID     =      tb_specialOrderListings.vc_commentsStorePON
     )
--is not canceled   
AND tb_mwsOrderItems.in_QuantityOrdered > 0 --if qty ordered is 0, then there's not gonna be a tN, yeah but gotta stay because of 114-0792206-7497853   2017-03-31 
--we don't need to go any farther back for now?
AND tb_specialOrderListings.dt_createDate > '11/22/17'
--************BELOW IS FOR    YtN only ****************************************************
--/*
--and still hasn't been updated as shipped-conf.-with-a-tN
AND tb_mwsOrderItems.b_xml_YtN = 0
--has tracking number available and is UPS
AND Left(tb_specialOrderListings.ch_upsTrackingN,2) = '1Z'
--*/
--************BELOW IS FOR    NtN only ****************************************************
/*
--and still hasn't been updated as shipped-conf.-with OR WITHOUT tN
AND tb_mwsOrderItems.b_xml_NtN = 0
AND tb_mwsOrderItems.b_xml_YtN = 0
--if 0, then ship-confirm was done on the site while placing the order there
--it's the same as having b_isFulfilledNtN = 1, whether it's on or notx
AND in_NumberOfItemsUnshipped > 0 
AND vc_OrderStatus = 'Unshipped' --same shit, and excluded Pending and Canceled
*/
ORDER BY createDate DESC

--!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
--  now go update b_xml_YtN, b_xml_NtN, respectively with xml file
--!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

--change this shit so that if NtN, it's today's date , otherwise, don't even update the date
</CFQUERY>
<!--- the "<?xml version="1.0" encoding="UTF-8"?>" is outside of this include, right after CFSAVECONTENT tag ---><AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
    <Header>     
        <DocumentVersion>1.01</DocumentVersion>      
        <MerchantIdentifier>A25J4B89MDHH0E</MerchantIdentifier>
    </Header>  
    <!--- feed type here ````````````````````````````````````````````````````````````` --->
    <MessageType>OrderFulfillment</MessageType>
<CFLOOP QUERY="q_3fulfillmentTables">
    <CFSCRIPT>
        thisAmazonOrderID         = AmazonOrderID; 
        thisShippingMethodL       = ShippingMethodL;                              
        thisShippingMethodLC      = ShippingMethodLC;                               
        thisAmazonOrderItemCode   = AmazonOrderItemCode;                                  
        thisQuantity              = Quantity;                             
        thisFulfillmentDate       = FulfillmentDate;                              
        thisShipperTrackingNumber = Left(ShipperTrackingNumber,18);//in case there's notes appended

        /////////this is now done in the query
        // what about 2nd day air
        //         //adjustments:   
        //         if(Left(thisShippingMethodL, 3) IS "Exp"  OR  Left(thisShippingMethodLC, 3) IS "Exp"){
        //             thisShippingMethod = "Expedited";
        //         }else{
        //             thisShippingMethod = "Standard";
        //         }
        
        thisFulfillmentDateFormatted = dateFormat(thisFulfillmentDate, 'yyyy-mm-dd') & "T" & timeFormat(thisFulfillmentDate, 'HH:mm:ss') & "Z";

        thisCurrentRow = CurrentRow;
    </CFSCRIPT>
    <CFOUTPUT>
        <Message>     
            <MessageID>#thisCurrentRow#</MessageID>     
            <OrderFulfillment>         
                <AmazonOrderID>#thisAmazonOrderID#</AmazonOrderID>        <!---     
                <MerchantFulfillmentID>1234567</MerchantFulfillmentID>       --->   
                <FulfillmentDate>#thisFulfillmentDateFormatted#</FulfillmentDate>         
                <FulfillmentData>            
                    <CarrierCode>UPS</CarrierCode>            
                    <ShippingMethod>#thisShippingMethodLC#</ShippingMethod>
                    <ShipperTrackingNumber>#thisShipperTrackingNumber#</ShipperTrackingNumber>
                </FulfillmentData>          
                <Item>            
                    <AmazonOrderItemCode>#thisAmazonOrderItemCode#</AmazonOrderItemCode>              <!--- 
                    <MerchantFulfillmentItemID>1234567</MerchantFulfillmentItemID>        --->     
                    <Quantity>#thisQuantity#</Quantity><!--- 
                    <earliestShit>#EarliestShip#</earliestShit>
                    <thisNow>#this_now#</thisNow>
 --->
                </Item>
            </OrderFulfillment>
        </Message></CFOUTPUT><!--- 
        
                <CFQUERY NAME="u_tNY" DATASOURCE="#application.bhsOrderInfo1#">
                    UPDATE tb_mwsOrderItems
                    SET b_isFulfilledYtN = 1
                    WHERE ch_AmazonOrderId = '#thisAmazonOrderID#'
                </CFQUERY> --->
</CFLOOP>
</AmazonEnvelope>
