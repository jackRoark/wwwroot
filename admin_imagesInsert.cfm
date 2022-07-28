<!--- ==========================================================================

Template:           admin_imagesInsert.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/6/2004 

Description:        insert image numbers in tb_newImages automatically after
        `           uploading new images that are replacing the crappy ones

Notes:              
                        
=========================================================================== ---> 
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF Find("192.168.1.50", cgi.server_name) GT 0>
    <CFDIRECTORY action="LIST" directory="C:\buyHardwareSupplies\testSite\images\products\newJpgs" name="fileList_newJpgs">
<CFELSE>    
    <CFDIRECTORY action="LIST" directory="E:\sites\buyHardwareSupplies\testSite\images\products\newJpgs" name="fileList_newJpgs">
</CFIF>    

<CFLOOP QUERY="fileList_newJpgs">
    <CFSET thisAceNumber = Reverse(RemoveChars(Reverse(fileList_newJpgs.name),1,4))>
    <CFQUERY NAME="q_coffee" DATASOURCE="#application.bhs_inventory1#">
        SELECT * 
        FROM tb_detail
        WHERE stk_num = '#thisAceNumber#'
    </CFQUERY>
    <CFQUERY NAME="q_checkIfExist" DATASOURCE="#application.bhs_inventory1#">
        SELECT *
        FROM tb_newImages
        WHERE ch_imageNumber = '#q_coffee.itm_graph_num#'    
    </CFQUERY>
    <CFIF q_checkIfExist.RecordCount IS 0>
        <CFQUERY  NAME="q_insertImageNumber" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_newImages (ch_imageNumber)
            VALUES ('#q_coffee.itm_graph_num#')
        </CFQUERY>    
        <CFOUTPUT>inserted: #q_coffee.stk_num# #q_coffee.itm_graph_num#<BR></CFOUTPUT>
    </CFIF>
</CFLOOP>
done <CFOUTPUT>#now()#</CFOUTPUT>