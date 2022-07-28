<!--- ==========================================================================

   Template:    api_productAddUpdate.cfm 
                (formerly api_productUpdate.cfm 8/23/19 4:03A Friday)
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    5/25/19 4:56A Saturday

Description:    update existing skus
                
      Notes:    from api_bulkCreateOrReplaceInventoryItem.cfm

                later should be adapted to accept 
                Add (POST) as well as 
                Update (PUT)---done
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm">
<CFPARAM NAME="list_operationIDs" TYPE="string" DEFAULT="">

<CFSET counter = 1>

<FORM method="post">
    <CFOUTPUT>
        <INPUT type="submit" name="engage" value="api_productAdd">
        <INPUT type="submit" name="engage" value="api_productUpdate">
        <A HREF="#thisTemplate#">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFSCRIPT>
        if      (FORM.engage EQ "api_productAdd"){
            thisAPI = "productAdd";
        }else if(FORM.engage EQ "api_productUpdate"){
            thisAPI = "productUpdate";
        }
        else{
            abort "what verb?";
        }
    </CFSCRIPT>
    <CFOUTPUT><B style="color:darkgreen">#thisAPI# (#FORM.engage#)</B></CFOUTPUT><BR>
    <CFIF thisAPI EQ "productAdd">
        <!--- add what's in tbr and not yet in tbl --->
        <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
            SELECT 
                vc_sku
                ,sku
                ,base_SKU
                ,name
                ,description_1
                ,price
                ,rakuten_product_category_id
                ,brand
                ,gtin_value
                ,manufacturer
                ,manufacturer_part_number
                ,quantity
                ,weight
            -- FROM tb_rakConsoleAdd_190901 tbrc WHERE vc_sku  IN (
            FROM tb_rakConsoleAdd tbrc WHERE vc_sku  IN (
'7206394'

)
            --in tbrc but not in tbrl and q>0 (NEW)
            -- WHERE NOT EXISTS(
            --     SELECT 1
            --     FROM tb_rakLiveMinimal tbrl
            --     WHERE tbrc.base_SKU = tbrl.base_SKU
            -- )
            -- AND quantity > 0
            -- ORDER BY sku
        </CFQUERY>
    <CFELSEIF thisAPI EQ "productUpdate">
        <!--- udpate what's in tbr and already in tbl --->
        <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
            SELECT --TOP 113
                vc_sku
                ,sku
                ,base_SKU
                ,name
                ,description_1
                ,price
                ,rakuten_product_category_id
                ,brand
                ,gtin_value
                ,manufacturer
                ,manufacturer_part_number
                ,quantity
                ,weight
            FROM tb_rakConsoleAdd
            -- WHERE vc_sku NOT IN (
            --     '8429524',
            --     '1456987',
            --     '1912120'
            -- )
            WHERE vc_sku  IN (
                '7435266'
            )
            /*in rak live, in tbr***************************************/
            AND 
                EXISTS(
                    SELECT 1
                    FROM tb_rakLiveMinimal tbl
                    WHERE tb_rakConsoleAdd.base_SKU = tbl.base_SKU
                )
            ORDER BY sku
        </CFQUERY>
    <CFELSE>
        <CFABORT showerror="wtf?">
    </CFIF>   

    <CFSET arrayMaxAllowed = 100>
    <CFSET iteratorStart   = 1>
    <CFSET iteratorEnd     = arrayMaxAllowed>

    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">
        <CFSET  newCounterForUpdateLoop = 1><!--- DEP? --->

        <CFSAVECONTENT VARIABLE="var_thisJSON">
            [
            <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                <!--- the only query within the json in json_productAddUpdate.cfm --->
                <CFQUERY NAME="q_imageList" DATASOURCE="#application.bhs_inventory1#">
                    SELECT TOP 10 vc_name 
                    FROM tb_liveImages 
                    WHERE vc_sku = '#vc_sku#' 
                    ORDER BY vc_name ASC
                </CFQUERY>
                <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                <CFINCLUDE TEMPLATE="json_productAddUpdate.cfm">
                <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json --->
                <!--- no comma after last one --->
                <CFIF counter NEQ iteratorEnd AND counter NEQ q_iterator.RecordCount>
                    ,
                </CFIF>
                <CFSET counter ++>
                <CFSET newCounterForUpdateLoop ++>
                <CFSET theLastSKU = base_SKU>
            </CFLOOP> 
            ]
        </CFSAVECONTENT>


        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api send --->
        <CFSET this_cfhttp_result = fn_apiRequest(thisAPI, var_thisJSON)>
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->


        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvVVVVVVVVVVVVV 200/202/400? --->
        <!--- pass in this_cfhttp_result from above to this include: --->
        <CFINCLUDE TEMPLATE="200_202_400Q.inc">
        <!--- if above returns a 202, loop below will show success of each items submitted --->
            
    </CFLOOP>


    <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
    add/update done. 
    now check results in operations 
    loop until no longer SUBMITTED nor INPROGRESS --->
    <CFIF Left(this_cfhttp_result.Statuscode,3) EQ "202">
        <CFINCLUDE TEMPLATE="operationIDloop.inc">
    </CFIF>    



<CFELSE>
    nothing submited yet
</CFIF>

