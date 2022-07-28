<!--- ==========================================================================

Template:           1.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/23/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<A NAME="myhref" ID="myhref" CLASS="myhref"><img 
    border='0' width='570' height='200' 
    src='images/b_2.jpg' 
    alt='Buy Plumbing Supplies at BuyHardwareSupplies.com!'
    name="myimg"></A>
<BR><BR>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
    	<TD COLSPAN="3">
            <CFOUTPUT>
                <SPAN CLASS="header">Featured Products</SPAN><BR>
            </CFOUTPUT>
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
            <CFQUERY NAME="q_homeIntroItems" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost, comdtygrp_num
                FROM tb_detail
                WHERE stk_num IN ('7064249'<!--- hose --->,
                                  '2125334'<!--- nailer --->,
                                  '2370567'<!--- '2100139' ---><!--- ,'6119911'toasterOver ---><!--- ,'5404629'entry ---><!--- '1073931'ed hardy --->,
                                  '81547'<!--- sling shot --->,
                                  1069707<!--- brush --->,
                                  5466206<!--- singleCylinder --->,
                                  4020640<!--- Water Pik --->,
                                  36020<!--- switch --->)
            </CFQUERY>
            
            <CFOUTPUT QUERY="q_homeIntroItems">
                <CFSET i = CurrentRow>
                <CFQUERY NAME="q_parentGroups" DBTYPE="query" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT *
                    FROM q_commGroups
                    WHERE commGrp_id = '#q_homeIntroItems.comdtygrp_num#'
                </CFQUERY>
                 
                <CFSET thisParentGroupDesc = Trim(TitleCase(q_parentGroups.commGrp_desc))>
                <CFSET thisParentGroupLink = "hardware_supplies.cfm?t=2&commGrp_id=" & q_parentGroups.commGrp_id>
                <CFINCLUDE TEMPLATE="introItem.inc">
            
            
                <CFIF NOT CurrentRow Mod 2>
                   </TR>
                   <TR>
                </CFIF>
            
            </CFOUTPUT>
            
    <TR>
    	<TD COLSPAN="3"></TD>
    </TR>
</TABLE>