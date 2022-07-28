<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
application.bhs_inventory1_AMZ


<CFQUERY NAME="q_singleStuff" DATASOURCE="#application.bhs_inventory1_AMZ#">
    	SELECT *
    	FROM tb_merchCls_amz    	
        WHERE MERCHCLS_ID NOT IN (
            SELECT ch_classID
            FROM tb_classesNotUsed
            
        
        
        
        )
</CFQUERY>

<CFDUMP VAR="#q_singleStuff#"> 