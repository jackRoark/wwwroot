<!--- ==========================================================================

   Template:    200_202_400Q.inc
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/28/19 6:24P Wednesday     

Description:    pass in cttp result
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">

<CFOUTPUT>
    did this: iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#; last sku: [commented out cuz it doesn't apply to order api]<!--- #theLastSKU#  ---> #now()#
</CFOUTPUT>
    
<CFSET iteratorStart = iteratorStart + arrayMaxAllowed>
<CFSET iteratorEnd   = iteratorEnd   + arrayMaxAllowed>

<!--- 200/202/400? --->
<CFIF Left(this_cfhttp_result.Statuscode,3) EQ "200">
    <!--- for api_orderSearch.cfm --->
    <CFDUMP VAR="#this_cfhttp_result#" EXPAND="yes">
    *200* (all set)
<CFELSEIF Left(this_cfhttp_result.Statuscode,3) EQ "202">
    *202* (ok, but need to check results)<BR>
    <CFSCRIPT>
        thisResult_product = DeserializeJSON(this_cfhttp_result.FileContent);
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
    <CFDUMP VAR="#this_cfhttp_result#" EXPAND="yes">
</CFIF>
<CFOUTPUT>
    (after http) out of q_iterator recordCount: [removed for api_inventoryUpdate_single.cfm]<!--- #q_iterator.RecordCount# #(getTickCount()-startTime)# --->ms!<BR> 
</CFOUTPUT>
<CFFLUSH>