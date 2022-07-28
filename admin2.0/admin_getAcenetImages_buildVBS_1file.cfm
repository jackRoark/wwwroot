<!--- ==========================================================================

Template:       admin_getAcenetImages_buildVBS_1file.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           2/15/17 6:27A Wednesday

Description:    builds the vbs to use on the server to log into acenet and get
                all the images that are needed            

Notes:          query to get what's needed
                build vbs file
                write it to the server
                execute the vbs

                from admin_getAcenetImages_buildVBS_4files.cfm
                
                 

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT>
<FORM method="post">
    <INPUT type="submit" name="engage" value="Engage!">
</FORM>

<CFIF IsDefined("FORM.engage")>


        <CFQUERY NAME="q_imagesNeeded" DATASOURCE="#application.bhs_inventory1#" RESULT="result_structure">
        --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv download and upload these images vvvv
        --see "union7432" in liveImages.sql and smartTony images
--sku are in tbrc but don't yet exist in images db
SELECT vc_sku
FROM tb_rakConsoleAdd tbrc
WHERE NOT EXISTS(
    SELECT top 1 *
    FROM tb_liveImages  tbl
    WHERE tbrc.vc_sku = tbl.vc_sku
)  
--don't get if image was just updated a little while ago
AND NOT EXISTS(
    SELECT 1
    FROM tb_liveImages  tbl
    WHERE tbrc.vc_sku = tbl.vc_sku
    -- only omit recents                   
    AND LEFT(ch_date, 10) >= '2020-07-04'  
)     

UNION

--sku were updated by hot since last time
SELECT  [in_aceNumber]
FROM 
    tb_canceledNew_admin tbcn
INNER JOIN
    tb_rakConsoleAdd tbrc
ON
    tbcn.in_aceNumber = tbrc.vc_sku
WHERE 
    dt_dateUpdatedHOT > '2/18/20'
--don't get if image was just updated a little while ago
AND NOT EXISTS(
    SELECT 1
    FROM tb_liveImages  tbl
    WHERE tbcn.[in_aceNumber] = tbl.vc_sku
    -- only omit recents                   
    AND LEFT(ch_date, 10) >= '2020-07-04'  
)     
        --^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        </CFQUERY>

        <!--- not being used --->
        <CFSCRIPT>
            chunk       = q_imagesNeeded.RecordCount / 4  ;//250
            startRow1   =                 1;//  1-250
            startRow2   = chunk     +     1;//251-500
            startRow3   = startRow2 + chunk;//501-750
            startRow4   = startRow3 + chunk;//751-1000
            thisMaxRows = 30000;//chunk;                            
        </CFSCRIPT>
        <CFOUTPUT>
            chunk:#chunk#<BR>
            startRow1: #startRow1#<BR>
            startRow2:  #startRow2#<BR>
            startRow3:  #startRow3#<BR>
            startRow4:  #startRow4#<BR>
            thisMaxRows:#thisMaxRows#<BR>
        </CFOUTPUT>
        <CFFLUSH >
        <!--- see loginDisplayManyConsecutively.vbs for commments--->
        <CFSAVECONTENT VARIABLE="var_theVBSfile1">
            <!--- only needed in 1of4 --->
            Set IE1                = CreateObject("InternetExplorer.Application")
            Set shell              = CreateObject("WScript.Shell")
            shell.CurrentDirectory = "C:\Z\imagesDownloadBats"

            IE1.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
            IE1.Visible = false
                While IE1.Busy: WScript.Sleep 10: Wend
            IE1.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
                While IE1.Busy: WScript.Sleep 10: Wend
            IE1.navigate "https://sts.aceservices.com/adfs/ls/?wa=wsignout1.0"
                While IE1.Busy: WScript.Sleep 10: Wend
            IE1.navigate "https://acenet.aceservices.com/"
                While IE1.Busy: WScript.Sleep 10: Wend
Set ipf = IE1.document.all.UserName
ipf.Value = "acepartnernet\abilb1" 
Set ipf = IE1.document.all.Password
ipf.Value = "Matilda61615!" 
Call IE1.document.parentWindow.execScript("Login.submitLoginRequest()", "JavaScript") 
                While IE1.Busy: WScript.Sleep 10: Wend
            <!--- ok, now you can open the other 3 windows ---><!--- 
                shell.Run "HACK_THAT_BITCH_inTheAss_2of4.vbs"
                shell.Run "HACK_THAT_BITCH_inTheAss_3of4.vbs"
                shell.Run "HACK_THAT_BITCH_inTheAss_4of4.vbs" --->
            <!--- END only needed in 1of4 --->

        <!--- 111111111111111111111111111111111111111111111111111111111111111111111 --->
            <CFOUTPUT query="q_imagesNeeded"<!---  STARTROW="#startRow1#" MAXROWS="#thisMaxRows#" --->>
                Wscript.Echo "#vc_sku#"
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
                    Wscript.Echo "#CurrentRow#/#RecordCount#" & " moving now..."
                    shell.Run "moveAllImagesOutOfCache.bat"
                </CFIF>
            </CFOUTPUT>
            IE1.navigate "https://acenet.aceservices.com/"
                While IE1.Busy: WScript.Sleep 10: Wend

            'give it an extra 10 min to finish moving
            Wscript.Echo "sleeping 10 min"
            WScript.Sleep 600000

            shell.Run "moveAllImagesOutOfCache.bat"

            'end message
            Wscript.Echo "<CFOUTPUT>q_imagesNeeded.RecordCount:#q_imagesNeeded.RecordCount#; q_imagesNeeded.CurrentRow: #q_imagesNeeded.CurrentRow#</CFOUTPUT>"

            IE1.Quit
        </CFSAVECONTENT>
        <CFFILE ACTION="WRITE" FILE="C:\Z\imagesDownloadBats\HACK_THAT_BITCH_inTheAss_1only.vbs" OUTPUT="#var_theVBSfile1#" ADDNEWLINE="yes">

        HACK THAT BITCH! <CFOUTPUT>#q_imagesNeeded.RecordCount#</CFOUTPUT> 

<CFELSE>
    nothing submitted yet
</CFIF>
