<!--- ==========================================================================

   Template:    json_orderItemRefund.cfm
       from:    json_orderConfirmShipping.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    5/05/20 1:19P Tuesday

Description:    

      Notes:    no square brackets on order apis?  

                POSTPONING--SUPPORT IS DOING IT ALREADY
                    
=========================================================================== --->
    <CFSET this_orderNumber    = "0051969-200423-0249430508">
    <CFSET this_orderID        = "????????????????">
    <CFSET this_orderItemId    = "db1bd3ca-c1c2-4430-829d-7f41f8bcb84a">
    <CFSET this_reason         = "RMM_4">
    <CFSET thisNegativeAmount  = -30.24>
    {
        "op": "replace",
        "path": "/orders/us/jejco/<CFOUTPUT>#this_orderNumberORid#/orderitems/refund</CFOUTPUT>",
        "value": {
            "refundReason":"RMM_1",
            "orderDetails": [
                {
                    "orderItemId": "#this_orderItemId#",
                    "priceDiff": thisNegativeAmount
                }
            ]
        }
    }
<!--- 
Order Number: 0051969-200423-0249430508
orderItemId :   db1bd3ca-c1c2-4430-829d-7f41f8bcb84a
orderPackageId  :   5f82d4eb-53e3-4db3-b473-311869032559
30.24
reason RMM_4
 --->