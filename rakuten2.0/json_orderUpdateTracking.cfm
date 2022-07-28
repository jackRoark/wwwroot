<!--- ==========================================================================

   Template:    json_orderUpdateTracking.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    9/07/19 6:50A Saturday

Description:                    
                
      Notes:    no square brackets on order apis? what about this one? this one,
                yes.                          
                    
=========================================================================== --->
<CFOUTPUT>
    {
        "op": "replace",
        "path": "/orders/us/jejco/#thisOrderNumber#/shipping/#thisOrderPackageId#",
        "value": {
            "carrierName": "#thisCarrierName#",
            "trackingNumber": "#thisTrackingNumber#"
        }
    }
</CFOUTPUT>
<!--- 

1Z028AR20372717286
0051969-190824-2143490798
orderPackageId  2830a40e-277b-4a50-99a5-226f4b44cd6e

    {
        "op": "replace",
        "path": "/orders/us/jejco/#thisOrderNumber#/shipping/#thisOrderPackageId#",
        "value": {
            "carrierName": "#thisCarrierName#",
            "trackingNumber": "#thisTrackingNumber#"
        }
    }

[
{
"op": "replace",
"path": "/orders/us/us-test-shop/0018129-180926-
0741078205/shipping/4306dae2-b0c2-4695-990f-fa169a39119d",
"value": {
"carrierName": "DHL",
"trackingNumber": "123456789-1234-1234"
}
}
]--->