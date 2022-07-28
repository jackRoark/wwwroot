<!--- ==========================================================================

Template:       admin_getAcenetImages_buildVBS.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           2/14/17 4:32P Tuesday

Description:    builds the vbs to use on the server to log into acenet and get
                all the images that are needed            

Notes:          query to get what's needed
                build vbs file
                write it to the server
                execute the vbs

                
                 

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFQUERY NAME="q_imagesNeeded" DATASOURCE="#application.bhs_inventory1#">
    SELECT TOP 1000 vc_sku
    FROM tb_detail6
    WHERE vc_sku NOT IN(
        SELECT 
            CASE
                WHEN Len(F3) = 10 THEN Left(F3,5)
                WHEN Len(F3) = 12 THEN Left(F3,7)
                ELSE 'error in image name!'
            END
            theSku
        FROM ls_allLiveFiles_date$ 
    )
</CFQUERY>
<!--- see loginDisplayManyConsecutively.vbs --->
<CFSAVECONTENT VARIABLE="var_theVBSfile">
Set IE = CreateObject("InternetExplorer.Application")
IE.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
IE.Visible = True
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://acenet.aceservices.com/"
While IE.Busy
    WScript.Sleep 5000
Wend
Set ipf = IE.document.all.user_name
ipf.Value = "abilb1" 
Set ipf = IE.document.all.password
ipf.Value = "a7432ttA" 
Call IE.document.parentWindow.execScript("document.form1.submit()", "JavaScript") 
While IE.Busy
    WScript.Sleep 5000
Wend

<!--- start of loop --->
IE.navigate "https://images.aceservices.com/40/01/40019_A.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend

<CFOUTPUT query="q_imagesNeeded">
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v1.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v2.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v3.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v4.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v5.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v6.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v7.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v8.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v9.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v10.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v11.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v12.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
IE.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_LA.eps_High.jpg"
While IE.Busy
    WScript.Sleep 5000
Wend
</CFOUTPUT>     

IE.navigate "https://acenet.aceservices.com/"
While IE.Busy
    WScript.Sleep 5000
Wend
Set shell = CreateObject("WScript.Shell")
shell.CurrentDirectory = "Z:\imagesDownloadBats"
shell.Run "copyAllImagesOutOfCache.bat"
'IE.Quit
</CFSAVECONTENT>

<CFFILE ACTION="WRITE" FILE="Z:\imagesDownloadBats\HACK_THAT_BITCH.vbs" OUTPUT="#var_theVBSfile#" ADDNEWLINE="yes">
