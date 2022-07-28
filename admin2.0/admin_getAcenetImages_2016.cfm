<!--- ==========================================================================

Template:       admin_getAcenetImages_tb_detail3_N.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 9/10/15 4:52A Thursday

Description:    quick and dirty get images from acenet

Notes:          for when we get new images from tb_detail3 without having gone 
                through tb_canceledNew_admin because HOT wasn't done

=========================================================================== --->

<CFSETTING requestTimeOut = "3000">
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFIF IsDefined("URL.go")>
    <CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
SELECT DISTINCT TOP 10000 vc_sku AS in_aceNumber
FROM [bhs_inventory1].[dbo].[tb_detail4]/*106,972*/
WHERE vc_sku NOT IN
  (
    SELECT DISTINCT vc_sku 
    FROM [bhs_orderInfo1].[dbo].[tb_opaWOF]
    WHERE vc_sku IS NOT NULL
 )/*94,122*/
 AND [ch_articleStatus] <> 'N'/*91,113*/
 
 AND vc_sku NOT IN
  (
        SELECT DISTINCT TOP 10000 vc_sku
        FROM [bhs_inventory1].[dbo].[tb_detail4]/*106,972*/
        WHERE vc_sku NOT IN
          (
            SELECT DISTINCT vc_sku 
            FROM [bhs_orderInfo1].[dbo].[tb_opaWOF]
            WHERE vc_sku IS NOT NULL
         )
            AND [ch_articleStatus] <> 'N'/*91,113*/
            ORDER BY vc_sku
 )
 
 ORDER BY vc_sku
    </CFQUERY>
    <CFSET counter = 1>
    <CFOUTPUT query="q_">
        #counter#
        <CFIF in_aceNumber EQ "30279">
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
        </CFIF>    #in_aceNumber#<BR>
    <CFSET counter = counter + 1>
    </CFOUTPUT>     
<CFELSE>
    click here to go: <A HREF="?go">?go</A>           
</CFIF>    