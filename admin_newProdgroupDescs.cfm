<!--- ==========================================================================

Template:           admin_newProdgroupDescs.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               7/27/2008

Description:

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">




<CFQUERY NAME="q_missing" DATASOURCE="#application.bhs_inventory1#">

SELECT DISTINCT comdtyGrp_num, merch_cls_code
FROM          tb_detail
WHERE      stk_num NOT IN
(SELECT     STK_NUM
FROM          tb_detail, tb_prodgrp
WHERE      tb_detail.prod_grp_cod = tb_prodgrp.prodGrp_id AND tb_detail.merch_cls_code = tb_prodgrp.merchCls_id)

ORDER BY comdtyGrp_num, merch_cls_code
</CFQUERY>


<CFQUERY NAME="q_list" DATASOURCE="#application.bhs_inventory1#">

SELECT *
FROM          tb_prodgrp
WHERE      merchCls_id = #q_missing.merch_cls_code#


ORDER BY merchCls_id
</CFQUERY>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
<CFOUTPUT QUERY="q_missing">
<TR>
	<TD>#comdtyGrp_num#</TD>
	<TD>#merch_cls_code#</TD>
</TR>
</CFOUTPUT>

</TABLE>
<BR>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
<CFOUTPUT QUERY="q_list">

<TR>
	<TD>#merchCls_id#</TD>
	<TD>#prodGrp_id#</TD>
	<TD>#prodGrp_desc#</TD>
</TR>

</CFOUTPUT>
</TABLE>

then click on "New Search" tab