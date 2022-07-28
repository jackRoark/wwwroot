<!--- ==========================================================================

Template:       admin_imagesCompare.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 9/10/15 5:05P Thursday
Description:    compage zuhuf with acenet

Notes:          too see which need updating on zuhof
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#">
    SELECT TOP 100 in_aceNumber
    FROM tb_canceledNew_admin
    WHERE ch_status = 'Hl' 
    AND in_aceNumber NOT IN (
        SELECT 
        )
</CFQUERY>
<CFOUTPUT query="q_nw"><!--- 
    <IMG src=https://images.aceservices.com/12/35/12354_A.eps_High.jpg> --->
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A.eps_High.jpg"     width="100" <!--- height="10"  --->alt="A">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v1.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v1">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v2.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v2">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v3.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v3">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v4.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v4">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v5.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v5">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v6.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v6">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v7.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v7">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v8.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v8">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v9.eps_High.jpg"  width="100" <!--- height="10"  --->alt="A_v9">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v10.eps_High.jpg" width="100" <!--- height="10"  --->alt="A_v10">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v11.eps_High.jpg" width="100" <!--- height="10"  --->alt="A_v11">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_A_v12.eps_High.jpg" width="100" <!--- height="10"  --->alt="A_v12">
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#in_aceNumber#_LA.eps_High.jpg" width="100" <!--- height="10"  --->alt="LA"><BR>
</CFOUTPUT>