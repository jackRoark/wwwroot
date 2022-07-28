<!--- ==========================================================================

   Template:    json_productUpdatePrice.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    9/01/19 3:45A Sunday

Description:    
                
                
      Notes:    

                
                    
=========================================================================== --->
<CFOUTPUT>
    {
        "op": "replace",<!--- 
        "path": "/n45q4dczl/productlistedshops/us/idp-us-eupdm-only/variantsinfos/n45q4dczl/pricing/price", --->
        "path": "/#base_SKU#/productlistedshops/us/jejco/variantsinfos/#base_SKU#/pricing/price",
        "value": #price#
    }    
</CFOUTPUT>