<!--- ==========================================================================

  Template:     mws_xmlGetParse_ListOrders_ListOrderItems.cfm
    Author:     Tony Bilbao (tony@tonybilbao.com) 
   Project:     amz 2.0
      Date:     1/19/17 4:55P Thursday

Description:    get AND parse, ListOrders AND ListOrderItems (AND 
                ListOrdersByNextToken)
                
      Notes:    for qs09, use CreatedAfter or LastUpdatedAfter. the latter
                is to get address of order that had been pending

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSETTING requestTimeOut = "5400"><!--- 3h --->
<STYLE>
    BODY{font-family: verdana;font-size: 11px}
    B{}
    TABLE{border-collapse: collapse;}
    TD   {padding:2;font-family:tahoma;font-size:11px;border:1px solid gray;white-space: nowrap;}
</STYLE>
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="SESSION.sessionNextToken"            TYPE="string" DEFAULT="noNextToken">
<CFPARAM NAME="SESSION.quota_counterListOrders"     TYPE="string" DEFAULT=0>
<CFPARAM NAME="SESSION.quota_counterListOrderItems" TYPE="string" DEFAULT=0>
<CFPARAM NAME="SESSION.quota_lastTimeUsed"          TYPE="string" DEFAULT="#DateAdd("d",-1,now())#">
before anything is called:<BR>
<!--- reset counters if it's been over 12 min since last used. see see "bhs 2.0 column headers tb_detail3 - throttling" --->
<CFIF DateDiff("n", SESSION.quota_lastTimeUsed, Now()) GT 12>
    <CFSET SESSION.quota_counterListOrders     = 0>
    <CFSET SESSION.quota_counterListOrderItems = 0> 
    counters reset: <CFOUTPUT>#DateDiff("n", SESSION.quota_lastTimeUsed, Now())#</CFOUTPUT> is greater than 12 (more than 12 minutes have passed<BR>
<CFELSE>
    counters NOT reset: only <CFOUTPUT>#DateDiff("n", SESSION.quota_lastTimeUsed, Now())#</CFOUTPUT> minutes have passed<BR>
</CFIF>    
<CFOUTPUT>
    SESSION.sessionNextToken:::#SESSION.sessionNextToken#|<BR>
    SESSION.quota_counterListOrders:::#SESSION.quota_counterListOrders#<BR>
    SESSION.quota_counterListOrderItems:::#SESSION.quota_counterListOrderItems#<BR>
    SESSION.quota_lastTimeUsed:::#SESSION.quota_lastTimeUsed#<HR>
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
    <!--- throttle------------------------------------------------------------------- --->
    <TR>
        <TD colspan="37" style="color:darkgreen;font-weight:bold">
            throttling for orders<BR>
            <CFIF SESSION.quota_counterListOrders GT 6>
                <CFOUTPUT>
                    yes throttle: next order below will be <B>#SESSION.quota_counterListOrders#+1</B><BR>
                    (flushing, then)ListOrders's and ListOrdersByNextToken's maximum request<B> quota of six</B> and a restore rate of <B>one request every minute</B>.<BR>
                    SESSION.sessionNextToken ::: #SESSION.sessionNextToken#|<BR>
                    SESSION.quota_counterListOrders ::: #SESSION.quota_counterListOrders#<BR>
                    SESSION.quota_counterListOrderItems ::: #SESSION.quota_counterListOrderItems#<BR>
                    SESSION.quota_lastTimeUsed ::: #SESSION.quota_lastTimeUsed#
                </CFOUTPUT>
                <CFFLUSH>                  
                <CFSCRIPT>sleep(60001);</CFSCRIPT>
            <CFELSE>
                <CFOUTPUT>
                    no throttle: next order below will be <B>#SESSION.quota_counterListOrders#+1</B><BR>
                </CFOUTPUT>
            </CFIF></TD>
    </TR>

<!--- ================================================================================================

  Template:     mws_xmlParse_ListOrders.cfm ==========================================================

================================================================================================= --->  
<CFSCRIPT>
    qs00 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"                                                                                                      & "&";
if(NOT IsDefined("URL.thisNextToken")){
    qs01 = "Action="             & "ListOrders"                                                                                                                & "&";
}else{
    qs01 = "Action="             & "ListOrdersByNextToken"                                                                                                     & "&";
}    
    qs02 = "SellerId="           & "A25J4B89MDHH0E"                                                                                                            & "&";
    qs03 = "MWSAuthToken="       & "ATVPDKIKX0DER"                                                                                                             & "&";
    qs04 = "SignatureVersion="   & "2"                                                                                                                         & "&";
    qs05 = "SignatureMethod="    & "HmacSHA256"                                                                                                                & "&";
    qs06 = "Timestamp="          & dateFormat(DateAdd("h",    5,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",5,now()), 'HH:mm:ss')) & "Z" & "&";
    qs07 = "Version="            & "2013-09-01"                                                                                                                & "&"; 
if(NOT IsDefined("URL.thisNextToken")){
    qs08 = "MarketplaceId.Id.1=" & "ATVPDKIKX0DER"                                            & "&";         //  so this would be 5 hours behind                     
    qs09 = "CreatedAfter="   & dateFormat(DateAdd("d",URL.thisDaysBack ,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",0,now()), 'HH:mm:ss')) & "Z" & "&";
    qs10 = "MaxResultsPerPage="  & "99"                                                                                                                             ;
}else{
    qs08 = ""                                                                                                                                                       ;
    qs09 = ""                                                                                                                                                       ;
    qs10 = ""                                                                                                                                                       ;
}    
if(IsDefined("URL.thisNextToken")){
    qs11 = "NextToken="          & urlEncodedFormat(SESSION.sessionNextToken)                                                                                       ;
}else{
    qs11 = ""                                                                                                                                                       ;
}

    queryString = qs00 & qs01 & qs02 & qs03 & qs04 & qs05 & qs06 & qs07 & qs08 & qs09 & qs10 & qs11;
    signature0 = "GET" & chr(10) & "mws.amazonservices.com" & chr(10) & "/Orders/2013-09-01" & chr(10) & listSort(queryString, "text", "asc", "&");
    secretKey = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
    signature = encodeForURL(toBase64(binaryDecode(hmac(signature0, secretKey, "HmacSHA256", "UTF-8"), "hex")));
</CFSCRIPT>
<CFHTTP URL="https://mws.amazonservices.com/Orders/2013-09-01?#queryString#&Signature=#signature#" result="CFHTTP_orders">
<CFSET SESSION.quota_lastTimeUsed = Now()>    
<CFSET SESSION.quota_counterListOrders ++>    
<CFSET var_xmlOrdersReceived = CFHTTP_orders.FileContent>
<!--- for writing only: ---><!--- 
<CFSET nowDate_orders = DateFormat(Now(),"yymmdd")>
<CFSET nowTime_orders = TimeFormat(Now(),"HHMMSS")>
<CFSET fileName_prefixedMitPath_orders = "Z:\xmlReceived\" & nowDate_orders & "_"  & nowTime_orders & "_" & "ListOrders.xml">
<CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath_orders#" OUTPUT="#var_xmlOrdersReceived#" ADDNEWLINE="yes"> --->
<CFSET thisXMLOrders_parsed = XmlParse(var_xmlOrdersReceived)>
<CFIF IsDefined("URL.thisNextToken")>
    <CFSET thisRoot       = thisXMLOrders_parsed.ListOrdersByNextTokenResponse.ListOrdersByNextTokenResult.Orders>
    <CFSET thisRootResult = thisXMLOrders_parsed.ListOrdersByNextTokenResponse.ListOrdersByNextTokenResult>
<CFELSE>
    <CFSET thisRoot       = thisXMLOrders_parsed.ListOrdersResponse.ListOrdersResult.Orders>
    <CFSET thisRootResult = thisXMLOrders_parsed.ListOrdersResponse.ListOrdersResult>   
</CFIF>    
<!--- <CFDUMP VAR="#thisXMLOrders_parsed#"></CFDUMP><CFEXIT> --->
<CFSET numberOfOrders = ArrayLen(thisRoot.Order)>
after chttp orders:--------<BR>
<CFOUTPUT>## of orders in <!--- #fileName_prefixedMitPath_orders# --->: <B>#numberOfOrders#</B></CFOUTPUT>
<CFSCRIPT>
    if(StructKeyExists(thisRootResult,"NextToken"          )){NextToken         = thisRootResult.NextToken.xmlText        ;}else{NextToken         = "noNextToken"        ;}
    if(StructKeyExists(thisRootResult,"LastUpdatedBefore"  )){LastUpdatedBefore = thisRootResult.LastUpdatedBefore.xmlText;}else{LastUpdatedBefore = "noLastUpdatedBefore";}
    if(StructKeyExists(thisRootResult,"CreatedBefore"      )){CreatedBefore     = thisRootResult.CreatedBefore.xmlText    ;}else{CreatedBefore     = "noCreatedBefore"    ;}
</CFSCRIPT>
<CFOUTPUT>
    NextToken:::#NextToken#|<BR>
    LastUpdatedBefore:::#LastUpdatedBefore#; CreatedBefore:::#CreatedBefore#<BR>
    SESSION.sessionNextToken:::#SESSION.sessionNextToken#<BR>
    SESSION.quota_counterListOrders:::#SESSION.quota_counterListOrders#<BR>
    SESSION.quota_counterListOrderItems:::#SESSION.quota_counterListOrderItems#<BR>
    SESSION.quota_lastTimeUsed:::#SESSION.quota_lastTimeUsed#<BR>
</CFOUTPUT>
    <CFLOOP FROM="1" TO="#numberOfOrders#" INDEX="i">
        <CFSCRIPT>
            /* required */                                                        thisAmazonOrderId                = thisRoot.Order[i].AmazonOrderId.xmlText                                                          ;
            if(StructKeyExists(thisRoot.Order[i],"BuyerName"                   )){thisBuyerName                    = thisRoot.Order[i].BuyerName.xmlText                   ;}else{thisBuyerName                   = "";}                              
            if(StructKeyExists(thisRoot.Order[i],"BuyerEmail"                  )){thisBuyerEmail                   = thisRoot.Order[i].BuyerEmail.xmlText                  ;}else{thisBuyerEmail                  = "";}                                  
            /* required */                                                        thisPurchaseDate                 = thisRoot.Order[i].PurchaseDate.xmlText                                                           ;
            if(StructKeyExists(thisRoot.Order[i],"EarliestShipDate"            )){thisEarliestShipDate             = thisRoot.Order[i].EarliestShipDate.xmlText            ;}else{thisEarliestShipDate            = "";}                                                      
            if(StructKeyExists(thisRoot.Order[i],"EarliestDeliveryDate"        )){thisEarliestDeliveryDate         = thisRoot.Order[i].EarliestDeliveryDate.xmlText        ;}else{thisEarliestDeliveryDate        = "";}                                                                  
            if(StructKeyExists(thisRoot.Order[i],"LatestShipDate"              )){thisLatestShipDate               = thisRoot.Order[i].LatestShipDate.xmlText              ;}else{thisLatestShipDate              = "";}                                              
            if(StructKeyExists(thisRoot.Order[i],"LatestDeliveryDate"          )){thisLatestDeliveryDate           = thisRoot.Order[i].LatestDeliveryDate.xmlText          ;}else{thisLatestDeliveryDate          = "";}                                                          
            /* required */                                                        thisLastUpdateDate               = thisRoot.Order[i].LastUpdateDate.xmlText                                                         ;
            /* required */                                                        thisOrderStatus                  = thisRoot.Order[i].OrderStatus.xmlText                                                            ;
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
          //if(StructKeyExists(thisRoot.Order[i],"b_isFulfilled"               )){thisb_isFulfilled                = thisRoot.Order[i].b_isFulfilled                       ;}else{thisb_isFulfilled               = "";}                                          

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
            SELECT TOP 1 pk_order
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
                    '#thisIsPrime#',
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
            <!--- inserted order(blue) --->
            <TR STYLE="color:blue" style="background-color:beige">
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
            </CFQUERY>
            <!--- updated order (red) --->
            <TR STYLE="color:red;background-color:beige" ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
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
        <TR>
            <TD colspan=37 style="background-color:beige;border-bottom:3px solid black">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" style="background-color:aliceblue">
                    <TR>
                        <TD>AmazonOrderId</TD>
                        <TD>SellerSKU</TD>                       
                        <TD>ASIN</TD>         
                        <TD>OrderItemId</TD>                       
                        <TD>QuantityOrdered</TD>         
                        <TD>Title</TD>                       
                        <TD>QuantityShipped</TD>         
                        <TD>CurrencyCode</TD>                       
                        <TD>ItemPrice</TD>         
                        <TD>PriceDesignation</TD>                       
                        <TD>ItemTax</TD>         
                        <TD>ShippingPrice</TD>                       
                        <TD>ShippingDiscount</TD>         
                        <TD>ShippingTax</TD>                       
                        <TD>PromotionDiscount</TD>         
                        <TD>PromotionIds</TD>                       
                        <TD>ConditionId</TD>         
                        <TD>ConditionSubtypeId</TD>                       
                        <TD>ConditionNote</TD>
                    </TR>
                    <!--- throttle------------------------------------------------------------------- --->
                    <TR>
                            <CFIF SESSION.quota_counterListOrderItems GT 29>
                                <CFOUTPUT>
                                    <TD colspan="19" style="color:darkred;font-weight:bold">
                                    throttling for ITEMS:
                                    next item coming up below is gonna be #SESSION.quota_counterListOrderItems#+1 current order: #SESSION.quota_counterListOrders# (i=#i#/#numberOfOrders#)<BR>
                                    (flushing, then) waiting two seconds for ListOrderItems's maximum request <B>quota of 30</B> and a restore rate of <B>one request every two seconds</B><BR>
                                </CFOUTPUT>
                                <SCRIPT>
                                    document.body.scrollTop = document.body.scrollHeight - document.body.clientHeight;
                                    window.scrollTo(0, document.body.scrollHeight || document.documentElement.scrollHeight);
                                </SCRIPT>                                
                                <CFFLUSH>                  
                                <CFSCRIPT>sleep(2001);</CFSCRIPT>
                            <CFELSE>
                                <CFOUTPUT>
                                    <TD colspan="19" style="color:dar;font-weight:bold">
                                    throttling for ITEMS:
                                    the item below is #SESSION.quota_counterListOrderItems#+1 of order batch #SESSION.quota_counterListOrders# (i=#i#)
                                </CFOUTPUT>
                            </CFIF></TD>
                    </TR>
                        <!--- ====================================================================================

                          Template:     mws_xmlParse_ListOrderItems.cfm ==========================================

                        ===================================================================================== --->   
                        <CFSCRIPT>
                            its5or4 = GetTimeZoneInfo().utcHourOffset;
                            qs20 = "AWSAccessKeyId="     & "AKIAIJFMETC37FW2CKIQ"                                                                                                    & "&";
                            qs21 = "Action="             & "ListOrderItems"                                                                                                          & "&";
                            qs22 = "SellerId="           & "A25J4B89MDHH0E"                                                                                                          & "&";
                            qs23 = "MWSAuthToken="       & "ATVPDKIKX0DER"                                                                                                           & "&";
                            qs24 = "SignatureVersion="   & "2"                                                                                                                       & "&";
                            qs25 = "SignatureMethod="    & "HmacSHA256"                                                                                                              & "&";
                            qs26 = "Timestamp="          & dateFormat(DateAdd("h",its5or4,now()), 'yyyy-mm-dd') & "T" & encodeForURL(timeFormat(DateAdd("h",its5or4,now()), 'HH:mm:ss')) & "Z" & "&";
                            qs27 = "Version="            & "2013-09-01"                                                                                                              & "&";
                            qs28 = "AmazonOrderId="      & thisAmazonOrderId                                                                                                         & "&";

                            queryString_items = qs20 & qs21 & qs22 & qs23 & qs24 & qs25 & qs26 & qs27 & qs28;
                            signature0_items  = "GET" & chr(10) & "mws.amazonservices.com" & chr(10) & "/Orders/2013-09-01" & chr(10) & listSort(queryString_items, "text", "asc", "&");
                            secretKey         = "S6L6171nMaj1brbTdN/Zsw+X10mmGr1UftMB7I2N";
                            signature_items   = encodeForURL(toBase64(binaryDecode(hmac(signature0_items, secretKey, "HmacSHA256", "UTF-8"), "hex")));
                        </CFSCRIPT>             

                        <CFHTTP URL="https://mws.amazonservices.com/Orders/2013-09-01?#queryString_items#&Signature=#signature_items#" result="CFHTTP_items">
                        <CFSET SESSION.quota_counterListOrderItems ++>    
                        <CFSET var_xmlOrderItemsReceived = CFHTTP_items.FileContent><!--- 
                        <CFSET nowDate_items  = DateFormat(Now(),"yymmdd")>
                        <CFSET nowTime_items  = TimeFormat(Now(),"HHMMSS")>
                        <CFSET nowMilli_items = NumberFormat(TimeFormat(Now(), "l"),"000")>
                        <CFSET fileName_prefixedMitPath_items = "Z:\xmlReceived\" & nowDate_items & "_"  & nowTime_items & "_"  & nowMilli_items & "_" & "ListOrderItems.xml">
                        <CFFILE ACTION="WRITE" FILE="#fileName_prefixedMitPath_items#" OUTPUT="#var_xmlOrderItemsReceived#" ADDNEWLINE="yes"> --->
                        <CFSET thisXMLOrderItems_parsed = XmlParse(var_xmlOrderItemsReceived)>
                        <CFDUMP VAR="#IsDefined("thisXMLOrderItems_parsed.ListOrderItemsResponse.ListOrderItemsResult.OrderItems")#" EXPAND="yes">
                        <CFIF IsDefined("thisXMLOrderItems_parsed.ListOrderItemsResponse.ListOrderItemsResult.OrderItems") EQ false>
                            <CFDUMP VAR="#thisXMLOrderItems_parsed#" EXPAND="yes"><CFEXIT>
                        </CFIF>    
                        <CFSET thisRoot_items       = thisXMLOrderItems_parsed.ListOrderItemsResponse.ListOrderItemsResult.OrderItems>
                        <CFSET thisRoot_itemsResult = thisXMLOrderItems_parsed.ListOrderItemsResponse.ListOrderItemsResult>
                        <CFSET numberOfOrderItems = ArrayLen(thisRoot_items.OrderItem)>
                        <CFOUTPUT>## of orders items #numberOfOrderItems#</CFOUTPUT>
                        <CFSCRIPT>
                            if(StructKeyExists(thisRoot_itemsResult,"NextToken")){NextToken_items = thisRoot_itemsResult.NextToken.xmlText    ;}else{NextToken_items = "noNextToken_items";}
                            /*required*/                                            AmazonOrderId = thisRoot_itemsResult.AmazonOrderId.xmlText;
                        </CFSCRIPT>
                        <CFOUTPUT>
                            NextToken_items:::#NextToken_items#    
                              AmazonOrderId:::#AmazonOrderId#
                        </CFOUTPUT>
                            <CFLOOP FROM="1" TO="#numberOfOrderItems#" INDEX="j">
                                <CFSCRIPT>
                                    /*required*/                                                       thisAmazonOrderId      = thisRoot_itemsResult.AmazonOrderId.xmlText                                              ;
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"SellerSKU"      )){thisSellerSKU          = thisRoot_items.OrderItem[j].SellerSKU.xmlText         ;}else{thisSellerSKU          = "";}
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ASIN"           )){thisASIN               = thisRoot_items.OrderItem[j].ASIN.xmlText              ;}else{thisASIN               = "";}
                                    /*required*/                                                       thisOrderItemId        = thisRoot_items.OrderItem[j].OrderItemId.xmlText                                         ;
                                    /*required*/                                                       thisQuantityOrdered    = thisRoot_items.OrderItem[j].QuantityOrdered.xmlText                                     ;
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"Title"          )){thisTitle              = thisRoot_items.OrderItem[j].Title.xmlText             ;}else{thisTitle              = "";} 
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"QuantityShipped")){thisQuantityShipped    = thisRoot_items.OrderItem[j].QuantityShipped.xmlText   ;}else{thisQuantityShipped    = "";} 
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"CurrencyCode"   )){thisCurrencyCode       = thisRoot_items.OrderItem[j].CurrencyCode.xmlText      ;}else{thisCurrencyCode       = "";} 

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ItemPrice")){
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].ItemPrice, "Amount"        )){thisItemPrice         = thisRoot_items.OrderItem[j].ItemPrice.Amount.xmlText        ;}else{thisItemPrice         = 0 ;} 
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].ItemPrice, "CurrencyCode"  )){thisCurrencyCode      = thisRoot_items.OrderItem[j].ItemPrice.CurrencyCode.xmlText  ;}else{thisCurrencyCode      = "";} 
                                    }else{
                                        thisItemPrice    = 0 ;
                                        thisCurrencyCode = "";
                                    }

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"PriceDesignation"             )){thisPriceDesignation  = thisRoot_items.OrderItem[j].PriceDesignation.xmlText        ;}else{thisPriceDesignation  = "";} 

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ItemTax")){
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].ItemTax, "Amount"          )){thisItemTax           = thisRoot_items.OrderItem[j].ItemTax.Amount.xmlText          ;}else{thisItemTax           = 0 ;} 
                                    }else{
                                        thisItemTax = 0;
                                    }

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ShippingPrice")){
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].ShippingPrice, "Amount"    )){thisShippingPrice     = thisRoot_items.OrderItem[j].ShippingPrice.Amount.xmlText    ;}else{thisShippingPrice     = 0 ;} 
                                    }else{
                                        thisShippingPrice = 0;
                                    }

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ShippingDiscount")){
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].ShippingDiscount, "Amount" )){thisShippingDiscount  = thisRoot_items.OrderItem[j].ShippingDiscount.Amount.xmlText ;}else{thisShippingDiscount  = 0 ;} 
                                    }else{
                                        thisShippingDiscount = 0;
                                    }

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ShippingTax")){
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].ShippingTax, "Amount"      )){thisShippingTax       = thisRoot_items.OrderItem[j].ShippingTax.Amount.xmlText      ;}else{thisShippingTax       = 0 ;} 
                                    }else{
                                        thisShippingTax = 0;
                                    }

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"PromotionDiscount")){
                                        if(StructKeyExists(thisRoot_items.OrderItem[j].PromotionDiscount, "Amount")){thisPromotionDiscount = thisRoot_items.OrderItem[j].PromotionDiscount.Amount.xmlText;}else{thisPromotionDiscount = 0 ;} 
                                    }else{
                                        thisPromotionDiscount = 0;
                                    }

                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"PromotionIds"      )){thisPromotionIds       = thisRoot_items.OrderItem[j].PromotionIds.xmlText      ;}else{thisPromotionIds       = "";} 
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ConditionId"       )){thisConditionId        = thisRoot_items.OrderItem[j].ConditionId.xmlText       ;}else{thisConditionId        = "";} 
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ConditionSubtypeId")){thisConditionSubtypeId = thisRoot_items.OrderItem[j].ConditionSubtypeId.xmlText;}else{thisConditionSubtypeId = "";} 
                                    if(StructKeyExists(thisRoot_items.OrderItem[j],"ConditionNote"     )){thisConditionNote      = thisRoot_items.OrderItem[j].ConditionNote.xmlText     ;}else{thisConditionNote      = "";} 
                                </CFSCRIPT>    
                               <CFQUERY NAME="q_checkIfORDERiTEMexists" DATASOURCE="#application.bhsOrderInfo1#">
                                    SELECT TOP 1 pk_orderItem
                                    FROM tb_mwsOrderItems
                                    WHERE ch_OrderItemId = '#thisOrderItemId#'
                                </CFQUERY>
                                <CFIF q_checkIfORDERiTEMexists.RecordCount EQ 0>
                                    <CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
                                        INSERT INTO tb_mwsOrderItems(
                                            ch_AmazonOrderId,
                                            vc_SellerSKU,
                                            ch_ASIN,
                                            ch_OrderItemId,
                                            in_QuantityOrdered,
                                            vc_Title,
                                            in_QuantityShipped,
                                            ch_CurrencyCode,
                                            sm_ItemPrice,
                                            vc_PriceDesignation,
                                            sm_ItemTax,
                                            sm_ShippingPrice,
                                            sm_ShippingDiscount,
                                            sm_ShippingTax,
                                            sm_PromotionDiscount,
                                            vc_PromotionIds,
                                            vc_ConditionId,
                                            vc_ConditionSubtypeId,
                                            vc_ConditionNote     
                                        )
                                        VALUES (
                                            '#thisAmazonOrderId#',
                                            '#thisSellerSKU#',
                                            '#thisASIN#',
                                            '#thisOrderItemId#',
                                             #thisQuantityOrdered#,
                                            '#thisTitle#',
                                             #thisQuantityShipped#,
                                            '#thisCurrencyCode#',
                                             #thisItemPrice#,
                                            '#thisPriceDesignation#',
                                             #thisItemTax#,
                                             #thisShippingPrice#,
                                             #thisShippingDiscount#,
                                             #thisShippingTax#,
                                             #thisPromotionDiscount#,
                                            '#thisPromotionIds#',
                                            '#thisConditionId#',
                                            '#thisConditionSubtypeId#',
                                            '#thisConditionNote#'
                                        )
                                    </CFQUERY>
                                    <!--- inserted item (darkgreen)--->
                                    <TR STYLE="color:darkgreen">
                                <CFELSE>
                                    <!--- line items don't get udpated -----YES they do! al least the qty shipped! --->
                                    <CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
                                        UPDATE tb_mwsOrderItems
                                        SET                                       
                                            ch_AmazonOrderId      ='#thisAmazonOrderId#',
                                            vc_SellerSKU          ='#thisSellerSKU#',
                                            ch_ASIN               ='#thisASIN#',
                                            ch_OrderItemId        ='#thisOrderItemId#',
                                            in_QuantityOrdered    = #thisQuantityOrdered#,
                                            vc_Title              ='#thisTitle#',
                                            in_QuantityShipped    = #thisQuantityShipped#,
                                            ch_CurrencyCode       ='#thisCurrencyCode#',
                                            sm_ItemPrice          = #thisItemPrice#,
                                            vc_PriceDesignation   ='#thisPriceDesignation#',
                                            sm_ItemTax            = #thisItemTax#,
                                            sm_ShippingPrice      = #thisShippingPrice#,
                                            sm_ShippingDiscount   = #thisShippingDiscount#,
                                            sm_ShippingTax        = #thisShippingTax#,
                                            sm_PromotionDiscount  = #thisPromotionDiscount#,
                                            vc_PromotionIds       ='#thisPromotionIds#',
                                            vc_ConditionId        ='#thisConditionId#',
                                            vc_ConditionSubtypeId ='#thisConditionSubtypeId#',
                                            vc_ConditionNote      ='#thisConditionNote#'
                                        WHERE pk_orderItem = #q_checkIfORDERiTEMexists.pk_orderItem#
                                    </CFQUERY>
                                    <!--- "udpated" item (purple)--->
                                    <TR STYLE="color:purple">
                                </CFIF>            
                                <CFOUTPUT>
                                    <TD>#thisAmazonOrderId#</TD>
                                    <TD>#thisSellerSKU#</TD>
                                    <TD>#thisASIN#</TD>
                                    <TD>#thisOrderItemId#</TD>
                                    <TD>#thisQuantityOrdered#</TD>
                                    <TD>#thisTitle#</TD>
                                    <TD>#thisQuantityShipped#</TD>
                                    <TD>#thisCurrencyCode#</TD>
                                    <TD>#thisItemPrice#</TD>
                                    <TD>#thisPriceDesignation#</TD>
                                    <TD>#thisItemTax#</TD>
                                    <TD>#thisShippingPrice#</TD>
                                    <TD>#thisShippingDiscount#</TD>
                                    <TD>#thisShippingTax#</TD>
                                    <TD>#thisPromotionDiscount#</TD>
                                    <TD>#thisPromotionIds#</TD>
                                    <TD>#thisConditionId#</TD>
                                    <TD>#thisConditionSubtypeId#</TD>
                                    <TD>#thisConditionNote#</TD>
                                </CFOUTPUT></TR>
                                add to items quota count
                            </CFLOOP>  
                        </TABLE><BR><BR><BR></TD>
        </TR>
    </CFLOOP>  
</TABLE><B>WTF??? do these 3 equal each other?:<BR>
 <CFOUTPUT>    
    |#NextToken#|<BR>
    |noNextToken|<BR>
    |#SESSION.sessionNextToken#|<BR>
</CFOUTPUT> =  "noNextToken"</B><BR>
<CFIF NextToken NEQ "noNextToken">
    <CFSET SESSION.sessionNextToken = NextToken>
        <CFOUTPUT>
            we have a NextToken!:<BR>
            #NextToken#<BR>
            #SESSION.sessionNextToken#<BR>
            next batch will be No.: #SESSION.quota_counterListOrders#+1<BR> 
        </CFOUTPUT>
        going in 7 seconds. <BR>
    <CFIF SESSION.quota_counterListOrders LTE 6>
        no throttling will occur....<BR>
    <CFELSE>
        throttling will take place there
    </CFIF>

    <CFFLUSH>     
    <CFSCRIPT>sleep(7000);</CFSCRIPT>
    <SCRIPT>window.location="?thisNextToken=";</SCRIPT><!--- CFFLUSH and CFLOCATION don't work together ---> 

<CFELSE><!--- it's not neccessary to do this
    <CFSET SESSION.quota_counterListOrders = 0>
    <CFSET SESSION.sessionNextToken = "noNextToken"> --->
    <SPAN style="color:darkgreen;background-color:beige">no more orders to fetch. congratulations on writing good code!</SPAN>
</CFIF>    


<!--- for debug------------------------------------------------------------ --->
<HR>
<CFOUTPUT>
    NextToken:::    |#NextToken#|<BR>
    <TEXTAREA rows="7" cols="50" onclick="this.select()" STYLE="width:450;height:170;background-color:yellow">
SESSION.sessionNextToken ::: #SESSION.sessionNextToken#<BR>
SESSION.quota_counterListOrders ::: #SESSION.quota_counterListOrders#<BR>
SESSION.quota_counterListOrderItems ::: #SESSION.quota_counterListOrderItems#<BR>
SESSION.quota_lastTimeUsed ::: #SESSION.quota_lastTimeUsed# (15)
    </TEXTAREA>
</CFOUTPUT>
<!--- so I can see what's going on after flush----------------------------- --->
<DIV ID="id_bottom">bottom</DIV><!--- 
<A HREF="http://54.165.169.31/admin2.0/scratch.cfm?1">http://54.165.169.31/admin2.0/scratch.cfm</A> --->
<SCRIPT>document.getElementById('id_bottom').scrollIntoView();</SCRIPT>   