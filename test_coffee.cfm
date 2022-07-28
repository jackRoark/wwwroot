<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

SELECT stk_num, description, each_cost, ace_retail
FROM tb_detail
WHERE merch_cls_code = '604'
AND prod_grp_cod = '04'