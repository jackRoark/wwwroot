



update descriptions for only the ones that were

updated after 9/13/18

<CFQUERY NAME="q_description_1" DATASOURCE="#application.bhs_inventory1#">
    SELECT 
        tbrc.vc_sku                 AS thisSKU, 
        tbrt.vc_title_fixedOver80   AS thisTitle, 
        tbrt.omtext1                AS thisOMtext1, 
        tbrt.omtext2                AS thisOMtext2
    FROM 
        tb_rakConsoleAdd tbrc

    INNER JOIN 
        tb_rakutenTitle tbrt
    ON 
        tbrc.vc_sku = tbrt.vc_sku

    INNER JOIN 
        tb_canceledNew_admin tbcn
    ON 
        tbrc.vc_sku = tbcn.in_aceNumber

    WHERE 
        tbrc.description_1 IS     NULL 
    AND
        tbcn.dt_dateUpdated > '9/13/18'
</CFQUERY>


never really got to make this faster, figured I'd only update what was updated in tbcn
from now on