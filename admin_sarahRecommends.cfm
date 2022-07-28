<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               2/20/2006  

Description:        see: 
                    http://www.macromedia.com/cfusion/knowledgebase/index.cfm?id=tn_18656
                    http://msdn.microsoft.com/library/default.asp?url=/library/en-us/off2000/html/acsqlINX.asp


Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSET fileToRead               = "E:\sites\buyhardwaresupplies\testData\sarahRecommends.xls">
<CFSET worksheetInFileToRead    = "Sheet1">

<cfquery name="q_asinSKUs" datasource="db_excel">
   SELECT *
   FROM [#worksheetInFileToRead#$]
   IN '#fileToRead#' 'EXCEL 5.0;'
</cfquery>
<HEAD>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
</HEAD>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
<CFLOOP QUERY="q_asinSKUs">
    <TR>
        <CFOUTPUT>    
            <TD>#CurrentRow#</TD>
            <TD><A HREF="http://www.amazon.com/gp/offer-listing/#asin#" TARGET="win_asin">#asin#</A></TD>
            <TD><A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#sku#" TARGET="frame_local">#sku#</A></TD>
            <CFQUERY NAME="q_cost" DATASOURCE="#application.bhs_inventory1#">
                SELECT each_cost, dom_qty
                FROM tb_detail
                WHERE stk_num = '#sku#'
            </CFQUERY>
            <CFIF (q_cost.each_cost) EQ "">
                <CFSET q_cost.each_cost = 0>
            </CFIF>
             <TD>#q_cost.dom_qty#</TD>
            <TD ALIGN="right">#DecimalFormat(q_cost.each_cost)#</TD>
            <CFIF (q_cost.each_cost) GT 0>
                <CFSET omCost = q_cost.dom_qty * q_cost.each_cost>
            </CFIF>
            <TD ALIGN="right">#DecimalFormat(omCost)#</TD>
            
            
            
            
        </CFOUTPUT>
    </TR>
</CFLOOP>

</TABLE>