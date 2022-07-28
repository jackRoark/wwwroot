<!--- ==========================================================================

   Template:    udf_cfhttpRequest.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/25/19 7:01P Sunday 

Description:    do cfhttp for all rak apis
                returm
                
      Notes:    fn_apiRequest
                fn_apiResponse
                
                arg_api-------------                    thisDirectoryPath------- arg_parameterValue------------------
                productGet           = GET   ${endpoint}/products/               63dl6dlgl
                productAdd           = POST  ${endpoint}/products/               [nothing]
                productUpdate        = PUT   ${endpoint}/products/               [nothing]
                productUpdatePartial = PATCH ${endpoint}/products/               [nothing]
                productDelete        = PATCH ${endpoint}/products/               [nothing]
                inventoryUpdate      = PATCH ${endpoint}/products/inventories/   [nothing]
                operationGet         = GET   ${endpoint}/operations?operationId= 550e8400-e29b-41d4-a716-446655440000
                orderConfirmShipping = PATCH ${endpoint}/orders/
                
                ex:    
                fn_apiRequest("productUpdate", var_thisJSON)
                fn_apiRequest("operationGet",  ""          , FORM.inputName_basesku)

                ex:
                <CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm"> but outside of any loops!
                <CFSET this_cfhttp_result = fn_apiRequest("productGet",  ""      , FORM.inputName_basesku)>
                <CFDUMP VAR="#this_cfhttp_result#" EXPAND="yes">
            
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


<CFFUNCTION name="fn_apiRequest"> 
     
    <CFARGUMENT name="arg_api"            type="string" required="yes" default="">
    <CFARGUMENT name="arg_body"           type="any"    required="no"  default="">
    <CFARGUMENT name="arg_parameterValue" type="string" required="no"  default=""><!--- 
<CFDUMP VAR="#arg_api#" EXPAND="yes">|
<CFDUMP VAR="#arg_body#" EXPAND="yes">|
<CFDUMP VAR="#arg_parameterValue#" EXPAND="yes">|<CFEXIT>         --->
    <CFSCRIPT>  
        switch(ARGUMENTS.arg_api){
            case "productGet":                
                thisMethodVerb     = "GET";
                thisDirectoryPath  = "products/";
            break;
            case "productAdd":                
                thisMethodVerb     = "POST";
                thisDirectoryPath  = "products/";
            break;
            case "productUpdate":                
                thisMethodVerb     = "PUT";
                thisDirectoryPath  = "products/";
            break;
            case "productUpdatePartial":                
                thisMethodVerb     = "PATCH";
                thisDirectoryPath  = "products/";
            break;
            case "productDelete":                
                productDelete     = "DELETE";
                thisDirectoryPath  = "products/";
            break;
            case "inventoryUpdate":                
                thisMethodVerb     = "PATCH";
                thisDirectoryPath  = "products/inventories/";
            break;
            case "operationGet":                
                thisMethodVerb     = "GET";
                thisDirectoryPath  = "operations?operationId=";
            break;
            case "orderConfirmShipping":                
                thisMethodVerb     = "PATCH";
                thisDirectoryPath  = "orders/";
            break;        
            case "orderSearch":                
                thisMethodVerb     = "POST";
                thisDirectoryPath  = "ordersearch";
            break;        
            case "productUpdatePrice":                
                thisMethodVerb     = "PATCH";
                thisDirectoryPath  = "products/";
            break;
            case "orderUpdateTracking":                
                thisMethodVerb     = "PATCH";
                thisDirectoryPath  = "orders/";
            break;
            case "orderItemRefund":                
                thisMethodVerb     = "PATCH";
                thisDirectoryPath  = "orders/";
            break;
            default:
                abort "woah!";
            break;
        }

        endpoint                  = "https://openapi-rms.global.rakuten.com/2.0/";
        thisFinalPath             = endpoint & thisDirectoryPath & ARGUMENTS.arg_parameterValue;
        thisMethodVerb            = "#thisMethodVerb#";
        thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk";
    </CFSCRIPT><!--- 
        <CFDUMP VAR="#thisFinalPath#" EXPAND="yes"><CFEXIT> --->
    <CFHTTP URL    ="#thisFinalPath#" 
            METHOD ="#thisMethodVerb#" timeout="3"
            RESULT = "cfhttp_result">
        <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
        <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
        <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
        <CFHTTPPARAM TYPE="Body"                            VALUE="#ARGUMENTS.arg_body#">
    </CFHTTP>    

        <!--- 
        <CFSET price_minUnits= StructNew()> 
        <CFIF ARGUMENTS.arg_format IS "dontFormat">
            <CFSET price_minUnits.price = cleanFormat(thisPrice)>
        <CFELSE>
            <CFSET price_minUnits.price = DollarFormat(thisPrice)>
        </CFIF> 
        <CFIF OMretail LT OMcost>
            <CFSET price_minUnits.OMretail  = cleanFormat(OMretail_fake)>
        <CFELSE>
            <CFSET price_minUnits.OMretail  = cleanFormat(OMretail)>
        </CFIF>
        <CFSET price_minUnits.minUnits  = minUnits> --->
        
        <CFRETURN cfhttp_result>
        
</CFFUNCTION>
