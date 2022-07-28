<!--- ==========================================================================

   Template:    api_orderSearch.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/31/19 11:34A Saturday

Description:                    
                
      Notes:                    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<STYLE>.t{font-weight: bold;font-size:150%;color:blue;}
       .u{color:Silver;}
</STYLE>
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_cfhttpRequest.cfm">
<CFPARAM NAME="list_operationIDs" TYPE="string" DEFAULT="">
<CFSET counter = 1>

<FORM method="post">
    <CFOUTPUT>
        <INPUT type="submit" name="engage" value="#thisTemplate#">
        <A HREF="#thisTemplate#">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhsOrderInfo1#">
        -- just to be able to only use what's in json
        SELECT 1












    </CFQUERY>
    <CFSET arrayMaxAllowed = 1000>
    <CFSET iteratorStart   = 1>
    <CFSET iteratorEnd     = arrayMaxAllowed>

    <DIV id="200_202_400Q">
    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">
        <CFSET  newCounterForUpdateLoop = 1><!--- DEP? --->

        <CFSAVECONTENT VARIABLE="var_thisJSON"><!--- 
            orderSearch takes an array instead
            [ --->
            <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">
                <CFSET startTime = getTickCount()>
                <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                <CFINCLUDE TEMPLATE="json_orderSearch.cfm">
                <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json --->
                <!--- no comma after last one --->
                <CFIF counter NEQ iteratorEnd AND counter NEQ q_iterator.RecordCount>
                    ,
                </CFIF>
                <CFSET counter ++>
                <CFSET newCounterForUpdateLoop ++><!--- 
                <CFSET theLastSKU = base_SKU> --->
            </CFLOOP> <!--- 
            ] --->
        </CFSAVECONTENT>


        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSET this_cfhttp_result = fn_apiRequest("orderSearch", var_thisJSON)>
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
    nothing submited yet  sdgf
</CFIF>