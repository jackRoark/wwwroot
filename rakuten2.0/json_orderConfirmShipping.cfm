<!--- ==========================================================================

   Template:    json_orderConfirmShipping.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/31/19 11:23A Saturday

Description:                    
                
      Notes:    no square brackets on order apis?                          
                    
=========================================================================== --->
<!--- <CFOUTPUT>
    { 
        "op": "replace",
        "path": "/orders/us/jejco/#thisOrderNumber#/shipping/#thisOrderPackageId#",
        "value": {
            "carrierName": "#thisCarrierName#",
            "trackingNumber": "#thisTrackingNumber#",
            "shippingStatus": "Shipped"
        }
    }
</CFOUTPUT> --->
    <CFSET fedex   = "FedEx">
    <CFSET usps    = "USPS">
    <!---  seems to have a 50-character limit --->
    <CFSET xpo     = "https://track.xpoweb.com/ltl-shipment/615216243">
    <CFSET gso     = "https://www.gso.com/tracking">
    <CFSET speedy  = "http://speedeedelivery.com/track-a-shipment">
    <CFSET old     = "https://www.odfl.com/Trace/standard.faces">
    <CFSET landair = "http://mylandair.com/tools">

    
    <CFSET this_orderNumber    = "0051969-200907-0504181749">
    <CFSET this_orderPackageId = "3da732bc-b5d5-4520-a5a3-364f0243214f">
    <CFSET this_trackingNumber = "968750000012299">
    <CFSET this_carrierName    = gso>




    {
        "op": "replace",
        "path": "<CFOUTPUT>/orders/us/jejco/#this_orderNumber#/shipping/#this_orderPackageId#</CFOUTPUT>",
        <!--- "path": "/orders/us/jejco/#thisOrderNumber#/shipping/#thisOrderPackageId#", --->
                 <!--- /orders/{marketplaceIdentifier}/{shopUrl}/{orderNumber}/shipping/{orderPackageId} --->
        "value": {
            "carrierName":    "<CFOUTPUT>#this_carrierName#</CFOUTPUT>",
            "trackingNumber": "<CFOUTPUT>#this_trackingNumber#</CFOUTPUT>",
            "shippingStatus": "Shipped"
        }
    }