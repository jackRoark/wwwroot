<!--- ==========================================================================

Template:       admin_getAcenetImages_tb_detail3_N.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 9/10/15 4:52A Thursday

Description:    quick and dirty get images from acenet

Notes:          for when we get new images from tb_detail3 without having gone 
                through tb_canceledNew_admin because HOT wasn't done

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFQUERY NAME="q_imagesNeeded" DATASOURCE="#application.bhs_inventory1#">
    SELECT [sku] AS in_aceNumber
    FROM tb_feed_amzListingsLoader
    WHERE sku NOT IN(
    SELECT 
        CASE
            WHEN Len([Column 0]) = 6 THEN Left([Column 0],5)
            WHEN Len([Column 0]) = 8 THEN Left([Column 0],7)
            ELSE 'error in image name!'
        END
        theSku
    FROM [ls_allJPGs])

</CFQUERY>
looks like I was trying to get skus for images that were not already uploaded and logged here:
C:\_\currentProjects2014\cloud\GoogleCloudStorage\gsutil\ls_allJPGs



<CFOUTPUT query="q_nw">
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
    <IMG src="https://images.aceservices.com/#Left(in_aceNumber,2)#/#Mid(in_aceNumber,3,2)#/#Trim(in_aceNumber)#_LA.eps_High.jpg"    width="10" height="10" alt="#in_aceNumber#LA"<!---  style="border:2pc solid red" --->><BR>
</CFOUTPUT>