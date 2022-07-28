<!--- ==========================================================================

  Template:     .cfm 
    Author:     Tony Bilbao (tony@tonybilbao.com) 
   Project:     amz 2.0
      Date:      

Description:    
                
      Notes:    apparently, elvis doesn't work with structs. see
                mws_xmlParse_ListOrders_TEMPQ2.cfm

                    
=========================================================================== --->    
<STYLE>BODY{font-family: verdana;font-size: 13px}B{}
    TABLE{border-collapse: collapse;}
    TD   {padding:2;font-family:tahoma;font-size:11px;border:1px solid gray;white-space: nowrap;}
</STYLE>
<CFSET thePath = "Z:\xmlReceived\">
<CFSET thisXMLFileName = "170105_144618_ListOrders.xml">
<CFSET thisXMLFileFullPath = thePath & thisXMLFileName>

<CFFILE ACTION="READ" FILE="#thisXMLFileFullPath#" VARIABLE="thisXMLfile">

<CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)>
<CFSET thisRoot       = thisXMLfile_parsed.ListOrdersResponse.ListOrdersResult.Orders>
<CFSET thisRootResult = thisXMLfile_parsed.ListOrdersResponse.ListOrdersResult>
<!--- <CFDUMP VAR="#thisXMLfile_parsed#"></CFDUMP><CFEXIT> --->
<CFSET numberOfOrders = ArrayLen(thisRoot.Order)>
<CFOUTPUT>## of orders in #thisXMLFileName#: #numberOfOrders#</CFOUTPUT>
        if each value NOT IN listOfMyValues, then a new value has been added by amazon
        see spreadsheet<HR>

<CFSCRIPT>
    if(StructKeyExists(thisRootResult,"NextToken"          )){NextToken         = thisRootResult.NextToken        ;}else{NextToken         = "noNextToken        ";}
    if(StructKeyExists(thisRootResult,"LastUpdatedBefore"  )){LastUpdatedBefore = thisRootResult.LastUpdatedBefore;}else{LastUpdatedBefore = "noLastUpdatedBefore";}
    if(StructKeyExists(thisRootResult,"CreatedBefore"      )){CreatedBefore     = thisRootResult.CreatedBefore    ;}else{CreatedBefore     = "noCreatedBefore    ";}
</CFSCRIPT>
<CFOUTPUT>
   NextToken:::#NextToken#        <BR>
   LastUpdatedBefore:::#LastUpdatedBefore#<BR>
   CreatedBefore:::#CreatedBefore#    <BR>
</CFOUTPUT>

    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR>
            <TD>AmazonOrderId</TD>
            <TD>BuyerName</TD>
            <TD>BuyerEmail</TD>
            <TD>PurchaseDate</TD>
            <TD>EarliestShipDate</TD>
            <TD>EarliestDeliveryDate</TD>
            <TD>LatestShipDate</TD>
            <TD>LatestDeliveryDate</TD>
            <TD>LastUpdateDate</TD>
            <TD>OrderStatus</TD>
            <TD>NumberOfItemsShipped</TD>
            <TD>NumberOfItemsUnshipped</TD>
            <TD>FulfillmentChannel</TD>
            <TD>MarketplaceId</TD>
            <TD>OrderChannel</TD>
            <TD>PurchaseOrderNumber</TD>
            <TD>SalesChannel</TD>
            <TD>SellerOrderId</TD>
            <TD>ShipmentServiceLevelCategory</TD>
            <TD>ShipServiceLevel</TD>
            <TD>IsBusinessOrder</TD>
            <TD>IsPremiumOrder</TD>
            <TD>IsPrime</TD><!--- 
            <TD>b_isFulfilled</TD> --->
            <TD>Amount</TD>
            <TD>CurrencyCode</TD>
            <TD>Name</TD>
            <TD>AddressLine1</TD>
            <TD>AddressLine2</TD>
            <TD>AddressLine3</TD>
            <TD>City</TD>
            <TD>County</TD>
            <TD>District</TD>
            <TD>StateOrRegion</TD>
            <TD>PostalCode</TD>
            <TD>CountryCode</TD>
            <TD>Phone</TD>
        </TR>
<CFLOOP FROM="1" TO="#numberOfOrders#" INDEX="i">
    <CFSCRIPT>
        if(StructKeyExists(thisRoot.Order[i],"AmazonOrderId"               )){thisAmazonOrderId                = thisRoot.Order[i].AmazonOrderId.xmlText               ;}else{thisAmazonOrderId               = "";}                                          
        if(StructKeyExists(thisRoot.Order[i],"BuyerName"                   )){thisBuyerName                    = thisRoot.Order[i].BuyerName.xmlText                   ;}else{thisBuyerName                   = "";}                              
        if(StructKeyExists(thisRoot.Order[i],"BuyerEmail"                  )){thisBuyerEmail                   = thisRoot.Order[i].BuyerEmail.xmlText                  ;}else{thisBuyerEmail                  = "";}                                  
        if(StructKeyExists(thisRoot.Order[i],"PurchaseDate"                )){thisPurchaseDate                 = thisRoot.Order[i].PurchaseDate.xmlText                ;}else{thisPurchaseDate                = "";}                                          
        if(StructKeyExists(thisRoot.Order[i],"EarliestShipDate"            )){thisEarliestShipDate             = thisRoot.Order[i].EarliestShipDate.xmlText            ;}else{thisEarliestShipDate            = "";}                                                      
        if(StructKeyExists(thisRoot.Order[i],"EarliestDeliveryDate"        )){thisEarliestDeliveryDate         = thisRoot.Order[i].EarliestDeliveryDate.xmlText        ;}else{thisEarliestDeliveryDate        = "";}                                                                  
        if(StructKeyExists(thisRoot.Order[i],"LatestShipDate"              )){thisLatestShipDate               = thisRoot.Order[i].LatestShipDate.xmlText              ;}else{thisLatestShipDate              = "";}                                              
        if(StructKeyExists(thisRoot.Order[i],"LatestDeliveryDate"          )){thisLatestDeliveryDate           = thisRoot.Order[i].LatestDeliveryDate.xmlText          ;}else{thisLatestDeliveryDate          = "";}                                                          
        if(StructKeyExists(thisRoot.Order[i],"LastUpdateDate"              )){thisLastUpdateDate               = thisRoot.Order[i].LastUpdateDate.xmlText              ;}else{thisLastUpdateDate              = "";}                                              
        if(StructKeyExists(thisRoot.Order[i],"OrderStatus"                 )){thisOrderStatus                  = thisRoot.Order[i].OrderStatus.xmlText                 ;}else{thisOrderStatus                 = "";}                                      
        if(StructKeyExists(thisRoot.Order[i],"NumberOfItemsShipped"        )){thisNumberOfItemsShipped         = thisRoot.Order[i].NumberOfItemsShipped.xmlText        ;}else{thisNumberOfItemsShipped        = "";}                                                                  
        if(StructKeyExists(thisRoot.Order[i],"NumberOfItemsUnshipped"      )){thisNumberOfItemsUnshipped       = thisRoot.Order[i].NumberOfItemsUnshipped.xmlText      ;}else{thisNumberOfItemsUnshipped      = "";}                                                                      
        if(StructKeyExists(thisRoot.Order[i],"FulfillmentChannel"          )){thisFulfillmentChannel           = thisRoot.Order[i].FulfillmentChannel.xmlText          ;}else{thisFulfillmentChannel          = "";}                                                          
        if(StructKeyExists(thisRoot.Order[i],"MarketplaceId"               )){thisMarketplaceId                = thisRoot.Order[i].MarketplaceId.xmlText               ;}else{thisMarketplaceId               = "";}                                          
        if(StructKeyExists(thisRoot.Order[i],"OrderChannel"                )){thisOrderChannel                 = thisRoot.Order[i].OrderChannel.xmlText                ;}else{thisOrderChannel                = "";}                                          
        if(StructKeyExists(thisRoot.Order[i],"PurchaseOrderNumber"         )){thisPurchaseOrderNumber          = thisRoot.Order[i].PurchaseOrderNumber.xmlText         ;}else{thisPurchaseOrderNumber         = "";}                                                              
        if(StructKeyExists(thisRoot.Order[i],"SalesChannel"                )){thisSalesChannel                 = thisRoot.Order[i].SalesChannel.xmlText                ;}else{thisSalesChannel                = "";}                                          
        if(StructKeyExists(thisRoot.Order[i],"SellerOrderId"               )){thisSellerOrderId                = thisRoot.Order[i].SellerOrderId.xmlText               ;}else{thisSellerOrderId               = "";}                                          
        if(StructKeyExists(thisRoot.Order[i],"ShipmentServiceLevelCategory")){thisShipmentServiceLevelCategory = thisRoot.Order[i].ShipmentServiceLevelCategory.xmlText;}else{thisShipmentServiceLevelCategory= "";}                                                                                          
        if(StructKeyExists(thisRoot.Order[i],"ShipServiceLevel"            )){thisShipServiceLevel             = thisRoot.Order[i].ShipServiceLevel.xmlText            ;}else{thisShipServiceLevel            = "";}                                                      
        if(StructKeyExists(thisRoot.Order[i],"IsBusinessOrder"             )){thisIsBusinessOrder              = thisRoot.Order[i].IsBusinessOrder.xmlText             ;}else{thisIsBusinessOrder             = "";}                                                  
        if(StructKeyExists(thisRoot.Order[i],"IsPremiumOrder"              )){thisIsPremiumOrder               = thisRoot.Order[i].IsPremiumOrder.xmlText              ;}else{thisIsPremiumOrder              = "";}                                              
        if(StructKeyExists(thisRoot.Order[i],"IsPrime"                     )){thisIsPrime                      = thisRoot.Order[i].IsPrime.xmlText                     ;}else{thisIsPrime                     = "";}                          
      //if(StructKeyExists(thisRoot.Order[i],"b_isFulfilled"               )){thisb_isFulfilled                = thisRoot.Order[i].b_isFulfilled               ;}else{thisb_isFulfilled               = "";}                                          

        if(StructKeyExists(thisRoot.Order[i],"OrderTotal")){
            if(StructKeyExists(thisRoot.Order[i].OrderTotal, "Amount"      )){thisAmount       = thisRoot.Order[i].OrderTotal.Amount.xmlText      ;}else{thisAmount       = 0 ;} 
            if(StructKeyExists(thisRoot.Order[i].OrderTotal, "CurrencyCode")){thisCurrencyCode = thisRoot.Order[i].OrderTotal.CurrencyCode.xmlText;}else{thisCurrencyCode = "";} 
        }else{
            thisAmount       = 0;
            thisCurrencyCode = "";
        }

        if(StructKeyExists(thisRoot.Order[i],"ShippingAddress")){
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"Name"         )){thisName          = thisRoot.Order[i].ShippingAddress.Name.xmlText                      ;}else{thisName                        = "";}                  
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"AddressLine1" )){thisAddressLine1  = thisRoot.Order[i].ShippingAddress.AddressLine1.xmlText              ;}else{thisAddressLine1                = "";}                                          
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"AddressLine2" )){thisAddressLine2  = thisRoot.Order[i].ShippingAddress.AddressLine2.xmlText              ;}else{thisAddressLine2                = "";}                                          
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"AddressLine3" )){thisAddressLine3  = thisRoot.Order[i].ShippingAddress.AddressLine3.xmlText              ;}else{thisAddressLine3                = "";}                                          
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"City"         )){thisCity          = thisRoot.Order[i].ShippingAddress.City.xmlText                      ;}else{thisCity                        = "";}                  
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"County"       )){thisCounty        = thisRoot.Order[i].ShippingAddress.County.xmlText                    ;}else{thisCounty                      = "";}                      
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"District"     )){thisDistrict      = thisRoot.Order[i].ShippingAddress.District.xmlText                  ;}else{thisDistrict                    = "";}                              
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"StateOrRegion")){thisStateOrRegion = thisRoot.Order[i].ShippingAddress.StateOrRegion.xmlText             ;}else{thisStateOrRegion               = "";}                                          
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"PostalCode"   )){thisPostalCode    = thisRoot.Order[i].ShippingAddress.PostalCode.xmlText                ;}else{thisPostalCode                  = "";}                                  
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"CountryCode"  )){thisCountryCode   = thisRoot.Order[i].ShippingAddress.CountryCode.xmlText               ;}else{thisCountryCode                 = "";}                                      
            if(StructKeyExists(thisRoot.Order[i].ShippingAddress,"Phone"        )){thisPhone         = thisRoot.Order[i].ShippingAddress.Phone.xmlText                     ;}else{thisPhone                       = "";}   
        }else{
            thisName                        = "";
            thisAddressLine1                = "";
            thisAddressLine2                = "";
            thisAddressLine3                = "";
            thisCity                        = "";
            thisCounty                      = "";
            thisDistrict                    = "";
            thisStateOrRegion               = "";
            thisPostalCode                  = "";
            thisCountryCode                 = "";
            thisPhone                       = "";
        }
    </CFSCRIPT>    
       <CFQUERY NAME="q_checkIfORDERExists" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT pk_order
            FROM tb_mwsOrders
            WHERE ch_AmazonOrderID = '#thisAmazonOrderId#'
        </CFQUERY>
        <CFIF q_checkIfORDERExists.RecordCount EQ 0>
            <CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
                INSERT INTO tb_mwsOrders(
                    ch_AmazonOrderId,
                    vc_BuyerName,
                    vc_BuyerEmail,
                    dt_PurchaseDate,
                    dt_EarliestShipDate,
                    dt_EarliestDeliveryDate,
                    dt_LatestShipDate,
                    dt_LatestDeliveryDate,
                    dt_LastUpdateDate,
                    vc_OrderStatus,
                    in_NumberOfItemsShipped,
                    in_NumberOfItemsUnshipped,
                    ch_FulfillmentChannel,
                    vc_MarketplaceId,
                    vc_OrderChannel,
                    vc_PurchaseOrderNumber,
                    vc_SalesChannel,
                    vc_SellerOrderId,
                    vc_ShipmentServiceLevelCategory,
                    vc_ShipServiceLevel,
                    b_IsBusinessOrder,
                    b_IsPremiumOrder,
                    b_IsPrime,<!--- 
                    b_isFulfilled, --->
                    sm_Amount,
                    ch_CurrencyCode,
                    vc_Name,
                    vc_AddressLine1,
                    vc_AddressLine2,
                    vc_AddressLine3,
                    vc_City,
                    vc_County,
                    vc_District,
                    vc_StateOrRegion,
                    vc_PostalCode,
                    ch_CountryCode,
                    vc_Phone
                    )
                VALUES (
                    '#thisAmazonOrderId#',
                    '#thisBuyerName#',
                    '#thisBuyerEmail#',
                    '#thisPurchaseDate#',
                    '#thisEarliestShipDate#',
                    '#thisEarliestDeliveryDate#',
                    '#thisLatestShipDate#',
                    '#thisLatestDeliveryDate#',
                    '#thisLastUpdateDate#',
                    '#thisOrderStatus#',
                     #thisNumberOfItemsShipped#,
                     #thisNumberOfItemsUnshipped#,
                    '#thisFulfillmentChannel#',
                    '#thisMarketplaceId#',
                    '#thisOrderChannel#',
                    '#thisPurchaseOrderNumber#',
                    '#thisSalesChannel#',
                    '#thisSellerOrderId#',
                    '#thisShipmentServiceLevelCategory#',
                    '#thisShipServiceLevel#',
                    '#thisIsBusinessOrder#',
                    '#thisIsPremiumOrder#',
                    '#thisIsPrime#',<!--- 
                     #thisb_isFulfilled#, --->
                     #thisAmount#,
                    '#thisCurrencyCode#',
                    '#thisName#',
                    '#thisAddressLine1#',
                    '#thisAddressLine2#',
                    '#thisAddressLine3#',
                    '#thisCity#',
                    '#thisCounty#',
                    '#thisDistrict#',
                    '#thisStateOrRegion#',
                    '#thisPostalCode#',
                    '#thisCountryCode#',
                    '#thisPhone#'
                    )
            </CFQUERY>
            <TR>
                <TD COLSPAN="17">inserted into tb_sellerCentralOrders</TD>
            </TR>
        <CFELSE>
            <CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
                UPDATE tb_mwsOrders
                SET                                       
                    ch_AmazonOrderId                = '#thisAmazonOrderId#',                     
                    vc_BuyerName                    = '#thisBuyerName#',                 
                    vc_BuyerEmail                   = '#thisBuyerEmail#',                 
                    dt_PurchaseDate                 = '#thisPurchaseDate#',                     
                    dt_EarliestShipDate             = '#thisEarliestShipDate#',                         
                    dt_EarliestDeliveryDate         = '#thisEarliestDeliveryDate#',                             
                    dt_LatestShipDate               = '#thisLatestShipDate#',                     
                    dt_LatestDeliveryDate           = '#thisLatestDeliveryDate#',                         
                    dt_LastUpdateDate               = '#thisLastUpdateDate#',                     
                    vc_OrderStatus                  = '#thisOrderStatus#',                 
                    in_NumberOfItemsShipped         =  #thisNumberOfItemsShipped#,                             
                    in_NumberOfItemsUnshipped       =  #thisNumberOfItemsUnshipped#,                             
                    ch_FulfillmentChannel           = '#thisFulfillmentChannel#',                         
                    vc_MarketplaceId                = '#thisMarketplaceId#',                     
                    vc_OrderChannel                 = '#thisOrderChannel#',                     
                    vc_PurchaseOrderNumber          = '#thisPurchaseOrderNumber#',                         
                    vc_SalesChannel                 = '#thisSalesChannel#',                     
                    vc_SellerOrderId                = '#thisSellerOrderId#',                     
                    vc_ShipmentServiceLevelCategory = '#thisShipmentServiceLevelCategory#',                                     
                    vc_ShipServiceLevel             = '#thisShipServiceLevel#',                         
                    b_IsBusinessOrder               = '#thisIsBusinessOrder#',                     
                    b_IsPremiumOrder                = '#thisIsPremiumOrder#',                     
                    b_IsPrime                       = '#thisIsPrime#',<!---                      
                    b_isFulfilled                   =  #thisb_isFulfilled#, --->                     
                    sm_Amount                       =  #thisAmount#,             
                    ch_CurrencyCode                 = '#thisCurrencyCode#',                     
                    vc_Name                         = '#thisName#',             
                    vc_AddressLine1                 = '#thisAddressLine1#',                     
                    vc_AddressLine2                 = '#thisAddressLine2#',                     
                    vc_AddressLine3                 = '#thisAddressLine3#',                     
                    vc_City                         = '#thisCity#',             
                    vc_County                       = '#thisCounty#',             
                    vc_District                     = '#thisDistrict#',                 
                    vc_StateOrRegion                = '#thisStateOrRegion#',                     
                    vc_PostalCode                   = '#thisPostalCode#',                 
                    ch_CountryCode                  = '#thisCountryCode#',                 
                    vc_Phone                        = '#thisPhone#'
                WHERE pk_order = #q_checkIfORDERExists.pk_order#
            </CFQUERY><!--- 
            <TR STYLE="color:red">
                <TD COLSPAN="17">did NOT insert into tb_sellerCentralOrders (AmazonOrderID already existed in tb_sellerCentralOrders)</TD>
            </TR> --->
            <TR STYLE="color:red">
        </CFIF>            
            <CFOUTPUT>
                <TD>#thisAmazonOrderId#</TD>
                <TD>#thisBuyerName#</TD>
                <TD>#thisBuyerEmail#</TD>
                <TD>#thisPurchaseDate#</TD>
                <TD>#thisEarliestShipDate#</TD>
                <TD>#thisEarliestDeliveryDate#</TD>
                <TD>#thisLatestShipDate#</TD>
                <TD>#thisLatestDeliveryDate#</TD>
                <TD>#thisLastUpdateDate#</TD>
                <TD>#thisOrderStatus#</TD>
                <TD>#thisNumberOfItemsShipped#</TD>
                <TD>#thisNumberOfItemsUnshipped#</TD>
                <TD>#thisFulfillmentChannel#</TD>
                <TD>#thisMarketplaceId#</TD>
                <TD>#thisOrderChannel#</TD>
                <TD>#thisPurchaseOrderNumber#</TD>
                <TD>#thisSalesChannel#</TD>
                <TD>#thisSellerOrderId#</TD>
                <TD>#thisShipmentServiceLevelCategory#</TD>
                <TD>#thisShipServiceLevel#</TD>
                <TD>#thisIsBusinessOrder#</TD>
                <TD>#thisIsPremiumOrder#</TD>
                <TD>#thisIsPrime#</TD><!--- 
                <TD>#thisb_isFulfilled#</TD> --->
                <TD>#thisAmount#</TD>
                <TD>#thisCurrencyCode#</TD>
                <TD>#thisName#</TD>
                <TD>#thisAddressLine1#</TD>
                <TD>#thisAddressLine2#</TD>
                <TD>#thisAddressLine3#</TD>
                <TD>#thisCity#</TD>
                <TD>#thisCounty#</TD>
                <TD>#thisDistrict#</TD>
                <TD>#thisStateOrRegion#</TD>
                <TD>#thisPostalCode#</TD>
                <TD>#thisCountryCode#</TD>
                <TD>#thisPhone#</TD>
            </CFOUTPUT></TR>
</CFLOOP>  
    </TABLE>