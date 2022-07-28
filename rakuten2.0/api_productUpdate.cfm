<!--- ==========================================================================

   Template:    api_productUpdate.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    5/25/19 4:56A Saturday

Description:    update existing skus
                
      Notes:    from api_bulkCreateOrReplaceInventoryItem.cfm

                later should be adapted to accept 
                Add (POST) as well as 
                Update (PUT)
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_productAdd">
    <INPUT type="submit" name="engage" value="api_productUpdate">
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFSCRIPT>
        if      (FORM.engage EQ "api_productAdd"){
            methodVerb = "POST";
        }else if(FORM.engage EQ "api_productUpdate"){
            methodVerb = "PUT";
        }
        else{
            abort "what verb?";
        }
    </CFSCRIPT>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        SELECT --TOP 200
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
        FROM tb_rakConsoleAdd WHERE base_SKU IN ('B6DOFN4F87','XSJPZRIA31')
        /*in rak live, in tbr***************************************/
        -- WHERE 
        --     EXISTS(
        --         SELECT *
        --         FROM tb_rakLiveMinimal tbl
        --         WHERE tb_rakConsoleAdd.base_SKU = tbl.base_SKU
        --     )
        -- ORDER BY sku   
        /*not in rak live, in tbr***********************************/
        -- WHERE 
        --     NOT EXISTS(
        --         SELECT *
        --         FROM tb_rakLiveMinimal tbl
        --         WHERE tb_rakConsoleAdd.base_SKU = tbl.base_SKU
        --     )
        --         AND quantity > 0         
        -- ORDER BY sku   
    </CFQUERY>
    <CFSET arrayMaxAllowed = 100>
    <CFSET iteratorStart   = 1>
    <CFSET iteratorEnd     = arrayMaxAllowed>

    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">
        <CFSET  newCounterForUpdateLoop = 1><!--- DEP? --->

        <CFSAVECONTENT VARIABLE="var_thisJSON">
            [
            <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                <CFSET startTime = getTickCount()>
                <!--- the only query within the json in json_productAddUpdate.cfm --->
                <CFQUERY NAME="q_imageList" DATASOURCE="#application.bhs_inventory1#">
                    SELECT vc_name 
                    FROM tb_liveImages 
                    WHERE vc_sku = '#vc_sku#' 
                    ORDER BY vc_name ASC
                </CFQUERY>
                <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                <CFINCLUDE TEMPLATE="json_productAddUpdate.cfm">
                <!--- <CFINCLUDE TEMPLATE="productAdd_optAll_noVar_tony.json"> --->
                <!--- <CFINCLUDE TEMPLATE="funnyLittleGnomes.json">  --->
                <!--- <CFINCLUDE TEMPLATE="RequestBody.json"> --->
                <!--- <CFINCLUDE TEMPLATE="delete.json">   --->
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
        <!--- <CFFILE ACTION="write" FILE="C:\temp\456TEST_dynamic.json" OUTPUT="#var_thisJSON#" ADDNEWLINE="no"> --->
        <CFOUTPUT>
            <!--- $<CFDUMP VAR="#var_thisJSON#" EXPAND="yes">$ ---><!--- 
            <TEXTAREA style="width:500">#var_thisJSON#</TEXTAREA><BR> --->
            <BODY style="font-size:10px;font-family:verdana"></BODY>
            did this before http: iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#; last sku: #theLastSKU#  #now()#
        </CFOUTPUT>            
        <CFSET iteratorStart = iteratorStart + arrayMaxAllowed>
        <CFSET iteratorEnd   = iteratorEnd   + arrayMaxAllowed>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api send --->
        <!--- 
        POST  = add
        PUT   = update all
        PATCH = update some --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/products/";
            thisMethodVerb            = "#methodVerb#";
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails
        </CFSCRIPT>
        <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3"
                RESULT = "cfhttp_productPostPut">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->


        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvVVVVVVVVVVVVV 200/202/400? --->
        <CFIF Left(cfhttp_productPostPut.Statuscode,3) EQ "200">
            *200*
        <CFELSEIF Left(cfhttp_productPostPut.Statuscode,3) EQ "202">
            *202*
            <CFSET thisStatusCode     = cfhttp_productPostPut.Statuscode>
            <CFSET thisResult_product = DeserializeJSON(cfhttp_productPostPut.FileContent)>
            <CFSET thisOperationId    = thisResult_product.operationId>
            <!--- now use the operationId to see results ################ api 2--->
            <CFSCRIPT>  
                thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/operations?operationId=";
                thisBaseSKU               = "#thisOperationId#";
                thisMethodVerb            = "GET";
                thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk";
            </CFSCRIPT>
            <CFHTTP URL    ="#thisURI_ohneURLparameters##thisBaseSKU#" 
                    METHOD ="#thisMethodVerb#" timeout="3"
                    RESULT = "cfhttp_productPostPutPutResult">
                <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
                <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            </CFHTTP>
            <!--- now use the operationId to see results ################ api 2--->
            <!--- <CFDUMP VAR="#cfhttp_productPostPutPutResult#" EXPAND="no"> --->
            <CFSET thisResult_operation = DeserializeJSON(cfhttp_productPostPutPutResult.FileContent)>
            <CFSET thisSubmittedCount   = thisResult_operation.operations[1].submittedCount>
            <CFSET thisSuccessCount     = thisResult_operation.operations[1].successCount>
            <CFIF thisSubmittedCount NEQ thisSuccessCount>
                <CFSCRIPT>
                    struct_badSKUs            = thisResult_operation.operations[1].errors.specific;
                    thisstructKeyList         = structKeyList(struct_badSKUs, "','")  ;
                    badSKUs_singleQuotedComma = "'" & thisstructKeyList & "'";
                </CFSCRIPT>
                <CFOUTPUT>
                    <BR>structCount struct_badSKUs: #StructCount(struct_badSKUs)#
                    <STYLE>
                       TABLE{border-collapse: collapse;}
                       TD   {padding:4;font-family:tahoma;font-size:11px;border:1px solid gray}
                       TEXTAREA{font-family:tahoma;font-size:11px;}
                    </STYLE>
                    <TEXTAREA ONCLICK="this.select()" STYLE="width:400;height:15">#badSKUs_singleQuotedComma#</TEXTAREA><BR>
                    <TABLE>
                    <CFLOOP collection="#struct_badSKUs#" item="key">
                        <TR>
                            <TD>
                                #key#</TD>
                            <TD>
                                 #struct_badSKUs[key][1].longMessage#
                                (#struct_badSKUs[key][1].shortMessage#)<BR></TD>
                        </TR>
                    </CFLOOP>
                    </TABLE>
                </CFOUTPUT>
            <CFELSE>
                --thisSubmittedCount equaled successCount--
            </CFIF> 
        <CFELSE>
            <SPAN style=color:red>status code not 200 nor 202</SPAN><BR>
            <TEXTAREA style="width:500"><CFOUTPUT>#var_thisJSON#</CFOUTPUT></TEXTAREA>
            <CFDUMP VAR="#CFHTTP#" EXPAND="yes">
        </CFIF>

        <CFOUTPUT>
            (after http) out of q_iterator recordCount: #q_iterator.RecordCount# #(getTickCount()-startTime)#ms!<BR> 
            <!--- <HR> --->
        </CFOUTPUT>
        <CFFLUSH>
            
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

