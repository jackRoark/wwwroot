<!--- ==========================================================================

Template:           udf_makeJPGlist.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/25/2004 

Description:        pass in prodGrp_id to get a list of JPG-only products

Notes:              I only want to display jpgs under featured products

                    
                    merchClass as well as prodGroup must be passed in because
                    prodGroups are only unique within merchClass (for
                    function_returnListFromProdGroup) 

                    CURRENTLY INCLUDE EACH FUNCTION IN ITS CORRESTPONDING PAGE
                    WILL END UP DELETING THIS FILE IF TEMPLATE 1 DOESN'T NEED IT
                    
                    DISCONTINUED
                        
=========================================================================== --->
<!---JPGs under an entire merchClass--->
<CFFUNCTION NAME="function_returnListFromMerchClass" ACCESS="public" RETURNTYPE="string"> 
 
    <CFARGUMENT name="arg_merchClass"  type="string" required="Yes">
      
    <CFQUERY NAME="q_productGroupJPGs" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
        SELECT itm_graph_num
        FROM tb_detail
        WHERE merch_cls_code = '#ARGUMENTS.arg_merchClass#'
        AND itm_graph_num LIKE '4_____'
    </CFQUERY>
    
    <CFSET listJPGs = QuotedValueList(q_productGroupJPGs.itm_graph_num, ",")>
    
    <CFRETURN listJPGs> 

</CFFUNCTION>

<!---JPGs for a specific prodGroup under a merchClass--->
<CFFUNCTION NAME="function_returnJPGlistFromProdGroup" ACCESS="public"> 
 
    <CFARGUMENT name="arg_merchClass"  type="string" required="Yes">
    <CFARGUMENT name="arg_productGroup"  type="string" required="Yes">
      
    <CFQUERY NAME="q_productGroupJPGs" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
        SELECT itm_graph_num
        FROM tb_detail
        WHERE merch_cls_code = '#ARGUMENTS.arg_merchClass#'
        AND prod_grp_cod = '#ARGUMENTS.arg_productGroup#'
        AND itm_graph_num LIKE '4_____'
    </CFQUERY>
      
    <CFSET listJPGs = QuotedValueList(q_productGroupJPGs.itm_graph_num, ",")>
    
    <CFRETURN listJPGs> 

</CFFUNCTION>
