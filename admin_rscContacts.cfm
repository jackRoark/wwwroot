<!--- ==========================================================================

Template:           admin_rscContacts.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/21/2006  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFQUERY NAME="q_rscInfo" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_rsc, vc_firstName, nvc_email, nvc_phone
    FROM tb_rscContacts
    ORDER BY ch_rsc, vc_firstName
</CFQUERY>

<CFDUMP VAR="#q_rscInfo#" LABEL="RSC Contacts" EXPAND="yes">