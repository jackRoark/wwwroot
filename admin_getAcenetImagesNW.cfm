<!--- ==========================================================================

Template:       admin_getAcenetImagesNW.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 2/07/15 8:48P Saturday

Description:    quick and dirty get images from acenet

Notes:          includes NW (virgins) and NW (non-virgins)   

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#">
    select in_aceNumber 
    from tb_canceledNew_admin
    WHERE ch_status = 'nw'<!--- 
            AND  in_qty IS NULL (virgins)
            AND dt_dateUpdated <{ts '2015-01-05 19:19:50'} (non-virgins)   
             --->
        AND in_aceNumber NOT IN (
                                SELECT stk_num
                                FROM tb_detail_newDeleted
                                WHERE merch_cls_code IN(
                                                        SELECT ch_classID
                                                        FROM tb_classesNotUsed
                                                        )
                                )                                
        AND dt_dateUpdatedHOT >{ts '2015-02-07 19:19:50'}
</CFQUERY>
<cfoutput query="q_nw"><!--- 
    <IMG src=https://images.aceservices.com/12/35/12354_A.eps_High.jpg> --->
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A.eps_High.jpg" width="10" height="10" alt="A">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v1.eps_High.jpg" width="10" height="10" alt="A_v1">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v2.eps_High.jpg" width="10" height="10" alt="A_v2">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v3.eps_High.jpg" width="10" height="10" alt="A_v3">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v4.eps_High.jpg" width="10" height="10" alt="A_v4">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v5.eps_High.jpg" width="10" height="10" alt="A_v5">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v6.eps_High.jpg" width="10" height="10" alt="A_v6">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v7.eps_High.jpg" width="10" height="10" alt="A_v7">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v8.eps_High.jpg" width="10" height="10" alt="A_v8">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v9.eps_High.jpg" width="10" height="10" alt="A_v9">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v10.eps_High.jpg" width="10" height="10" alt="A_v10">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v11.eps_High.jpg" width="10" height="10" alt="A_v11">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v12.eps_High.jpg" width="10" height="10" alt="A_v12"><BR>
</cfoutput>