<CFIF StructKeyExists(thisXMLreceived_parsed,"GetLowestPricedOffersForSKUResponse")>
    <CFIF thisXMLreceived_parsed.GetLowestPricedOffersForSKUResponse.GetLowestPricedOffersForSKUResult.XmlAttributes.status EQ "Success">
        <!--- there is: Identifier / Summary / Offers --->
        <CFSCRIPT>
            //set roots
            thisRoot_identifier = thisXMLreceived_parsed.GetLowestPricedOffersForSKUResponse.GetLowestPricedOffersForSKUResult.Identifier;
            thisRoot_summary    = thisXMLreceived_parsed.GetLowestPricedOffersForSKUResponse.GetLowestPricedOffersForSKUResult.Summary;
            thisRoot_offers     = thisXMLreceived_parsed.GetLowestPricedOffersForSKUResponse.GetLowestPricedOffersForSKUResult.Offers;
            
            //Identifier
            thisSKUalias          = thisRoot_identifier.SellerSKU.xmlText;
            thisTimeOfOfferChange = thisRoot_identifier.TimeOfOfferChange.xmlText;
            
            //Summary //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            thisTotalOfferCount = thisRoot_summary.TotalOfferCount.xmlText;

            //NumberOfOffers//////
            thisNumberOfOffers_OfferCounts = ArrayLen(thisRoot_summary.NumberOfOffers.OfferCount);
            this_numberOfOffers_OfferCount_merchants = 0;
            this_numberOfOffers_OfferCount_Amazons   = 0;
            for (i=1; i LTE thisNumberOfOffers_OfferCounts; i=i+1) {
                this_condition_nOo                 = thisRoot_summary.NumberOfOffers.OfferCount[i].XmlAttributes.condition;
                this_fulfillmentChannel_nOo        = thisRoot_summary.NumberOfOffers.OfferCount[i].XmlAttributes.fulfillmentChannel;
                this_fulfillmentChannel_offerCount = thisRoot_summary.NumberOfOffers.OfferCount[i].xmlText;

                if(this_fulfillmentChannel_nOo       IS 'Merchant' && this_condition_nOo IS 'new'){
                    this_numberOfOffers_OfferCount_merchants = this_fulfillmentChannel_offerCount;
                }else if(this_fulfillmentChannel_nOo IS 'Amazon'   && this_condition_nOo IS 'new'){
                    this_numberOfOffers_OfferCount_Amazons   = this_fulfillmentChannel_offerCount;
                }else{            
                    //nothing--it's used;
                }
            }

            //LowestPrices//////
            thisLowestPrices_LowestPrices = ArrayLen(thisRoot_summary.LowestPrices.LowestPrice);
            this_LowestPrices_LowestPrice_ListingPrice_merchants  = 0;           
            this_LowestPrices_LowestPrice_Shipping_merchants      = 0;       
            this_LowestPrices_LowestPrice_ListingPrice_Amazons    = 0;        
            this_LowestPrices_LowestPrice_Shipping_Amazons        = 0;
            for (j=1; j LTE thisLowestPrices_LowestPrices; j=j+1) { 
                this_condition_lp              = thisRoot_summary.LowestPrices.LowestPrice[j].XmlAttributes.condition;
                this_fulfillmentChannel_lP     = thisRoot_summary.LowestPrices.LowestPrice[j].XmlAttributes.fulfillmentChannel;
                this_LowestPrices_ListingPrice = thisRoot_summary.LowestPrices.LowestPrice[j].ListingPrice.Amount.xmlText;
                this_LowestPrices_Shipping     = thisRoot_summary.LowestPrices.LowestPrice[j].Shipping.Amount.xmlText;

                if(this_fulfillmentChannel_lP       IS 'Merchant' && this_condition_lp IS 'new'){
                    this_LowestPrices_LowestPrice_ListingPrice_merchants = this_LowestPrices_ListingPrice;
                    this_LowestPrices_LowestPrice_Shipping_merchants     = this_LowestPrices_Shipping;
                }else if(this_fulfillmentChannel_lP IS 'Amazon'   && this_condition_lp IS 'new'){
                    this_LowestPrices_LowestPrice_ListingPrice_Amazons   = this_LowestPrices_ListingPrice;
                    this_LowestPrices_LowestPrice_Shipping_Amazons       = this_LowestPrices_Shipping;
                }else{
                    //nothing--it's used;
                }
            }

            //BuyBoxPrices//////
            this_BuyBoxPrices_ListingPrice = 0;
            this_BuyBoxPrices_Shipping     = 0;
            if(StructKeyExists(thisRoot_summary,"BuyBoxPrices")){
                thisBuyBoxPrices_BuyBoxPrices = ArrayLen(thisRoot_summary.BuyBoxPrices.BuyBoxPrice);
                for (k=1; k LTE thisBuyBoxPrices_BuyBoxPrices; k=k+1) { 
                    this_condition_bBp             = thisRoot_summary.BuyBoxPrices.BuyBoxPrice[k].XmlAttributes.condition;
                    if(this_condition_bBp IS 'new'){
                        this_BuyBoxPrices_ListingPrice = thisRoot_summary.BuyBoxPrices.BuyBoxPrice[k].ListingPrice.Amount.xmlText;
                        this_BuyBoxPrices_Shipping     = thisRoot_summary.BuyBoxPrices.BuyBoxPrice[k].Shipping.Amount.xmlText;
                    }
                }
            }

            //ListPrice//////
            if(StructKeyExists(thisRoot_summary,"ListPrice")){                      this_ListPrice                       = thisRoot_summary.ListPrice.Amount.xmlText;                      }else{this_ListPrice                       = 0;}

            //SuggestedLowerPricePlusShipping//////
            if(StructKeyExists(thisRoot_summary,"SuggestedLowerPricePlusShipping")){this_SuggestedLowerPricePlusShipping = thisRoot_summary.SuggestedLowerPricePlusShipping.Amount.xmlText;}else{this_SuggestedLowerPricePlusShipping = 0;}

            //BuyBoxEligibleOffers//////
            thisBuyBoxEligibleOffers_OfferCounts = ArrayLen(thisRoot_summary.BuyBoxEligibleOffers.OfferCount);
            this_BuyBoxEligibleOffers_OfferCount_merchants = 0;
            this_BuyBoxEligibleOffers_OfferCount_Amazons   = 0;
            for (l=1; l LTE thisBuyBoxEligibleOffers_OfferCounts; l=l+1) {
                this_condition_bBeO                = thisRoot_summary.BuyBoxEligibleOffers.OfferCount[l].XmlAttributes.condition;
                this_fulfillmentChannel_bBeO       = thisRoot_summary.BuyBoxEligibleOffers.OfferCount[l].XmlAttributes.fulfillmentChannel;
                this_fulfillmentChannel_offerCount = thisRoot_summary.BuyBoxEligibleOffers.OfferCount[l].xmlText;

                if(this_fulfillmentChannel_bBeO       IS 'Merchant' && this_condition_bBeO IS 'new'){
                    this_BuyBoxEligibleOffers_OfferCount_merchants = this_fulfillmentChannel_offerCount;
                }else if(this_fulfillmentChannel_bBeO IS 'Amazon'   && this_condition_bBeO IS 'new'){
                    this_BuyBoxEligibleOffers_OfferCount_Amazons   = this_fulfillmentChannel_offerCount;
                }
            }
        </CFSCRIPT>
        <CFOUTPUT><PRE>
            //Identifier
            thisSKUalias ::: #thisSKUalias#

            //Summary
            thisTimeOfOfferChange ::: #thisTimeOfOfferChange#
            thisTotalOfferCount   ::: #thisTotalOfferCount#

            //NumberOfOffers
            thisNumberOfOffers_OfferCounts           ::: #thisNumberOfOffers_OfferCounts#<!--- 
            this_condition_nOo                       ::: #this_condition_nOo# --->
            this_numberOfOffers_OfferCount_merchants ::: #this_numberOfOffers_OfferCount_merchants#
            this_numberOfOffers_OfferCount_Amazons   ::: #this_numberOfOffers_OfferCount_Amazons#

            //LowestPrices
            this_LowestPrices_LowestPrice_ListingPrice_merchants :::: #this_LowestPrices_LowestPrice_ListingPrice_merchants#                             
            this_LowestPrices_LowestPrice_Shipping_merchants     :::: #this_LowestPrices_LowestPrice_Shipping_merchants#   
            this_LowestPrices_LowestPrice_ListingPrice_Amazons   :::: #this_LowestPrices_LowestPrice_ListingPrice_Amazons#                         
            this_LowestPrices_LowestPrice_Shipping_Amazons       :::: #this_LowestPrices_LowestPrice_Shipping_Amazons#                 

            //BuyBoxPrices
            this_BuyBoxPrices_ListingPrice :::: #this_BuyBoxPrices_ListingPrice#        
            this_BuyBoxPrices_Shipping     :::: #this_BuyBoxPrices_Shipping#           

            //ListPrice//////
            this_ListPrice ::: #this_ListPrice#

            //SuggestedLowerPricePlusShipping
            this_SuggestedLowerPricePlusShipping ::: #this_SuggestedLowerPricePlusShipping#
 

            //BuyBoxEligibleOffers//////
            this_BuyBoxEligibleOffers_OfferCount_merchants ::: #this_BuyBoxEligibleOffers_OfferCount_merchants#
            this_BuyBoxEligibleOffers_OfferCount_Amazons   ::: #this_BuyBoxEligibleOffers_OfferCount_Amazons#
        </CFOUTPUT>

        <HR>
        <CFSCRIPT>
            //Offers //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            thisOffers_Offers = ArrayLen(thisRoot_offers.Offer);
        </CFSCRIPT>
        <CFLOOP INDEX="m" FROM="1" TO="#ArrayLen(thisRoot_offers.Offer)#">        
            <CFSCRIPT>  
                // for (m=1; m LTE thisOffers_Offers; m=m+1) { 
                    this_MyOffer                                           = thisRoot_offers.Offer[m].MyOffer.XmlText;
                    this_SubCondition                                      = thisRoot_offers.Offer[m].SubCondition.XmlText;
                    this_SellerFeedbackRating_SellerPositiveFeedbackRating = thisRoot_offers.Offer[m].SellerFeedbackRating.SellerPositiveFeedbackRating.XmlText;
                    this_SellerFeedbackRating_FeedbackCount                = thisRoot_offers.Offer[m].SellerFeedbackRating.FeedbackCount.XmlText;
                    this_ShippingTime_availabilityType                     = thisRoot_offers.Offer[m].ShippingTime.XmlAttributes.availabilityType;
                    this_ShippingTime_minimumHours                         = thisRoot_offers.Offer[m].ShippingTime.XmlAttributes.minimumHours;
                    this_ShippingTime_maximumHours                         = thisRoot_offers.Offer[m].ShippingTime.XmlAttributes.maximumHours;
                    this_ListingPrice                                      = thisRoot_offers.Offer[m].ListingPrice.Amount.XmlText;
                    this_Shipping                                          = thisRoot_offers.Offer[m].Shipping.Amount.XmlText;

                    this_shipsFrom_country                                 = "?";
                    if(StructKeyExists(thisRoot_offers.Offer[m],"ShipsFrom")){
                        this_shipsFrom_country = thisRoot_offers.Offer[m].ShipsFrom.Country.XmlText;
                    }

                    this_IsFulfilledByAmazon                               = thisRoot_offers.Offer[m].IsFulfilledByAmazon.XmlText;
                    this_IsBuyBoxWinner                                    = false;
                    if(StructKeyExists(thisRoot_offers.Offer[m],"IsBuyBoxWinner")){
                        this_IsBuyBoxWinner = thisRoot_offers.Offer[m].IsBuyBoxWinner.XmlText;
                    }
                    this_IsFeaturedMerchant                                = thisRoot_offers.Offer[m].IsFeaturedMerchant.XmlText;

                // }
            </CFSCRIPT>
            <CFOUTPUT><PRE>
                #m##m##m##m##m##m##m##m##m##m##m##m##m#
                this_MyOffer                                           :: #this_MyOffer#<!--- 
                this_SubCondition                                      :: #this_SubCondition# --->
                this_SellerFeedbackRating_SellerPositiveFeedbackRating :: #this_SellerFeedbackRating_SellerPositiveFeedbackRating#
                this_SellerFeedbackRating_FeedbackCount                :: #this_SellerFeedbackRating_FeedbackCount#
                this_ShippingTime_availabilityType                     :: #this_ShippingTime_availabilityType#
                this_ShippingTime_minimumHours                         :: #this_ShippingTime_minimumHours#
                this_ShippingTime_maximumHours                         :: #this_ShippingTime_maximumHours#
                this_ListingPrice                                      :: #this_ListingPrice#
                this_Shipping                                          :: #this_Shipping#
                this_shipsFrom_country                                 :: #this_shipsFrom_country#
                this_IsFulfilledByAmazon                               :: #this_IsFulfilledByAmazon#
                this_IsBuyBoxWinner                                    :: #this_IsBuyBoxWinner#
                this_IsFeaturedMerchant                                :: #this_IsFeaturedMerchant#
            </CFOUTPUT>

            <CFQUERY DATASOURCE="#application.bhs_inventory1#">
                INSERT INTO tb_pricesAmz(
                    vc_skuAlias,
                    dt2_timeOfferChange,
                    ti_totalOfferCount,
                    ti_nOo_offerCounts,
                    ti_nOo_merchants,
                    ti_nOn_amzs,
                    sm_lowestPrice_listing_merchant,
                    sm_lowestPrice_shipping_merchant,
                    sm_lowestPrice_listing_amz,
                    sm_lowestPrice_shipping_amz,
                    sm_BB_listing,
                    sm_BB_shipping,
                    sm_listPrice,
                    sm_SuggestedLowerPricePlusShipping,
                    ti_BB_eligipleOffers_merchant,
                    ti_BB_eligipleOffers_amz,

                    b_myOffer,
                    si_sFr_sPf,
                    in_sFr_fC,
                    vc_sT_availabilityType,
                    si_minimumHours,
                    si_maximumHours,
                    sm_listingPrice,
                    sm_shipping,
                    vc_shipsFromCountry,
                    b_isFulfilledByAmazon,
                    b_isBuyBoxWinner,
                    b_isFeaturedMerchant

                )VALUES(
                    '#thisSKUalias#',
                    '#thisTimeOfOfferChange#',
                    #thisTotalOfferCount#,
                    #thisNumberOfOffers_OfferCounts#,
                    #this_numberOfOffers_OfferCount_merchants#,
                    #this_numberOfOffers_OfferCount_Amazons#,
                    #this_LowestPrices_LowestPrice_ListingPrice_merchants#,
                    #this_LowestPrices_LowestPrice_Shipping_merchants#,
                    #this_LowestPrices_LowestPrice_ListingPrice_Amazons#,
                    #this_LowestPrices_LowestPrice_Shipping_Amazons#,
                    #this_BuyBoxPrices_ListingPrice#,
                    #this_BuyBoxPrices_Shipping#,
                    #this_ListPrice#,
                    #this_SuggestedLowerPricePlusShipping#,
                    #this_BuyBoxEligibleOffers_OfferCount_merchants#,
                    #this_BuyBoxEligibleOffers_OfferCount_Amazons#,

                    '#this_MyOffer#',
                    #Round(this_SellerFeedbackRating_SellerPositiveFeedbackRating)#,
                    #this_SellerFeedbackRating_FeedbackCount#,
                    '#this_ShippingTime_availabilityType#',
                    #this_ShippingTime_minimumHours#,
                    #this_ShippingTime_maximumHours#,
                    #this_ListingPrice#,
                    #this_Shipping#,
                    '#this_shipsFrom_country#',
                    '#this_IsFulfilledByAmazon#',
                    '#this_IsBuyBoxWinner#',
                    '#this_IsFeaturedMerchant#' 

                )
            </CFQUERY>
            <HR>
        </CFLOOP>
    <CFELSE>
        <!--- do something more here, like log or email --->
        goto next     (status was not "success")
        <CFOUTPUT>
               sku:::#thisXMLreceived_parsed.GetLowestPricedOffersForSKUResponse.GetLowestPricedOffersForSKUResult.XmlAttributes.SKU#
            status:::#thisXMLreceived_parsed.GetLowestPricedOffersForSKUResponse.GetLowestPricedOffersForSKUResult.XmlAttributes.status#
        </CFOUTPUT>
        INSERT sku, status
        <CFQUERY DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_pricesAmz(
                vc_skuAlias,
                sm_listPrice             
            )VALUES(
                '#thisSKUalias#',
                6666.66--just to have a way to find errors
            )
        </CFQUERY>
        <DIV style="background-color:yellow;height:10px"></DIV>
        the following HR is the EOF
        <HR>
    </CFIF>  
<CFELSE>
    "GetLowestPricedOffersForSKUResponse" struct key did not exist in thisXMLreceived_parsed for <CFOUTPUT>#thisSKUalias#</CFOUTPUT> (because it's inactive?)
    INSERT sku, "error"
    <CFQUERY DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_pricesAmz(
            vc_skuAlias,
            sm_listPrice             
        )VALUES(
            '#thisSKUalias#',
            7777.77--just to have a way to find errors
        )
    </CFQUERY>
    <HR style="background-color: purple; height: 10px;">
</CFIF>    