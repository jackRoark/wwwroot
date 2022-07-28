<!--- ==========================================================================

Template:       admin_getAcenetImages_buildVBS_4files.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           2/15/17 6:27A Wednesday

Description:    builds the vbs to use on the server to log into acenet and get
                all the images that are needed            

Notes:          query to get what's needed
                build vbs file
                write it to the server
                execute the vbs

                
                 

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFQUERY NAME="q_imagesNeeded" DATASOURCE="#application.bhs_inventory1#" RESULT="result_structure">
    SELECT vc_sku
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
    ORDER BY vc_sku
</CFQUERY>

<CFSCRIPT>
    chunk       = q_imagesNeeded.RecordCount / 4  ;//250
    startRow1   =                 1;//  1-250
    startRow2   = chunk     +     1;//251-500
    startRow3   = startRow2 + chunk;//501-750
    startRow4   = startRow3 + chunk;//751-1000
    thisMaxRows = chunk;             
</CFSCRIPT>

<!--- see loginDisplayManyConsecutively.vbs for commments--->
<CFSAVECONTENT VARIABLE="var_theVBSfile1">
    <!--- only needed in 1of4 --->
    Set IE1                = CreateObject("InternetExplorer.Application")
    Set shell              = CreateObject("WScript.Shell")
    shell.CurrentDirectory = "Z:\imagesDownloadBats"

    IE1.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
    IE1.Visible = false
        While IE1.Busy: WScript.Sleep 10: Wend
    IE1.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
        While IE1.Busy: WScript.Sleep 10: Wend
    IE1.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
        While IE1.Busy: WScript.Sleep 10: Wend
    IE1.navigate "https://acenet.aceservices.com/"
        While IE1.Busy: WScript.Sleep 10: Wend
    Set ipf = IE1.document.all.user_name
        ipf.Value = "abilb1" 
    Set ipf = IE1.document.all.password
        ipf.Value = "a7432ttA" 
    Call IE1.document.parentWindow.execScript("document.form1.submit()", "JavaScript")
        While IE1.Busy: WScript.Sleep 10: Wend
    <!--- ok, now you can open the other 3 windows --->
    shell.Run "HACK_THAT_BITCH_inTheAss_2of4.vbs"
    shell.Run "HACK_THAT_BITCH_inTheAss_3of4.vbs"
    shell.Run "HACK_THAT_BITCH_inTheAss_4of4.vbs"
    <!--- END only needed in 1of4 --->

<!--- 111111111111111111111111111111111111111111111111111111111111111111111 --->
    <CFOUTPUT query="q_imagesNeeded" STARTROW="#startRow1#" MAXROWS="#thisMaxRows#">
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v1.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v2.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v3.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v4.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v5.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v6.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v7.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v8.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v9.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v10.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v11.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v12.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        IE1.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_LA.eps_High.jpg"
            While IE1.Busy: WScript.Sleep 10: Wend
        <!--- move images out say, every hundred --->
        <CFIF Right(CurrentRow,2) EQ "00">
            '#CurrentRow#
            shell.Run "moveAllImagesOutOfCache.bat"
        </CFIF>
    </CFOUTPUT>
    IE1.navigate "https://acenet.aceservices.com/"
        While IE1.Busy: WScript.Sleep 10: Wend

    'give it an extra 10 min to finish moving
    WScript.Sleep 600000

    shell.Run "moveAllImagesOutOfCache.bat"
    IE1.Quit
</CFSAVECONTENT>
<CFFILE ACTION="WRITE" FILE="Z:\imagesDownloadBats\HACK_THAT_BITCH_inTheAss_1of4.vbs" OUTPUT="#var_theVBSfile1#" ADDNEWLINE="yes">
<!--- 222222222222222222222222222222222222222222222222222222222222222222222 --->
<CFSAVECONTENT VARIABLE="var_theVBSfile2">
    Set IE2                = CreateObject("InternetExplorer.Application")
    Set shell              = CreateObject("WScript.Shell")
    IE2.Visible = false
    <CFOUTPUT query="q_imagesNeeded" STARTROW="#startRow2#" MAXROWS="#thisMaxRows#">
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v1.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v2.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v3.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v4.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v5.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v6.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v7.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v8.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v9.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v10.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v11.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v12.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        IE2.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_LA.eps_High.jpg"
            While IE2.Busy: WScript.Sleep 10: Wend
        <CFIF Right(CurrentRow,2) EQ "00">
            '#CurrentRow#
            shell.Run "moveAllImagesOutOfCache.bat"
        </CFIF>
    </CFOUTPUT>
    IE2.navigate "https://acenet.aceservices.com/"
        While IE2.Busy: WScript.Sleep 10: Wend

    'give it an extra 10 min to finish moving
    WScript.Sleep 600000

    shell.Run "moveAllImagesOutOfCache.bat"
    IE2.Quit
</CFSAVECONTENT>
<CFFILE ACTION="WRITE" FILE="Z:\imagesDownloadBats\HACK_THAT_BITCH_inTheAss_2of4.vbs" OUTPUT="#var_theVBSfile2#" ADDNEWLINE="yes">

<!--- 333333333333333333333333333333333333333333333333333333333333333333333 --->
<CFSAVECONTENT VARIABLE="var_theVBSfile3">
    Set IE3                = CreateObject("InternetExplorer.Application")
    Set shell              = CreateObject("WScript.Shell")
    IE3.Visible = false
    <CFOUTPUT query="q_imagesNeeded" STARTROW="#startRow3#" MAXROWS="#thisMaxRows#">
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v1.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v2.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v3.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v4.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v5.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v6.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v7.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v8.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v9.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v10.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v11.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v12.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        IE3.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_LA.eps_High.jpg"
            While IE3.Busy: WScript.Sleep 10: Wend
        <CFIF Right(CurrentRow,2) EQ "00">
            '#CurrentRow#
            shell.Run "moveAllImagesOutOfCache.bat"
        </CFIF>
    </CFOUTPUT>
    IE3.navigate "https://acenet.aceservices.com/"
        While IE3.Busy: WScript.Sleep 10: Wend

    'give it an extra 10 min to finish moving
    WScript.Sleep 600000

    shell.Run "moveAllImagesOutOfCache.bat"
    IE3.Quit
</CFSAVECONTENT>
<CFFILE ACTION="WRITE" FILE="Z:\imagesDownloadBats\HACK_THAT_BITCH_inTheAss_3of4.vbs" OUTPUT="#var_theVBSfile3#" ADDNEWLINE="yes">

<!--- 444444444444444444444444444444444444444444444444444444444444444444444 --->
<CFSAVECONTENT VARIABLE="var_theVBSfile4">
    Set IE4                = CreateObject("InternetExplorer.Application")
    Set shell              = CreateObject("WScript.Shell")
    IE4.Visible = false
    <CFOUTPUT query="q_imagesNeeded" STARTROW="#startRow4#" MAXROWS="#thisMaxRows#">
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v1.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v2.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v3.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v4.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v5.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v6.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v7.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v8.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v9.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v10.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v11.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v12.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        IE4.navigate "https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_LA.eps_High.jpg"
            While IE4.Busy: WScript.Sleep 10: Wend
        <CFIF Right(CurrentRow,2) EQ "00">
            '#CurrentRow#
            shell.Run "moveAllImagesOutOfCache.bat"
        </CFIF>
    </CFOUTPUT>
    IE4.navigate "https://acenet.aceservices.com/"
        While IE4.Busy: WScript.Sleep 10: Wend

    'give it an extra 10 min to finish moving
    WScript.Sleep 600000

    shell.Run "moveAllImagesOutOfCache.bat"
    IE4.Quit
</CFSAVECONTENT>
<CFFILE ACTION="WRITE" FILE="Z:\imagesDownloadBats\HACK_THAT_BITCH_inTheAss_4of4.vbs" OUTPUT="#var_theVBSfile4#" ADDNEWLINE="yes">
HACK THAT BITCH!