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
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>
<CFSET list_operationIDs = "">

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_productAdd">
    <INPUT type="submit" name="engage" value="api_productUpdate">
    <A HREF="https://casequantitydiscount.com/rakuten2.0/api_productAddUpdate.cfm">start</A>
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
    <CFOUTPUT><B style="color:darkgreen">#methodVerb# (#FORM.engage#)</B></CFOUTPUT><BR>
    <CFIF methodVerb EQ "POST">
        <!--- add what's in tbr and not yet in tbl --->
        <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 5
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
            /*not in rak live, in tbr***********************************/
            WHERE 
                NOT EXISTS(
                    SELECT *
                    FROM tb_rakLiveMinimal tbl
                    WHERE tb_rakConsoleAdd.base_SKU = tbl.base_SKU
                )
                    AND quantity > 0  AND base_SKU = 'B6KIR1YJ81'       
            ORDER BY sku
        </CFQUERY>
    <CFELSEIF methodVerb EQ "PUT">
        <!--- udpate what's in tbr and already in tbl --->
        <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 5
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
            /*in rak live, in tbr***************************************/
            WHERE 
                EXISTS(
                    SELECT *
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
                <CFSET startTime = getTickCount()>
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
        </CFSAVECONTENT><!--- 
        <CFFILE ACTION="write" FILE="C:\temp\456TEST_dynamic.json" OUTPUT="#var_thisJSON#" ADDNEWLINE="no"> --->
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
            *200* (all set)
        <CFELSEIF Left(cfhttp_productPostPut.Statuscode,3) EQ "202">
            *202* (ok, but need to check results)<BR>
            <CFSCRIPT>
                thisResult_product = DeserializeJSON(cfhttp_productPostPut.FileContent);
                thisOperationId    = thisResult_product.operationId;
                thisOperationStatus= thisResult_product.operationStatus;
            </CFSCRIPT>
            <CFOUTPUT>
                #thisOperationId#'s status = #thisOperationStatus#, adding to list for later<BR>
            </CFOUTPUT> 
            <CFSET list_operationIDs = ListAppend(list_operationIDs, thisOperationId, "|")>
        <CFELSE>
            *400?/500?*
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






















<!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
add/update done. 
now check results in operations 
loop until no longer SUBMITTED nor INPROGRESS --->

<CFLOOP LIST="#list_operationIDs#" INDEX="index_thisOperationId" DELIMITERS="|">

    <CFSCRIPT>  
        thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/operations?operationId=";
        thisBaseSKU               = "#index_thisOperationId#";
        thisMethodVerb            = "GET";
        thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk";
    </CFSCRIPT>
    <CFHTTP URL    ="#thisURI_ohneURLparameters##thisBaseSKU#" 
            METHOD ="#thisMethodVerb#" timeout="3"
            RESULT = "cfhttp_productPostPutPutResult">
        <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
        <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
    </CFHTTP>
    <CFSCRIPT>
        thisResult_operation = DeserializeJSON(cfhttp_productPostPutPutResult.FileContent);
        thisOperationStatus  = thisResult_operation.operations[1].operationStatus;
    </CFSCRIPT>


    <CFLOOP CONDITION="thisOperationStatus EQ 'SUBMITTED' OR thisOperationStatus EQ 'INPROGRESS'">
        waiting 10 seconds because operation status is: <CFOUTPUT>#thisOperationStatus# 
        on #index_thisOperationId# #Now()#<BR></CFOUTPUT>
        <CFFLUSH>
        <CFSCRIPT>sleep(10000);</CFSCRIPT>
        <!--- now try again --->
        <CFHTTP URL    ="#thisURI_ohneURLparameters##thisBaseSKU#" 
                METHOD ="#thisMethodVerb#" timeout="3"
                RESULT = "cfhttp_productPostPutPutResult">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
        </CFHTTP>
        <CFSCRIPT>
            thisResult_operation = DeserializeJSON(cfhttp_productPostPutPutResult.FileContent);
            thisOperationStatus  = thisResult_operation.operations[1].operationStatus;
        </CFSCRIPT>
    </CFLOOP>

    <CFSCRIPT>
        thisSubmittedCount   = thisResult_operation.operations[1].submittedCount;
        thisSuccessCount     = thisResult_operation.operations[1].successCount; 
        struct_badSKUs            = thisResult_operation.operations[1].errors.specific;
        thisstructKeyList         = structKeyList(struct_badSKUs, "','")  ;
        badSKUs_singleQuotedComma = "'" & thisstructKeyList & "'";
    </CFSCRIPT>
    <CFIF thisSubmittedCount NEQ thisSuccessCount>
        <CFOUTPUT>
            <BR>#thisOperationStatus# --structCount struct_badSKUs: #StructCount(struct_badSKUs)#<BR>
            #thisOperationStatus#: #thisSuccessCount#/#thisSubmittedCount# were good<BR>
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
        <CFOUTPUT>#thisOperationStatus#: #thisSuccessCount#/#thisSubmittedCount# were good<BR></CFOUTPUT>
    </CFIF>    







</CFLOOP>