<!--- ==========================================================================

   Template:    json_inventoryUpdate.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/18/19 9:08A Sunday

Description:    
                
                
      Notes:    if you wanna do a zero, do it in the sql with
                SELECT 0 AS 'quantity'               
                    
=========================================================================== --->
<CFOUTPUT>
    {
        "op": "replace",
        "path": "/#base_SKU#/variants/",
        "value": [
            {
                "sku": "#base_SKU#",
                "inventory": {
                    "quantity": "#quantity#"
                }
            }
        ]
    }<!--- 


{
   "baseSku":"#base_SKU#",
   "variants":[
      {
         "inventory":{
            "quantity":"0"<!--- ,
            "returnQuantityOnCancel":"true" --->
         },
         "sku":"#base_SKU#"
      }
   ]
} --->    
</CFOUTPUT>