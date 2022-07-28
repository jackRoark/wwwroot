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

    <CFQUERY NAME="q_xmasItems" DATASOURCE="#application.bhsInventory1#">
select * from tb_details
WHERE merch_cls_code IN(935,950,954,955)
    </CFQUERY>
    
    <CFOUTPUT><LI>#stk_num#<BR></CFOUTPUT>