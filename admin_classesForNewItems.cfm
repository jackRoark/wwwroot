<!--- ==========================================================================

Template:           admin_classesForNewItems.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/20/10 

Description:        Gets classes of new items that were added via cn-NW that 
                    don't already have UPCs in tb_detail2

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">


<CFQUERY NAME="q_classes" DATASOURCE="#application.bhs_inventory1#">
    SELECT DISTINCT merch_cls_code
    FROM tb_detail
    WHERE stk_num NOT IN
            (
            SELECT vc_AceStockNumber
            FROM tb_detail2
            )
	AND merch_cls_code NOT IN (691,950) <!--- mini tv, gutter hook --->
    ORDER BY merch_cls_code
</CFQUERY>
<CFQUERY NAME="q_classesGTIN" DATASOURCE="#application.bhs_inventory1#">
    SELECT DISTINCT merch_cls_code
    FROM tb_detail
    WHERE stk_num IN
            (
            SELECT vc_AceStockNumber
            FROM tb_detail2
            WHERE vc_AceStockNumber IN
                    (
                    SELECT stk_num 
                    FROM tb_detail
                    )
            AND ch_ean IS NULL
            )
    AND merch_cls_code NOT IN (691,950) <!--- mini tv, gutter hook --->
    ORDER BY merch_cls_code
</CFQUERY>
<CFQUERY NAME="q_classesBrand" DATASOURCE="#application.bhs_inventory1#">
	SELECT DISTINCT merch_cls_code
	FROM tb_detail
	WHERE stk_num IN
	        (
	        SELECT vc_AceStockNumber
	        FROM tb_detail2
	        WHERE vc_AceStockNumber IN
	                (
	                SELECT stk_num 
	                FROM tb_detail
	                )
	        AND vc_BrandName IS NULL
	        )
    AND merch_cls_code NOT IN (691,950) <!--- mini tv, gutter hook --->
	ORDER BY merch_cls_code
</CFQUERY>
<TITLE>Classes for New Items</TITLE>

<CFIF q_classes.RecordCount IS 0>
    No NEW classes needed.
<CFELSE>
    <cfoutput>#q_classes.RecordCount#</cfoutput>NEW classes needed:
	<OL>
	    <cfoutput query=q_classes><LI>#merch_cls_code#</LI></cfoutput>
	</OL>
</CFIF>
<br />
<CFIF q_classesGTIN.RecordCount IS 0>
    No GTIN classes needed.
<CFELSE>
    <cfoutput>#q_classesGTIN.RecordCount#</cfoutput> GTIN classes needed. Tell Tony:
    <OL>
        <cfoutput query=q_classesGTIN><LI>#merch_cls_code#</LI></cfoutput>
    </OL>
</CFIF>
<br />
<CFIF q_classesBrand.RecordCount IS 0>
    No BRAND classes needed.
<CFELSE>
    <cfoutput>#q_classesBrand.RecordCount#</cfoutput> BRAND classes needed. Tell Tony:
    <OL>
        <cfoutput query=q_classesBrand><LI>#merch_cls_code#</LI></cfoutput>
    </OL>
</CFIF>