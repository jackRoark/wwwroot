<!--- ==========================================================================

Template:           2.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/23/2004 

Description:        display 6 or 8 items each from a random leftNav without 
                    repeating

Notes:              -get all items in this commGroup that are JPGs
                    -loop through results of master query using a random, unique 
                     merchClass (custom tag) and making sure it's a JPG (function)
                     *no longer doing this, because now queries are indexed 
					
					UPDATE 12/12/10 q_allItemsWithJPGs wasn't getting "getNew"
					jpgs and I couldn't fix the view in ent mgr so I hard 
					coded the query here
                                             
=========================================================================== --->

<!---for creating list of merchIDs with JPGs in this commGroup from which to pick 8 random ones--->
<!---master query--->
<CFQUERY NAME="q_allItemsWithJPGs" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM vw_JPGitemsOnly<!---  WITH (NOEXPAND) --->
    <!---CFQUERYPARAM already used in hardware_supplies.cfm--->
    WHERE comdtygrp_num = '#commGrp_id#'
</CFQUERY>
<!---detail query--->
<CFQUERY NAME="q_merchClassesWithJPGs" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
    SELECT DISTINCT merch_cls_code
    FROM q_allItemsWithJPGs
</CFQUERY>


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
    	<TD COLSPAN="3">
            <CFOUTPUT>
                <SPAN CLASS="header">#thisHeader#</SPAN><BR>
            </CFOUTPUT>
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="25" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
        <CFSET numberOfItemsToDisplay = 8>
        <!--- list of merchClassIDs under this commGrp, that have at least one JPG; (was from leftNav but some merchClasses don't have ANY JPGS), 
        for choosing 8 random merchClasses in CF__PickRandomElementsFromList--->
        <CFSET list_merchClassIDs = ValueList(q_merchClassesWithJPGs.merch_cls_code)>
            
        <!---only used if leftNav has less than numnerOfItemsToDisplay  --->
        <CFIF q_merchClass.RecordCount LT numberOfItemsToDisplay>
            <CFSET list_usedJPGs = " ">
        </CFIF>
        
        <CFLOOP INDEX="i" FROM="1" TO="#numberOfItemsToDisplay#" STEP="1">
            
            <!---1.) get a merchClass randomly; list is from leftNav query--->
            <CF__PickRandomElementsFromList
              LIST="#list_merchClassIDs#"
              HOWMANY="1"
              ALIAS="template2"
              SCOPE="Variable"
              VARIABLE="randomMerchClassID">
            
            <!---if leftNav has less than what I'm displaying (numberOfItemsToDisplay), need to repeat merchClasses, 
            which is done automatically with CF__PickRandomElementsFromList, but I don't 
            want to repeat the JPGs, so keep the used ones in a list. The single quotes 
            need to be cleaned up each time because ListQualify keeps adding them --->
            <CFIF q_merchClass.RecordCount LT numberOfItemsToDisplay>
                <CFSET list_usedJPGs = Replace(list_usedJPGs,"'","","ALL")>
                <CFSET list_usedJPGs = ListQualify(list_usedJPGs,"'",",","ALL")>
            </CFIF>
            
            <!---3.) now I can get recordSet for 8 random, non-repeating merchClasses that are JPGs--->
            <CFQUERY NAME="q_randomItemUnderThisMerchClass" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#" MAXROWS="1">
                SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost
                FROM q_allItemsWithJPGs
                WHERE merch_cls_code = '#randomMerchClassID#'<!--- random, not repeating, from a diminishing subnav list--->
                <!---only used if leftNav has less than numnerOfItemsToDisplay  --->
                <CFIF q_merchClass.RecordCount LT numberOfItemsToDisplay>
                    AND itm_graph_num NOT IN (#PreserveSingleQuotes(list_usedJPGs)#)
                </CFIF>
            </CFQUERY>
            <!---only used if leftNav has less than numnerOfItemsToDisplay  --->
            <CFIF q_merchClass.RecordCount LT numberOfItemsToDisplay>
                <CFSET list_usedJPGs = ListAppend(list_usedJPGs, q_randomItemUnderThisMerchClass.itm_graph_num,",")>
            </CFIF>
                
            <CFOUTPUT QUERY="q_randomItemUnderThisMerchClass" MAXROWS="1">
                <!---these two are not common to both 2 and 3 --->
                <CFSET thisParentGroupDesc = struct_merchClassDescriptions[randomMerchClassID]>
                <CFSET thisParentGroupLink = "?t=3&merchCls_id=" & randomMerchClassID>
                
                <CFINCLUDE TEMPLATE="introItem.inc">
                
            </CFOUTPUT>
            
            
            <CFIF NOT i Mod 2>
               </TR>
               <TR>
            </CFIF>
            
        </CFLOOP><!--- 
    <TR>
    	<TD COLSPAN="3">
            <!---only used if leftNav has less than numnerOfItemsToDisplay  --->
            <CFIF q_merchClass.RecordCount LT numberOfItemsToDisplay>
                <CFOUTPUT>#list_usedJPGs#</CFOUTPUT>
            </CFIF></TD>
    </TR> --->
</TABLE>