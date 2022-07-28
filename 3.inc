<!--- ==========================================================================

Template:           3.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/23/2004 

Description:        

Notes:              see 2.inc for additional comments in code
                    
                    UPDATE 12/12/10 q_allItemsWithJPGsInThisMerchClass wasn't 
					getting "getNew" jpgs so fixed view in ent mgr. Also, 
					originally was using
					itm_graph_num as unique identifier for images, since back
					then getNew didn't exist, so replaced with sku everywhere.
					(so list_usedImageNumbers should be renamed to 
					list_usedImageSKUs)
					
					do we need "AND itm_graph_num NOT LIKE '4_____'" in
					subsequent queries? Added "AND itm_graph_num NOT LIKE 'getNew'"
					just in case
                        
=========================================================================== --->
<CFSET showMyDebug=false>

<!---Master Query - first get all the items in this merchClass that are JPGs
then, in detail query, distinct list of prodGroups to use for randomizer --->
<CFQUERY NAME="q_allItemsWithJPGsInThisMerchClass" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT *
    FROM vw_JPGitemsOnly <!--- WITH (NOEXPAND) --->
    WHERE merch_cls_code = '#merchCls_id#'
</CFQUERY>
<!---Detail Query--->
<CFQUERY NAME="q_distinctProdGroupsInThisMerchClass" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
    SELECT DISTINCT prod_grp_cod
    FROM q_allItemsWithJPGsInThisMerchClass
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
        
        <!--- list for randomizer
        for choosing 8 random prodClasses, that we already know have JPGs--->
        <CFSET list_prodGroupID = ValueList(q_distinctProdGroupsInThisMerchClass.prod_grp_cod, ",")>
        <!---if not enough prodGroups to fill page, use complete list (will then include prodGroups without JPGs) --->
        <CFIF ListLen(list_prodGroupID) LT numberOfItemsToDisplay>        
            <!---list is now ALL leftNav prodGroups--->
            <CFSET list_prodGroupID = ValueList(q_productGroups.prodGrp_id, ",")>
        </CFIF>
        
        <!---set here for use in any of the 3 loops to keep track of imageNumbers used to not repeat them (usually if leftNav has less than numnerOfItemsToDisplay) --->
        <CFSET list_usedImageNumbers = " ">
        
        <!---loop 1 -------------------------------------------------------------------------------------------------------------------------------------------->
        <CFLOOP INDEX="i" FROM="1" TO="#numberOfItemsToDisplay#" STEP="1">
        
            <CF__PickRandomElementsFromList
                LIST="#list_prodGroupID#"
                HOWMANY="1"
                ALIAS="template3"
                SCOPE="Variable"
                VARIABLE="randomProdGroupID">

            <!---only used if leftNav has less than numnerOfItemsToDisplay; IOW, prodGroups will now start to repeat in randomizer, so don't repeat the items 
            list needs fixing before being used by query---><!---
            <CFDUMP VAR="#list_usedImageNumbers#"><BR>--->
            <CFSET list_usedImageNumbers = Replace(list_usedImageNumbers,"'","","ALL")><!---
            <CFDUMP VAR="#list_usedImageNumbers#"><BR>--->
            <CFSET list_usedImageNumbers = ListQualify(list_usedImageNumbers,"'",",","ALL")><!---
            <CFDUMP VAR="#list_usedImageNumbers#"><HR>--->
                      
            <CFQUERY NAME="q_randomItemUnderThisprodGroup" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost
                FROM q_allItemsWithJPGsInThisMerchClass
                WHERE prod_grp_cod = '#randomProdGroupID#'
                AND stk_num NOT IN (#PreserveSingleQuotes(list_usedImageNumbers)#)
            </CFQUERY>  
                        
            <!---if an image was used from the above query, add it to the list--->
            <CFIF q_randomItemUnderThisprodGroup.RecordCount>
                <CFSET list_usedImageNumbers = ListAppend(list_usedImageNumbers, q_randomItemUnderThisprodGroup.stk_num,",")>
            </CFIF>
                   
            <CFSET temp = "eins">
            
                        <!---special: sometimes, although there are enough JPGs in the merchClass, there may not be enough in the specific prodGroup when prodGroups need to repeat, so use a GIF but not a missing jpg;
                        IOW, all JPGs where used up in this prodGroup, so start using GIFs.  
                        2.) Also happens if a prodGroup has no JPGs (when not enough prodGroups to fill page and complete list is used 
                        3.) Also if JPG is not present --->
                                
                        <!---use this function here each time to see if image exists--->
                        <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_randomItemUnderThisprodGroup.stk_num,q_randomItemUnderThisprodGroup.itm_graph_num,"100","100")>
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) in #temp#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
used: #list_usedImageNumbers#<BR>
</CFOUTPUT><BR>
</CFIF>
                        
                        <!---loop 2 ---------------------------------------------------------------------------------------------------------------------------->
                        <!---going to try to get a JPG again because may have gotten here because of missing JPG; max times looped is number of JPGs for this prodgroup--->  
                        <!---get number of JPGs for max loops--->
                        <CFQUERY NAME="q_numberOfJPGsInThisProdGroup" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                            SELECT itm_graph_num
                            FROM q_allItemsWithJPGsInThisMerchClass
                            WHERE prod_grp_cod = '#randomProdGroupID#'                   
                        </CFQUERY>
                        <CFIF showMyDebug>
                            <CFOUTPUT>#i#) (((#q_numberOfJPGsInThisProdGroup.RecordCount#)))</CFOUTPUT><BR>
                        </CFIF>
                        <CFSET keepGoing = true>
                        <CFLOOP CONDITION="(rv_newWidthOrHeight.newHeight IS 'none') AND (keepGoing IS true)">
                            <CFSET temp = "zwei">      
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) in #temp# numberOfJPGsInThisProdGroup: #q_numberOfJPGsInThisProdGroup.RecordCount#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
</CFOUTPUT><BR>
</CFIF>
                            <!---list needs fixing before being used by query--->
                            <CFSET list_usedImageNumbers = Replace(list_usedImageNumbers,"'","","ALL")>
                            <CFSET list_usedImageNumbers = ListQualify(list_usedImageNumbers,"'",",","ALL")>                  
                            <CFQUERY NAME="q_randomItemUnderThisprodGroup" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                                SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost
                                FROM q_allItemsWithJPGsInThisMerchClass
                                WHERE prod_grp_cod = '#randomProdGroupID#'
                                AND itm_graph_num NOT IN (#PreserveSingleQuotes(list_usedImageNumbers)#)
                            </CFQUERY>
                            <!---if an image was used from the above query (or if a non-existent one was returned), add it to the list--->
                            <CFIF q_randomItemUnderThisprodGroup.RecordCount>
                                <CFSET list_usedImageNumbers = ListAppend(list_usedImageNumbers, q_randomItemUnderThisprodGroup.stk_num,",")>
                            <CFELSE>
                                <!---move on, there's nothing left--->    
                                <CFSET keepGoing = false>
                            </CFIF>
                            <!---use this function here each time to see if image exists--->
                            <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_randomItemUnderThisprodGroup.stk_num,q_randomItemUnderThisprodGroup.itm_graph_num,"100","100")>
                            
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) out #temp# numberOfJPGsInThisProdGroup: #q_numberOfJPGsInThisProdGroup.RecordCount#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
</CFOUTPUT><BR>
</CFIF>
                        </CFLOOP>
            
                        <!---loop 3 ------------------------------------------------------------------------------------------------------------>
                        <!---at this point ran out of jpgs or there weren't any to start with.  loop through number of GIFs in this prodGroup --->
                        <!---get number of GIFs for max loops--->
                       <CFQUERY NAME="q_numberOfGIFsInThisProdGroup" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                            SELECT itm_graph_num
                            FROM tb_detail
                            WHERE merch_cls_code = '#merchCls_id#'
                            AND prod_grp_cod = '#randomProdGroupID#'
                            AND itm_graph_num NOT LIKE '4_____'
                            AND itm_graph_num <> 'getNew'                          
                        </CFQUERY>
                        <CFSET keepGoing = true>
                        <CFLOOP CONDITION="(rv_newWidthOrHeight.newHeight IS 'none') AND (keepGoing IS true)">
                            <CFSET temp = "drei"> 
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) in #temp# numberOfGIFsInThisProdGroup: #q_numberOfGIFsInThisProdGroup.RecordCount#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
</CFOUTPUT><BR>
</CFIF>
                            <CFSET list_usedImageNumbers = Replace(list_usedImageNumbers,"'","","ALL")>
                            <CFSET list_usedImageNumbers = ListQualify(list_usedImageNumbers,"'",",","ALL")>
                            <CFQUERY NAME="q_randomItemUnderThisprodGroup" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                                SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, prod_grp_cod, each_cost
                                FROM tb_detail
                                WHERE merch_cls_code = '#merchCls_id#'
                                AND prod_grp_cod = '#randomProdGroupID#' 
                                AND itm_graph_num NOT LIKE '4_____'
								AND itm_graph_num <> 'getNew'
                                AND stk_num NOT IN (#PreserveSingleQuotes(list_usedImageNumbers)#)                                            
                            </CFQUERY>
                            <!---if an image was used from the above query (or if a non-existent one was returned), add it to the list--->
                                <!---now must also consider getNews, if getNew, use accNumber---><!---
                                <CFIF q_randomItemUnderThisprodGroup.itm_graph_num EQ "getNew">
                                    <CFSET q_randomItemUnderThisprodGroup.itm_graph_num = q_randomItemUnderThisprodGroup.stk_num>
                                    HERE 1 <CFDUMP VAR="#q_randomItemUnderThisprodGroup.itm_graph_num#">
                                </CFIF>--->
                            <CFIF q_randomItemUnderThisprodGroup.RecordCount>
                                <CFSET list_usedImageNumbers = ListAppend(list_usedImageNumbers, q_randomItemUnderThisprodGroup.stk_num,",")>
                            <CFELSE>
                                <!---move on, there's nothing left--->    
                                <CFSET keepGoing = false>
                            </CFIF>
                            
                            <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_randomItemUnderThisprodGroup.stk_num,q_randomItemUnderThisprodGroup.stk_num,"100","100")>
                            
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) out #temp# numberOfGIFsInThisProdGroup: #q_numberOfGIFsInThisProdGroup.RecordCount#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.stk_num#<BR>
used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
</CFOUTPUT><BR>
</CFIF>
                        </CFLOOP>
                        
                        <!---loop 4 ------------------------------------------------------------------------------------------------------------>
                        <!---at this point need to change the prodGroup number, try each prodGroup only once, --->
                        <CFSET counter4 = 1>
                        <CFLOOP CONDITION="(rv_newWidthOrHeight.newHeight IS 'none') AND (counter4 LTE q_distinctProdGroupsInThisMerchClass.RecordCount)">
                            <CFSET temp = "fier"> 
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) in #temp#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.stk_num#<BR>
used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
</CFOUTPUT><BR>
</CFIF>
                            <CF__PickRandomElementsFromList
                                LIST="#list_prodGroupID#"
                                HOWMANY="1"
                                ALIAS="template3"
                                SCOPE="Variable"
                                VARIABLE="randomProdGroupID">
                                
                                
                                
                                
                                
                                                                                                                                <!---loop 2 ---------------------------------------------------------------------------------------------------------------------------->
                                                                                                                                <!---going to try to get a JPG again because may have gotten here because of missing JPG; max times looped is number of JPGs for this prodgroup--->  
                                                                                                                                <!---get number of JPGs for max loops--->
                                                                                                                                <CFQUERY NAME="q_numberOfJPGsInThisProdGroup" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                                                                                                                                    SELECT itm_graph_num
                                                                                                                                    FROM q_allItemsWithJPGsInThisMerchClass
                                                                                                                                    WHERE prod_grp_cod = '#randomProdGroupID#'                   
                                                                                                                                </CFQUERY>
                                                                                                                                <CFIF showMyDebug>
                                                                                                                                    <CFOUTPUT>#i#) (((#q_numberOfJPGsInThisProdGroup.RecordCount#)))</CFOUTPUT><BR>
                                                                                                                                </CFIF>
                                                                                                                                <CFSET keepGoing = true>
                                                                                                                                <CFLOOP CONDITION="(rv_newWidthOrHeight.newHeight IS 'none') AND (keepGoing IS true)">
                                                                                                                                    <CFSET temp = "zwei">      
                                                                                                        <CFIF showMyDebug>
                                                                                                        <CFOUTPUT>
                                                                                                        #i#) in #temp# numberOfJPGsInThisProdGroup: #q_numberOfJPGsInThisProdGroup.RecordCount#<BR>
                                                                                                        q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
                                                                                                        image present?: #rv_newWidthOrHeight.newHeight#<BR>
                                                                                                        image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
                                                                                                        used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
                                                                                                        </CFOUTPUT><BR>
                                                                                                        </CFIF>
                                                                                                                                    <!---list needs fixing before being used by query--->
                                                                                                                                    <CFSET list_usedImageNumbers = Replace(list_usedImageNumbers,"'","","ALL")>
                                                                                                                                    <CFSET list_usedImageNumbers = ListQualify(list_usedImageNumbers,"'",",","ALL")>                  
                                                                                                                                    <CFQUERY NAME="q_randomItemUnderThisprodGroup" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                                                                                                                                        SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost
                                                                                                                                        FROM q_allItemsWithJPGsInThisMerchClass
                                                                                                                                        WHERE prod_grp_cod = '#randomProdGroupID#'
                                                                                                                                        AND stk_num NOT IN (#PreserveSingleQuotes(list_usedImageNumbers)#)
                                                                                                                                    </CFQUERY>
                                                                                                                                    <!---if an image was used from the above query (or if a non-existent one was returned), add it to the list--->
                                                                                                                                    <CFIF q_randomItemUnderThisprodGroup.RecordCount>
                                                                                                                                        <CFSET list_usedImageNumbers = ListAppend(list_usedImageNumbers, q_randomItemUnderThisprodGroup.stk_num,",")>
                                                                                                                                    <CFELSE>
                                                                                                                                        <!---move on, there's nothing left--->    
                                                                                                                                        <CFSET keepGoing = false>
                                                                                                                                    </CFIF>
                                                                                                                                    <!---use this function here each time to see if image exists--->
                                                                                                                                    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_randomItemUnderThisprodGroup.stk_num,q_randomItemUnderThisprodGroup.itm_graph_num,"100","100")>
                                                                                                                     
                                                                                                        <CFIF showMyDebug>                   
                                                                                                        <CFOUTPUT>
                                                                                                        #i#) out #temp# numberOfJPGsInThisProdGroup: #q_numberOfJPGsInThisProdGroup.RecordCount#<BR>
                                                                                                        q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
                                                                                                        image present?: #rv_newWidthOrHeight.newHeight#<BR>
                                                                                                        image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
                                                                                                        used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
                                                                                                        </CFOUTPUT><BR>
                                                                                                        </CFIF>
                                                                                                                                </CFLOOP>
                                
                                
                                
                                
                                
                                
                                
                                                                                                                                <!---loop 3 ------------------------------------------------------------------------------------------------------------>
                                                                                                                                <!---at this point ran out of jpgs or there weren't any to start with.  loop through number of GIFs in this prodGroup --->
                                                                                                                                <!---get number of GIFs for max loops--->
                                                                                                                               <CFQUERY NAME="q_numberOfGIFsInThisProdGroup" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                                                                                                                                    SELECT itm_graph_num
                                                                                                                                    FROM tb_detail
                                                                                                                                    WHERE merch_cls_code = '#merchCls_id#'
                                                                                                                                    AND prod_grp_cod = '#randomProdGroupID#'
                                                                                                                                    AND itm_graph_num NOT LIKE '4_____'
																																	AND itm_graph_num <> 'getNew'
                                                                                                                                </CFQUERY>
                                                                                                                                <CFSET keepGoing = true>
                                                                                                                                <CFLOOP CONDITION="(rv_newWidthOrHeight.newHeight IS 'none') AND (keepGoing IS true)">
                                                                                                                       
                                                                                                        <CFIF showMyDebug>                 <CFSET temp = "drei"> 
                                                                                                        <CFOUTPUT>
                                                                                                        #i#) in #temp# numberOfGIFsInThisProdGroup: #q_numberOfGIFsInThisProdGroup.RecordCount#<BR>
                                                                                                        q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
                                                                                                        image present?: #rv_newWidthOrHeight.newHeight#<BR>
                                                                                                        image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
                                                                                                        used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
                                                                                                        </CFOUTPUT><BR>
                                                                                                        </CFIF>
                                                                                                                                    <CFSET list_usedImageNumbers = Replace(list_usedImageNumbers,"'","","ALL")>
                                                                                                                                    <CFSET list_usedImageNumbers = ListQualify(list_usedImageNumbers,"'",",","ALL")>
                                                                                                                                    <CFQUERY NAME="q_randomItemUnderThisprodGroup" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                                                                                                                                        SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, prod_grp_cod, each_cost
                                                                                                                                        FROM tb_detail
                                                                                                                                        WHERE merch_cls_code = '#merchCls_id#'
                                                                                                                                        AND prod_grp_cod = '#randomProdGroupID#'
                                                                                                                                        AND itm_graph_num NOT LIKE '4_____'
	                                                                                                                                    AND itm_graph_num <> 'getNew'
                                                                                                                                        AND stk_num NOT IN (#PreserveSingleQuotes(list_usedImageNumbers)#)                                            
                                                                                                                                    </CFQUERY>
                                                                                                                                    <!---if an image was used from the above query (or if a non-existent one was returned), add it to the list--->
                                                                                                                                        <!---now must also consider getNews, if getNew, use accNumber--->
                                                                                                                                        <CFIF q_randomItemUnderThisprodGroup.itm_graph_num EQ "getNew">
                                                                                                                                            <CFSET q_randomItemUnderThisprodGroup.itm_graph_num = q_randomItemUnderThisprodGroup.stk_num>
                                                                                                                                            <!---HERE 2 <CFDUMP VAR="#q_randomItemUnderThisprodGroup.itm_graph_num#">
                                                                                                                                                showing up twice sometimes?  see http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=3&merchCls_id=193 --->
                                                                                                                                        </CFIF>
                                                                                                                                    <CFIF q_randomItemUnderThisprodGroup.RecordCount>
                                                                                                                                        <CFSET list_usedImageNumbers = ListAppend(list_usedImageNumbers, q_randomItemUnderThisprodGroup.stk_num,",")>
                                                                                                                                    <CFELSE>
                                                                                                                                        <!---move on, there's nothing left--->    
                                                                                                                                        <CFSET keepGoing = false>
                                                                                                                                    </CFIF>
                                                                                                                                    
                                                                                                                                    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_randomItemUnderThisprodGroup.stk_num,q_randomItemUnderThisprodGroup.itm_graph_num,"100","100")>
                                                                                                                      
                                                                                                        <CFIF showMyDebug>                  
                                                                                                        <CFOUTPUT>
                                                                                                        #i#) out #temp# numberOfGIFsInThisProdGroup: #q_numberOfGIFsInThisProdGroup.RecordCount#<BR>
                                                                                                        q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
                                                                                                        image present?: #rv_newWidthOrHeight.newHeight#<BR>
                                                                                                        image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
                                                                                                        used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
                                                                                                        </CFOUTPUT><BR>
                                                                                                        </CFIF>
                                                                                                                                </CFLOOP>
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                            
                            <CFSET counter4 = counter4 + 1>
<CFIF showMyDebug>
    <CFOUTPUT>
#i#) out #temp# numberOfGIFsInThisProdGroup: #q_numberOfGIFsInThisProdGroup.RecordCount#<BR>
q.recordCount: #q_randomItemUnderThisprodGroup.RecordCount#<BR>
image present?: #rv_newWidthOrHeight.newHeight#<BR>
image: #q_randomItemUnderThisprodGroup.itm_graph_num#<BR>
used: #list_usedImageNumbers# keepGoing #keepGoing#<BR>
</CFOUTPUT><BR>
</CFIF>
                        </CFLOOP>
                            
            
            <CFOUTPUT QUERY="q_randomItemUnderThisprodGroup" MAXROWS="1">
                <!---these two are not common to both 2 and 3 --->
                <CFSET thisParentGroupDesc = array_prodGroupDescriptions[randomProdGroupID]>
                <CFSET thisParentGroupLink = "?t=4&merchCls_id=" & merchCls_id & "&prodGrp_id=" & randomProdGroupID>
                
                <CFINCLUDE TEMPLATE="introItem.inc">
                
            </CFOUTPUT>
                
            
            <CFIF NOT i Mod 2>
               </TR>
               <TR>
            </CFIF>
            
        </CFLOOP>

    <TR>
    	<TD COLSPAN="3"></TD>
    </TR>
</TABLE><CFIF showMyDebug>
    
<CFOUTPUT>#list_usedImageNumbers#</CFOUTPUT>
</CFIF>