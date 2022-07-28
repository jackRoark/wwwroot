<!--- ==========================================================================

Template:           dropCreate_tb_liveImages.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               2/14/17 3:29P Tuesday  

Description:        THIS IS WHERE i LEFT OFF!
                    
                    7/25/18 3:26A Wednesday
                    all set


=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<STYLE>
    BODY{font-family: verdana}
</STYLE>
<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_liveImages</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<!--- 222222222222222222222222222222222222222222222222222222222222222222222 --->
<CFIF IsDefined("FORM.bcpFillIt")>
    1.) Wait about a few seconds for box to appear below:<BR>
    <CFFLUSH>
    <CFEXECUTE 
        NAME     ="c:\WINDOWS\system32\cmd.exe" <!--- 
        ARGUMENTS="/c   Z:\imagesUploadBats_gsutil\runBcp_live_images.bat"  --->
        ARGUMENTS="/c C:\Z\imagesUploadBats_gsutil\runBcp_live_images_vm.bat" 
        TIMEOUT  ="180" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE> 
    <TEXTAREA STYLE="width:500;height:300;" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT></TEXTAREA>
    <BR><BR>
    2.) Copy the contents of the box above and send to Tony<BR><BR><!--- 
    one sec, while I kiss the sky....<BR> --->
    wait a few more seconds for Step 3.) to appear....<BR>
    <CFFLUSH>
    <CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_liveImages
        SET vc_sku = LEFT(vc_name,PATINDEX('%[a-n]%' , vc_name )-1 )
    </CFQUERY>

    3.) Copy the contents of the powder blue box below and send to Tony:

    <DIV align=left>
        <IFRAME name="left" src="dropCreate_tb_liveImages_tbliNewCount.cfm" style="height:50;width:400">
        </IFRAME>
    </DIV><BR>
    4.) Close this window and go back to DT
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(2 of 2)</SPAN>
<!--- 111111111111111111111111111111111111111111111111111111111111111111111 --->
<CFELSEIF IsDefined("FORM.dropCreate_tb_liveImages")>
    <CFQUERY NAME="q_dropCreate" DATASOURCE="#application.bhs_inventory1#">
        IF OBJECT_ID('dbo.tb_liveImages', 'U') IS NOT NULL
            DROP TABLE tb_liveImages; 

        CREATE TABLE tb_liveImages(
            vc_size varchar  (8),
            ch_date char    (20),
            vc_name varchar (12),
            vc_sku varchar(8)
        )
    </CFQUERY>
    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_liveImages
    </CFQUERY>  
    total rows in <B>tb_liveImages</B> -->  <SPAN style="color:blue"><CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT></SPAN><BR><BR>
    If the blue number above = 0, click here:<BR>
    <FORM method="post"><INPUT type="submit" name="bcpFillIt" value="bcpFillIt images"></FORM><BR>
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(1 of 2)</SPAN>

<!--- 000000000000000000000000000000000000000000000000000000000000000000000 --->    
<CFELSE>
    Click here:
    <FORM method="post"><INPUT type="submit" name="dropCreate_tb_liveImages" value="drop/create tb_liveImages"></FORM><BR>
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(0 of 2)</SPAN>


</CFIF>
