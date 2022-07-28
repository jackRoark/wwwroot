<!--- ==========================================================================

Template:           4_listViewH.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               8/23/2004 

Description:        list view, hiding images 

Notes:              for a table view to easily skim down a list of sizes
                        
=========================================================================== --->
<TR>
    <TD ALIGN="center" VALIGN="top" COLSPAN="4">
        <DIV CLASS="listView_instructions" STYLE="padding-bottom:5">(Click on a column name to sort.)</DIV>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="border:1px Solid Gray">
            <CFOUTPUT>
                <TR>
                    <!---price--->
                    <TD CLASS="listViewH_header_price" HEIGHT="15">
                        <A HREF="?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&sort=price" CLASS="listViewH_header_link">price</A></TD>	
                        
                    <!---qty--->
                    <TD CLASS="listViewH_header_qty">
                        <A HREF="?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&sort=qty" CLASS="listViewH_header_link">qty</A></TD>
                        
                    <!---description--->
                    <TD CLASS="listViewH_header_description">
                        <A HREF="?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&sort=desc1" CLASS="listViewH_header_link">description</A></TD>	
                        
                    <!---first bullet--->
                    <TD CLASS="listViewH_header_name">
                        <A HREF="?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#&sort=name" CLASS="listViewH_header_link">name</A></TD>	
                </TR>
            </CFOUTPUT>
            <TR>
                <!---price--->
                <TD>
                    <IMG SRC="images/blank.gif" WIDTH="50" HEIGHT="1" ALT="" BORDER="0"></TD>	
                    
                <!---qty--->
                <TD>
                    <IMG SRC="images/blank.gif" WIDTH="75" HEIGHT="1" ALT="" BORDER="0"></TD>	
                    
                <!---description--->
                <TD>
                    <IMG SRC="images/blank.gif" WIDTH="195" HEIGHT="1" ALT="" BORDER="0"></TD>	
                    
                <!---first bullet--->
                <TD>
                    <IMG SRC="images/blank.gif" WIDTH="225" HEIGHT="1" ALT="" BORDER="0"></TD>	
            </TR>
            
                    
            
            <CFIF NOT IsDefined("SESSION.sort")>
                <CFSET thisQueryName = "q_aProductGroup">
            <CFELSE>
                <CFSET thisQueryName = "q_listViewH">
                <CFSET q_temp = QueryNew("aceNumber, price, qty, desc1, name")>
                <CFOUTPUT QUERY="q_aProductGroup">
                    <!---remove $ to allow proper sort, put in TD--->
                    <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail,"dontFormat")>
                    <CFSET this_price = this_priceMinUnits.price>
                    <CFSET this_minUnits = this_priceMinUnits.minUnits>
                    <CFSET thisPrice = this_price>
                    <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
                    <CFSET thisQty = rv_OMtext.OMtext>
                    <CFSET thisDesc = fixDescription(description)>
                    <CFSET bullets = getBullets(stk_num)>
                    <CFSET firstBullet = bullets.firstBullet>
                        
                    <CFSET QueryAddRow(q_temp)>
                    <CFSET temp = QuerySetCell(q_temp, "aceNumber", q_aProductGroup.stk_num)>
                    <CFSET temp = QuerySetCell(q_temp, "price", thisPrice)>
                    <CFSET temp = QuerySetCell(q_temp, "qty",    thisQty)>
                    <CFSET temp = QuerySetCell(q_temp, "desc1",  thisDesc)>
                    <CFSET temp = QuerySetCell(q_temp, "name",  firstBullet)>
                </CFOUTPUT>
                
                <CFQUERY NAME="q_listViewH" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT *
                    FROM q_temp
                    ORDER BY #SESSION.sort#
                </CFQUERY>

            </CFIF>
                        
                <CFLOOP QUERY="#thisQueryName#" StartRow="#URL.StartRow#" ENDROW="#EndRow#">
                    
                    <CFIF NOT IsDefined("SESSION.sort")>
                    
                        <!--- remove $ because we're using dollarFormat at TD instead, because of sort above--->
                        <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail,"dontFormat")>
                        <CFSET this_price = this_priceMinUnits.price>
                        <CFSET this_minUnits = this_priceMinUnits.minUnits>
                    
	                    <CFSET thisPrice = this_price>
                        <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
                        <CFSET thisQty = rv_OMtext.OMtext>
                        <CFSET thisDesc = fixDescription(description)>
                        <CFSET bullets = getBullets(stk_num)>
                        <CFSET firstBullet = bullets.firstBullet>
                    <CFELSE>
                        <CFSET stk_num = q_listViewH.aceNumber>
                        <CFSET thisPrice = q_listViewH.price>
                        <CFSET thisQty = q_listViewH.qty>
                        <CFSET thisDesc = q_listViewH.desc1>
                        <CFSET firstBullet = q_listViewH.name>
                    </CFIF>
                
                    <CFOUTPUT>
                        <TR>
                            <!---price--->
                            <TD HEIGHT="17" CLASS="listViewH_price">
                                <A HREF="?t=5&itemNumber=#stk_num#" CLASS="listViewH_price_link">#thisPrice#</A></TD>	
                                
                            <!---qty--->
                            <TD CLASS="listViewH_qty">
                                <A HREF="?t=5&itemNumber=#stk_num#" CLASS="listViewH_qty_link">#thisQty#</A></TD>
                                
                            <!---description--->
                            <TD CLASS="listViewH_description">
                                <A HREF="?t=5&itemNumber=#stk_num#" CLASS="listViewH_description_link">#thisDesc#</A></TD>	
                                
                            <!---first bullet--->
                            <TD CLASS="listViewH_name">
                                <A HREF="?t=5&itemNumber=#stk_num#" CLASS="listViewH_name_link">#firstBullet#</A></TD>	
                        </TR>         
                    </CFOUTPUT>
                            <TR>
                                <TD CLASS="listViewH_line" COLSPAN="4">
                                    <IMG SRC="images/blankGray.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>	
                            </TR>
                    <!---
                    <CFIF q_aProductGroup.RecordCount GT 20>
                        <CFIF (NOT CurrentRow Mod 2) AND (CurrentRow NEQ RowsPerPage)>
                            <TR>
                                <TD CLASS="listViewH_line" COLSPAN="4">
                                    <IMG SRC="images/blankGray.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>	
                            </TR>
                        </CFIF>
                    <CFELSE>
                        <CFIF (NOT CurrentRow Mod 2) AND (CurrentRow NEQ RowsPerPage)>
                            <TR>
                                <TD CLASS="listViewH_line" COLSPAN="4">
                                    <IMG SRC="images/blankGray.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>	
                            </TR>
                        </CFIF>
                    </CFIF>--->
            </CFLOOP>
            
                  
    </TABLE></TD>                   
</TR>  