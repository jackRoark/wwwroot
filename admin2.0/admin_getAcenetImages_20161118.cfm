<!--- ==========================================================================

Template:       admin_getAcenetImages_tb_detail3_N.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 9/10/15 4:52A Thursday

Description:    quick and dirty get images from acenet

Notes:          for when we get new images from tb_detail3 without having gone 
                through tb_canceledNew_admin because HOT wasn't done

                !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                !!!!!!!  DEPRECATED !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

=========================================================================== --->

<CFSETTING requestTimeOut = "3000">
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFIF IsDefined("URL.go")>
    <CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
            SELECT in_aceNumber 
            FROM tb_new3
            WHERE in_aceNumber NOT IN ( 
                SELECT in_aceNumber
                FROM tb_canceledNew_admin
                WHERE ch_status  LIKE 'H%' --but it's also excluding old hazmat
            )
    </CFQUERY>
    <CFSET counter = 1>
    <CFOUTPUT query="q_">
        #counter#
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A.eps_High.jpg"     width="10" height="10" alt="#in_aceNumber#A">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v1.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v1">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v2.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v2">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v3.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v3">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v4.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v4">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v5.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v5">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v6.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v6">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v7.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v7">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v8.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v8">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v9.eps_High.jpg"  width="10" height="10" alt="#in_aceNumber#A_v9">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v10.eps_High.jpg" width="10" height="10" alt="#in_aceNumber#A_v10">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v11.eps_High.jpg" width="10" height="10" alt="#in_aceNumber#A_v11">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_A_v12.eps_High.jpg" width="10" height="10" alt="#in_aceNumber#A_v12">
            <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_LA.eps_High.jpg"    width="10" height="10" alt="#in_aceNumber#LA">
        #in_aceNumber#<BR>
    <CFSET counter = counter + 1>
    </CFOUTPUT>     
<CFELSE>
    click here to go: <A HREF="?go">?go</A>           
</CFIF>    