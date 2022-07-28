<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<!---<CFQUERY NAME="q_amzSales" DATASOURCE="#application.bhsOrderInfo1#" CACHEDWITHIN="#CreateTimeSpan(300, 0, 0, 0)#">
    SELECT dt_dateOrder, in_aceNumber, in_qty, sm_price, vc_orderNumberAMZ
    FROM  tb_amazonOrders     
    WHERE dt_dateOrder <= '#DateFormat("03/31/05","yyyy-mm-dd 00:00:00.0")#'
    ORDER BY dt_dateOrder
</CFQUERY>--->


    <CFQUERY NAME="q_updatedItem1" DATASOURCE="#application.bhs_inventory1#" MAXROWS="500">
        SELECT MAX(dt_updated) as date
        FROM  tb_amzUpdated 
        WHERE in_aceNumber = 70026
    </CFQUERY>
<CFOUTPUT QUERY="q_updatedItem1">#date#<BR></CFOUTPUT>

<CFDUMP VAR="#q_updatedItem1#">


        <CFQUERY NAME="q_updatedItem2" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM  tb_amzUpdated 
            WHERE in_aceNumber = 70026
            AND dt_updated = (SELECT MAX(dt_updated)
                                    FROM  tb_amzUpdated 
                                    WHERE in_aceNumber = 70026<!---
                                    AND dt_updated < #DateAdd("D",-90 ,Now())#--->
                             )
            AND dt_updated < #DateAdd("D",-90 ,Now())# 
                            
                                    
        </CFQUERY>
<CFDUMP VAR="#q_updatedItem2#">
        <CFIF q_updatedItem2.RecordCount GT 0>
            <CFSET lastUpdated = q_updatedItem2.dt_updated>
            <CFSET employee    = q_updatedItem2.vc_employee>
            <CFSET newPrice    = q_updatedItem2.sm_newPrice>
        <CFELSE>
            <CFSET lastUpdated = "">
            <CFSET employee = "">
            <CFSET newPrice = "">
        </CFIF>
        <BR><BR>
        <CFOUTPUT>#lastUpdated#<BR>
        #q_updatedItem2.dt_updated#</CFOUTPUT>