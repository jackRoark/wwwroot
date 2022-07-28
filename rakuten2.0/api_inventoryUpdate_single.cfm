<!--- ==========================================================================

   Template:    api_inventoryUpdate_single.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    10/05/19 11:30P Saturday

Description:    zero out a single sku via url parameter for use in 
                quantitiesDiscrepancies.vbs
                
      Notes:    from api_inventoryUpdate.cfm 

                
                
                
=========================================================================== --->
this ZEROS OUT!


<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<STYLE>.t{font-weight: bold;font-size:150%;color:purple;}
       .u{color:Silver;}
</STYLE>
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm">
<CFPARAM NAME="list_operationIDs" TYPE="string" DEFAULT="">
<CFSET counter = 1>


    <CFSET arrayMaxAllowed = 1000>
    <CFSET iteratorStart   = 1>
    <CFSET iteratorEnd     = arrayMaxAllowed>


        <CFSAVECONTENT VARIABLE="var_thisJSON">
            <CFOUTPUT>
            [
    {
        "op": "replace",
        "path": "/#URL.baseSKU#/variants/",
        "value": [
            {
                "sku": "#URL.baseSKU#",
                "inventory": {
                    "quantity": 0
                }
            }
        ]
    }
            ]
            </CFOUTPUT>
        </CFSAVECONTENT>


        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSET this_cfhttp_result = fn_apiRequest("inventoryUpdate", var_thisJSON)>
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->

        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv 200/202/400? --->
        <!--- pass in this_cfhttp_result from above to this include: --->
        <CFINCLUDE TEMPLATE="200_202_400Q.inc">
        <!--- if above returns a 202, loop below will show success of each items submitted ^^^^^^^^^^^^^^^^^^^^^^^^ --->


    <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
    add/update done. 
    now check results in operations 
    loop until no longer SUBMITTED nor INPROGRESS --->
    <CFIF Left(this_cfhttp_result.Statuscode,3) EQ "202">
        <CFINCLUDE TEMPLATE="operationIDloop.inc">
    </CFIF> 
