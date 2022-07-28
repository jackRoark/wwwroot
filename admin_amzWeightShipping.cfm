<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/27/2005 

Description:        weight, shipping

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<CFQUERY NAME="q_lineItems" DATASOURCE="#application.bhsOrderInfo1#" MAXROWS="5000">
    SELECT DISTINCT tb_acenetCost.in_aceNumber, tb_orderDetails.sm_shipping
    FROM tb_orderDetails, tb_acenetCost
    WHERE tb_orderDetails.vc_orderNumber = tb_acenetCost.vc_orderNumber
    AND tb_orderDetails.vc_orderNumber LIKE '%058%'
    AND tb_orderDetails.b_refund != 1
    AND tb_orderDetails.sm_shipping > 5.00
    ORDER BY in_aceNumber
</CFQUERY>

        <CFSET thisSKU = 1>
        
        
        
<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<TABLE BORDER="1">
<CFLOOP QUERY="q_lineItems">
    <CFQUERY NAME="q_wgt" DATASOURCE="#application.bhs_inventory1#">
        SELECT wgt
        FROM tb_detail
        WHERE stk_num = '#in_aceNumber#'    
    </CFQUERY>
    <CFTRY>
        <CFSET percentWgtShip = sm_shipping / q_wgt.wgt>
        <CFSET in_weight = Trim(q_wgt.wgt)>
        <CFCATCH>asdf</CFCATCH>
    </CFTRY>
    
    <CFOUTPUT>
        <CFIF in_weight LT 10 AND thisSKU NEQ in_aceNumber>
            <TR<CFIF in_weight GT 20> bgcolor=wheat</CFIF>>
            
                <TD>#in_aceNumber#</TD>
                <TD ALIGN="right">#DollarFormat(sm_shipping)#</TD>
                <TD ALIGN="right">#NumberFormat(q_wgt.wgt,99.9)#</TD>
                <TD>#NumberFormat(percentWgtShip,99.9)#</TD>	
            </TR>
        </CFIF>
        
        <CFSET thisSKU = in_aceNumber>
        
    </CFOUTPUT>
    
</CFLOOP>
</TABLE>

<CFOUTPUT>#CGI.HTTP_X_Forwarded_For#</CFOUTPUT>
