
    <CFOUTPUT><!--- 
            <B>LatestShipDate               </B><CFSCRIPT>LatestShipDate                  = (Evalauate(DE("#thisRoot.Order[i].LatestShipDate#"))?: "NICHTS");</CFSCRIPT>#LatestShipDate#<BR>             
            <B>OrderType                    </B><CFSCRIPT>OrderType                       =   thisRoot.Order[i].OrderType ?: "NICHTS";</CFSCRIPT>#OrderType#/#thisRoot.Order[i].OrderType#<BR>             
            <B>PurchaseDate                 </B><CFSCRIPT>PurchaseDate                    = (numberOfOrders                 ?: "NICHTS");</CFSCRIPT>#PurchaseDate#<BR>              --->
        <B>BuyerEmail                   </B><CFSCRIPT>BuyerEmail                      = (#thisRoot.Order[i].BuyerEmail#                    ?: "NICHTS");</CFSCRIPT>#BuyerEmail#<BR>   
                                                                                         #thisRoot.Order[i]["BuyerEmail"]#          
        <B>AmazonOrderId                </B><CFSCRIPT>AmazonOrderId                   = (#thisRoot.Order[i].AmazonOrderId#                 ?: "NICHTS");</CFSCRIPT>#AmazonOrderId#<BR>             
        <B>LastUpdateDate               </B><CFSCRIPT>LastUpdateDate                  = (#thisRoot.Order[i].LastUpdateDate#                ?: "NICHTS");</CFSCRIPT>#LastUpdateDate#<BR>             
        <B>ShipServiceLevel             </B><CFSCRIPT>ShipServiceLevel                = (#thisRoot.Order[i].ShipServiceLevel#              ?: "NICHTS");</CFSCRIPT>#ShipServiceLevel#<BR>             
        <B>NumberOfItemsShipped         </B><CFSCRIPT>NumberOfItemsShipped            = (#thisRoot.Order[i].NumberOfItemsShipped#          ?: "NICHTS");</CFSCRIPT>#NumberOfItemsShipped#<BR>             
        <B>OrderStatus                  </B><CFSCRIPT>OrderStatus                     = (#thisRoot.Order[i].OrderStatus#                   ?: "NICHTS");</CFSCRIPT>#OrderStatus#<BR>             
        <B>SalesChannel                 </B><CFSCRIPT>SalesChannel                    = (#thisRoot.Order[i].SalesChannel#                  ?: "NICHTS");</CFSCRIPT>#SalesChannel#<BR>             
        <B>ShippedByAmazonTFM           </B><CFSCRIPT>ShippedByAmazonTFM              = (#thisRoot.Order[i].ShippedByAmazonTFM#            ?: "NICHTS");</CFSCRIPT>#ShippedByAmazonTFM#<BR>             
        <B>IsBusinessOrder              </B><CFSCRIPT>IsBusinessOrder                 = (#thisRoot.Order[i].IsBusinessOrder#               ?: "NICHTS");</CFSCRIPT>#IsBusinessOrder#<BR>             
        <B>LatestDeliveryDate           </B><CFSCRIPT>LatestDeliveryDate              = (#thisRoot.Order[i].LatestDeliveryDate#            ?: "NICHTS");</CFSCRIPT>#LatestDeliveryDate#<BR>             
        <B>NumberOfItemsUnshipped       </B><CFSCRIPT>NumberOfItemsUnshipped          = (#thisRoot.Order[i].NumberOfItemsUnshipped#        ?: "NICHTS");</CFSCRIPT>#NumberOfItemsUnshipped#<BR>             
        <B>BuyerName                    </B><CFSCRIPT>BuyerName                       = (#thisRoot.Order[i].BuyerName#                     ?: "NICHTS");</CFSCRIPT>#BuyerName#<BR>             
        <B>EarliestDeliveryDate         </B><CFSCRIPT>EarliestDeliveryDate            = (#thisRoot.Order[i].EarliestDeliveryDate#          ?: "NICHTS");</CFSCRIPT>#EarliestDeliveryDate#<BR>             
        <B>OrderTotal.CurrencyCode      </B><CFSCRIPT>OrderTotal.CurrencyCode         = (#thisRoot.Order[i].OrderTotal.CurrencyCode#       ?: "NICHTS");</CFSCRIPT>#OrderTotal.CurrencyCode#<BR>             
        <B>OrderTotal.Amount            </B><CFSCRIPT>OrderTotal.Amount               = (#thisRoot.Order[i].OrderTotal.Amount#             ?: "NICHTS");</CFSCRIPT>#OrderTotal.Amount#<BR>             
        <B>IsPremiumOrder               </B><CFSCRIPT>IsPremiumOrder                  = (#thisRoot.Order[i].IsPremiumOrder#                ?: "NICHTS");</CFSCRIPT>#IsPremiumOrder#<BR>             
        <B>EarliestShipDate             </B><CFSCRIPT>EarliestShipDate                = (#thisRoot.Order[i].EarliestShipDate#              ?: "NICHTS");</CFSCRIPT>#EarliestShipDate#<BR>             
        <B>MarketplaceId                </B><CFSCRIPT>MarketplaceId                   = (#thisRoot.Order[i].MarketplaceId#                 ?: "NICHTS");</CFSCRIPT>#MarketplaceId#<BR>             
        <B>FulfillmentChannel           </B><CFSCRIPT>FulfillmentChannel              = (#thisRoot.Order[i].FulfillmentChannel#            ?: "NICHTS");</CFSCRIPT>#FulfillmentChannel#<BR>             
        <B>PaymentMethod                </B><CFSCRIPT>PaymentMethod                   = (#thisRoot.Order[i].PaymentMethod#                 ?: "NICHTS");</CFSCRIPT>#PaymentMethod#<BR>             
        <B>ShippingAddress.StateOrRegion</B><CFSCRIPT>ShippingAddress.StateOrRegion   = (#thisRoot.Order[i].ShippingAddress.StateOrRegion# ?: "NICHTS");</CFSCRIPT>#ShippingAddress.StateOrRegion#<BR>             
        <B>ShippingAddress.City         </B><CFSCRIPT>ShippingAddress.City            = (#thisRoot.Order[i].ShippingAddress.City#          ?: "NICHTS");</CFSCRIPT>#ShippingAddress.City#<BR>             
        <B>ShippingAddress.CountryCode  </B><CFSCRIPT>ShippingAddress.CountryCode     = (#thisRoot.Order[i].ShippingAddress.CountryCode#   ?: "NICHTS");</CFSCRIPT>#ShippingAddress.CountryCode#<BR>             
        <B>ShippingAddress.PostalCode   </B><CFSCRIPT>ShippingAddress.PostalCode      = (#thisRoot.Order[i].ShippingAddress.PostalCode#    ?: "NICHTS");</CFSCRIPT>#ShippingAddress.PostalCode#<BR>             
        <B>ShippingAddress.Name         </B><CFSCRIPT>ShippingAddress.Name            = (#thisRoot.Order[i].ShippingAddress.Name#          ?: "NICHTS");</CFSCRIPT>#ShippingAddress.Name#<BR>             
        <B>ShippingAddress.AddressLine1 </B><CFSCRIPT>ShippingAddress.AddressLine1    = (#thisRoot.Order[i].ShippingAddress.AddressLine1#  ?: "NICHTS");</CFSCRIPT>#ShippingAddress.AddressLine1#<BR>             
        <B>IsPrime                      </B><CFSCRIPT>IsPrime                         = (#thisRoot.Order[i].IsPrime#                       ?: "NICHTS");</CFSCRIPT>#IsPrime#<BR>             
        <B>ShipmentServiceLevelCategory </B><CFSCRIPT>ShipmentServiceLevelCategory    = (#thisRoot.Order[i].ShipmentServiceLevelCategory#  ?: "NICHTS");</CFSCRIPT>#ShipmentServiceLevelCategory#<BR> 
#thisRoot.Order[i].LatestShipDate#
    </CFOUTPUT>
    <HR>
</CFLOOP> 

<!--- WORKS:--------------------------------------------------------------- --->
<CFSCRIPT>
    if(StructKeyExists(thisRootResult.Order[i],"NextToken"          )){NextToken         = thisRootResult.Order[i].NextToken        ;}else{NextToken         = "noNextToken        "   ;}
    if(StructKeyExists(thisRootResult.Order[i],"LastUpdatedBefore"  )){LastUpdatedBefore = thisRootResult.Order[i].LastUpdatedBefore;}else{LastUpdatedBefore = "noLastUpdatedBefore"   ;}
    if(StructKeyExists(thisRootResult.Order[i],"CreatedBefore"      )){CreatedBefore     = thisRootResult.Order[i].CreatedBefore    ;}else{CreatedBefore     = "noCreatedBefore    "   ;}

    if(StructKeyExists(thisRoot.Order[i],"BuyerEmail"  )){thisBuyerEmail   = thisRoot.Order[i].BuyerEmail;      }else{thisBuyerEmail   = "no email"   ;}
    if(StructKeyExists(thisRoot.Order[i],"AddressLine2")){thisAddressLine2 = thisRoot.Order[i].thisAddressLine2;}else{thisAddressLine2 = "no add line2";}
</CFSCRIPT>
<CFOUTPUT>
    #i#:::#thisBuyerEmail#|#thisAddressLine2#
#NextToken#        
#LastUpdatedBefore#
#CreatedBefore#    <BR>
</CFOUTPUT>

<!--- ALSO WORKS:---------------------------------------------------------- --->       
<!--- damn, what about grandchildren: ShippingAddress and OrderTotal --->         
<CFLOOP FROM="1" TO="#numberOfOrders#" INDEX="i">
        INSERT INTO(
    <CFLOOP FROM="1" TO="#ArrayLen(thisRoot.Order[i].XmlChildren)#" INDEX="j">
        <CFOUTPUT>
            #thisRoot.Order[i].XmlChildren[j].xmlName#
            <CFIF j NEQ ArrayLen(thisRoot.Order[i].XmlChildren)>
                ,
            </CFIF>    
        </CFOUTPUT>
    </CFLOOP>
        )VALUES(
    <CFLOOP FROM="1" TO="#ArrayLen(thisRoot.Order[i].XmlChildren)#" INDEX="j">
        <CFOUTPUT>
            '#thisRoot.Order[i].XmlChildren[j].xmlText#'
            <CFIF j NEQ ArrayLen(thisRoot.Order[i].XmlChildren)>
                ,                  
            </CFIF>    
        </CFOUTPUT>
    </CFLOOP>
        )
    <HR>
</CFLOOP>         
<CFLOOP FROM="1" TO="#numberOfOrders#" INDEX="i">
        INSERT INTO(
    <CFLOOP FROM="1" TO="#ArrayLen(thisRoot.Order[i].XmlChildren)#" INDEX="j">
        <CFOUTPUT>
            #thisRoot.Order[i].XmlChildren[j].xmlName#
            <CFIF j NEQ ArrayLen(thisRoot.Order[i].XmlChildren)>
                ,
            </CFIF>    
        </CFOUTPUT>
    </CFLOOP>
        )VALUES(
    <CFLOOP FROM="1" TO="#ArrayLen(thisRoot.Order[i].XmlChildren)#" INDEX="j">
        <CFOUTPUT>
            '#thisRoot.Order[i].XmlChildren[j].xmlText#'
            <CFIF j NEQ ArrayLen(thisRoot.Order[i].XmlChildren)>
                ,                  
            </CFIF>    
        </CFOUTPUT>
    </CFLOOP>
        )
    <HR>
</CFLOOP>                       