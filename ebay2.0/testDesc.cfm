DECRECATED SEE description.cfm
<CFQUERY NAME="q_desc" DATASOURCE="#application.bhs_inventory1#">
    SELECT vc_sku, [vc_desc]
  FROM [dbo].[tb_forEbay20_desc]
    WHERE vc_sku = '5188321'  OR vc_sku = '4568192' 
</CFQUERY>


<CFOUTPUT query="q_desc"><B>#vc_sku#</B><BR>#vc_desc#</CFOUTPUT><HR>
<CFOUTPUT query="q_desc"><B>#vc_sku#</B><BR>#DecodeforHTML(vc_desc)#</CFOUTPUT>
<HR><HR>