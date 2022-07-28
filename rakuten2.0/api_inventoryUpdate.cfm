<!--- ==========================================================================

   Template:    api_inventoryUpdate.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/18/19 9:10A Sunday

Description:    daily inventory update from DT
                
      Notes:    the api documentation shows two different ways of doing this
                different endpoint!                

                daily inventory update from DT
                    1. run daily_quantity.sql to
                        a. drop/create tb_rakLiveMinimal_tempQTYs from
                            i. tb_rakLiveMinimal (from previous step: 'RAK 3, dropCreate_tb_rakLiveMinimal.cfm'
                            ii. tb_rakConsoleAdd
                        b. update tb_rakLiveMinimal_tempQTYs from
                            i. tb_rakLiveMinimal_tempQTYs
                            ii. tb_rakutenTitle
                            iii. tb_detail4
                    2. post json_inventoryUpdate created from
                        a. tb_rakLiveMinimal_tempQTYs
                
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<STYLE>.t{font-weight: bold;font-size:110%;color:purple;padding:20;}
       .u{color:Silver;}
       .houston{background-color:yellow;color:red;font-size:17px;font-family: verdana;padding:50;font-weight: bold}
</STYLE>
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm">
<CFPARAM NAME="list_operationIDs" TYPE="string" DEFAULT="">
<CFSET counter = 1>

<FORM method="post">
    <CFOUTPUT>
        <INPUT type="submit" name="engage" value="#thisTemplate#" ID="button">
        <A HREF="#thisTemplate#" class="u">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>

<CFIF IsDefined("FORM.engage")>
    <DIV ID="step1">
        1.) a.) Wait 25 seconds for step <B>1.) b.)</B> to appear below <SPAN class="u">(<CFOUTPUT>#Now()#</CFOUTPUT>)</SPAN><BR><BR>
        <CFFLUSH><!---
        <CFSTOREDPROC procedure="storedProcedure_quantity" datasource="#application.bhs_inventory1#" returnCode = "yes">
        </CFSTOREDPROC> --->

        <CFQUERY NAME="q_dailyQuantity" DATASOURCE="#application.bhs_inventory1#" result="thisResult">
            <CFINCLUDE TEMPLATE="daily_quantity.sql">
        </CFQUERY>
        1.) b.) IM Tony purple message below: 
        <CFQUERY NAME="q_countGTzero" DATASOURCE="#application.bhs_inventory1#">
            SELECT 
                COUNT(*) AS GTzero
            FROM
                tb_rakLiveMinimal_tempQTYs 
            WHERE
                quantity > 0
        </CFQUERY>
        <CFIF q_countGTzero.GTzero EQ 0>
            <DIV class="houston">
                ABORT!  TELL TONY IMMEDIATELY!  HOUSTON, WE HAVE A PROBLEM!
            </DIV>   
            <CFEXIT> 
        </CFIF> 
        <CFOUTPUT> 
            <DIV class="t">
                daily_quantity.sql was run. <BR>
                thisResult.RecordCount:   #thisResult.RecordCount#; <BR>
                thisResult.ExecutionTime: #thisResult.ExecutionTime#<BR>
                GTzero: #q_countGTzero.GTzero#<BR>
                <CFSET zeroes = thisResult.RecordCount - q_countGTzero.GTzero>
                zeroes: #zeroes#
            </DIV><BR><BR>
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


<!--- 
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
COPY THIS FILE AND BELOW FILES TO EC2C (18.212.84.157) AFTER EVERY EDIT!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 --->

    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        /*
            --left join for all that's in tbl
            SELECT --TOP 10
                tbl.base_SKU AS base_SKU, tbr.quantity AS quantity
            FROM
                tb_rakLiveMinimal tbl
            LEFT JOIN
                tb_rakConsoleAdd tbr
            ON  
                tbl.base_SKU = tbr.base_SKU
          --WHERE 
          --    tbr.quantity > 0
            ORDER BY
                tbl.quantity DESC
        */
        /*
            SELECT 
                vc_sku, base_sku, 0 AS quantity
            FROM 
                tb_rakConsoleAdd
            WHERE
                vc_sku IN (
                    SELECT vc_sku
                    FROM [dbo].[tb_notAvailableOtherRSCs]
                    WHERE b_available = 0   
                ) 
        */           

        SELECT 
            base_SKU, quantity
        FROM 
            tb_rakLiveMinimal_tempQTYs
    </CFQUERY>
    <CFSET arrayMaxAllowed = 1000>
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
                <CFINCLUDE TEMPLATE="json_inventoryUpdate.cfm">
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
        <CFSET this_cfhttp_result = fn_apiRequest("inventoryUpdate", var_thisJSON)>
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