<!--- ==========================================================================

   Template:    api_productUpdatePrice.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak 2.0
       Date:    9/01/19 3:43A Sunday 

Description:    PRICE udpates
                
      Notes:    from api_inventoryUpdate
                    
=========================================================================== --->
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

<FORM method="post">
    <CFOUTPUT>
        <INPUT type="submit" name="engage" value="#thisTemplate#" ID="button">
        <A HREF="#thisTemplate#">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>

<CFIF IsDefined("FORM.engage")>
    <DIV ID="step1">
        1.) please wait 4:44 minutes for "<SPAN CLASS="t">()</SPAN>" to appear below <SPAN class="u">(<CFOUTPUT>#Now()#</CFOUTPUT>)</SPAN><BR>
        <CFFLUSH>
        <CFSTOREDPROC procedure="storedProcedure_price_rak" datasource="#application.bhs_inventory1#" returnCode = "yes"><!--- 
            doesn't get created cuz no results I guess
            <CFPROCRESULT name="results_cfstoredproc"> --->
        </CFSTOREDPROC>
        <CFOUTPUT>
            <SPAN class="t">#cfstoredproc.statusCode#</SPAN>
            <CFSET ExecutionTime_inMinutes = cfstoredproc.ExecutionTime/1000/60>
            <SPAN class="u">#ExecutionTime_inMinutes# (#Now()#)</SPAN><BR>
        </CFOUTPUT>
    </DIV><BR>
    <DIV ID="step2">
        2.) now wait 5 mins until you see "TASK COMPLETED" at the bottom of the page
    </DIV><BR>
    <SCRIPT>
        document.getElementById("step1").style.color = 'Silver';
        document.getElementById("button").disabled = true;
    </SCRIPT>
    <CFFLUSH>

    <CFQUERY NAME="u_priceOverridges" DATASOURCE="#application.bhs_inventory1#">
        UDPATE tb_rakConsoleAdd SET price = 403.22 WHERE base_SKU = 'HA2RT5HB25'
        UDPATE tb_rakConsoleAdd SET price = 572.72 WHERE base_SKU = 'HA2RT5HB18'
        UDPATE tb_rakConsoleAdd SET price = 844.55 WHERE base_SKU = 'HA2RT5HB01'
        UDPATE tb_rakConsoleAdd SET price = 109.22 WHERE base_SKU = 'HAZQ2BPB84'
        UDPATE tb_rakConsoleAdd SET price = 86.55  WHERE base_SKU = 'B6RLFAO572' --sky
        UDPATE tb_rakConsoleAdd SET price = 86.55  WHERE base_SKU = 'B6RLGAYH02' --pink (fresh)
        UDPATE tb_rakConsoleAdd SET price = 86.55  WHERE base_SKU = 'B6RLGA2B21' --original
        UDPATE tb_rakConsoleAdd SET price = 86.55  WHERE base_SKU = 'B6RLGAYH71' --aloha
        UDPATE tb_rakConsoleAdd SET price = 688.22 WHERE base_SKU = 'GAO4UUHH50'
    </CFQUERY>

    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        --left join for all that's in tbl
        SELECT --TOP 1
            tbl.base_SKU AS base_SKU, tbr.price AS price
        FROM
            tb_rakLiveMinimal tbl
        LEFT JOIN
            tb_rakConsoleAdd tbr
        ON  
            tbl.base_SKU = tbr.base_SKU
        ORDER BY
            tbl.quantity DESC
    </CFQUERY>
    <CFSET arrayMaxAllowed = 100>
    <CFSET iteratorStart   = 1>
    <CFSET iteratorEnd     = arrayMaxAllowed>

    <DIV id="200_202_400Q">
    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">
        <CFSET  newCounterForUpdateLoop = 1><!--- DEP? --->

        <CFSAVECONTENT VARIABLE="var_thisJSON">
            [
            <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                <CFSET startTime = getTickCount()>
                <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                <CFINCLUDE TEMPLATE="json_productUpdatePrice.cfm">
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


        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSET this_cfhttp_result = fn_apiRequest("productUpdatePrice", var_thisJSON)>
        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->

        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv 200/202/400? --->
        <!--- pass in this_cfhttp_result from above to this include: --->
        <CFINCLUDE TEMPLATE="200_202_400Q.inc">
        <!--- if above returns a 202, loop below will show success of each items submitted ^^^^^^^^^^^^^^^^^^^^^^^^ --->
            
    </CFLOOP>
    </DIV>
    <SCRIPT>
        document.getElementById("step2"       ).style.color = 'Silver';
        document.getElementById("200_202_400Q").style.color = 'Silver';
    </SCRIPT>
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