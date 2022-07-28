<!--- ==========================================================================

Template:           alt_f_a_copy 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               menukey_s_enter 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<cfheader
			name="content-disposition"
			value="attachment; filename=#URL.this_fileName#"
			/>

<CFCONTENT TYPE="text/html" FILE="E:\sites\buyHardwareSupplies\marketing\ebay\end\#URL.this_fileName#">
