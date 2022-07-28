<!--- ==========================================================================

   Template:    api_productDelete.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/17/19 8:02P Saturday

Description:    update existing skus
                
      Notes:    

                
                
                
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_productDelete">
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        -- SELECT TOP 1
        --     tbl.base_SKU,   tbl.name,   tbl.price   ,   tbl.quantity
        -- FROM
        --     tb_rakLiveMinimal tbl
        -- WHERE 
        --     tbl.quantity = 0
            -- And
             -- base_SKU = 'HASNTF4G83'
        SELECT 'FAMQO5ZJ38' AS base_SKU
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
                <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                <CFINCLUDE TEMPLATE="json_productDelete.cfm">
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
            did this: iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#; last sku: #theLastSKU#  #now()#<BR>
        </CFOUTPUT>
            
        <CFSET iteratorStart = iteratorStart + arrayMaxAllowed>
        <CFSET iteratorEnd   = iteratorEnd   + arrayMaxAllowed>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api ---><!--- 
        POST  = add
        PUT   = update all
        PATCH = update some --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/products";
            thisMethodVerb            = "DELETE";
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails
        </CFSCRIPT>
        <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
        </CFHTTP>
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->
        <!--- <CFIF Left(CFHTTP.Statuscode,2) NEQ "20"><!--- 200, 202 ---> --->
            <TEXTAREA style="width:500"><CFOUTPUT>#var_thisJSON#</CFOUTPUT></TEXTAREA><BR> 
            <CFDUMP VAR="#CFHTTP#" EXPAND="yes">
        <!--- </CFIF>     --->

        <CFOUTPUT>
            out of q_iterator recordCount: #q_iterator.RecordCount# #(getTickCount()-startTime)#ms!
            <!--- <HR> --->
        </CFOUTPUT>
        <CFFLUSH>
            
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

