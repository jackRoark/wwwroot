<!--- ==========================================================================

Template:           newImages.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rak
Date:               12/04/19 6:37P Wednesday

Description:        

Notes:              from tb5a_uomFeaturesLongDesc3

                    does this: 
                    1.) 
                    2.) 
                    3.) 
                        
                    4.) 
                    5.) 

                    7/09/20 3:58A Thursday
                    wtf is this? got started on an image upload admin?
                    yeah, see add 'get images' after tb5a, started newImages.cfm
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">

<STYLE>
    BODY{font-family: verdana}
    HR{border:2px solid darkgreen;/*background-color: purple; height: 10px;*/}
    .fileInfo{color:darkgreen;font-weight:bold}
    .willDoThis{font-size:11px;color:brown;}
    .red{color:red;font-weight:bold}
    .green{color:darkgreen;font-weight:bold}
    .t{font-weight: bold;font-size:110%;color:purple;padding:20;}
</STYLE>
<cfset startTime = getTickCount() />

now it's: <CFOUTPUT>#DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmt")# </CFOUTPUT>
<SPAN class="willDoThis">(ignore anything in brown <A HREF="<CFOUTPUT>#thisTemplate#</CFOUTPUT>" class="willDoThis"><CFOUTPUT>#thisTemplate#</CFOUTPUT></A>)</SPAN><HR>
<!--- 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111 --->
<!--- moved to bottom --->



<!--- 
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
COPY THIS FILE AND BELOW FILES TO EC2C (18.212.84.157) AFTER EVERY EDIT!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 --->

<!--- 2222222222222222222222222222222222222222222222222222222222222222222222222222222222222 --->
<CFIF IsDefined("FORM.formSubmitName_goto2")>
    2.) now click "goto 3" button: <SPAN class="willDoThis">doing kill_all_IE_wscript_cscript <BR>
        <CFFLUSH>
        <CFEXECUTE 
            NAME       = "C:\Z\imagesUploadBats_gsutil\windowPopper_uploadToGcloud_vm.bat"
            outputFile = "C:\Z\scrapes\outputFile_kill_all_IE_wscript_cscript.txt"  
            errorFile  = "C:\Z\scrapeserrorFile_kill_all_IE_wscript_cscript.txt"  >
        </CFEXECUTE>
        did it. now run uom_CaseQuantity_ProductOverview_Description.vbs:</SPAN><BR>
    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto3" value="goto 3"> <SPAN 
        class="willDoThis">(will run uom_CaseQuantity_ProductOverview_Description.vbs)</SPAN>
    </FORM>

<!--- 3333333333333333333333333333333333333333333333333333333333333333333333333333333333333 --->
<CFELSEIF IsDefined("FORM.formSubmitName_goto3")>
    3.) now .......... by clicking the goto 4 button: <BR><!--- 
    <CFFLUSH>
    <CFEXECUTE 
        NAME       = "C:\Z\scrapes\uom_tb5a.bat"
        outputFile = "C:\Z\scrapes\outputFile_tb5a_uomFeaturesLongDesc3.txt"  
        errorFile  = "C:\Z\scrapes\errorFile_tb5a_uomFeaturesLongDesc3.txt"  >
    </CFEXECUTE> --->
    <SPAN class="willDoThis">nothing's running.</SPAN>
    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto4" value="goto 4"> <SPAN 
        class="willDoThis">(will query 3 dBs)</SPAN>
    </FORM>

<!--- 4444444444444444444444444444444444444444444444444444444444444444444444444444444444444 --->
<CFELSEIF IsDefined("FORM.formSubmitName_goto4")>
    4.) a.) wait 30 seconds, then click "goto 4" button, to see if it's moving<BR> 
    4.) b.) check every 2 hours until <SPAN class="red">red</SPAN> number is zero.<BR><BR>
    <CFFLUSH>
    <CFSET dateFromWhichToCheck = DateTimeFormat(Now(), "MM/dd/yy")><!--- 
    <CFSET dateFromWhichToCheck = '11/7/19'> --->
    <CFQUERY NAME="q_uom" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 vc_sku, vc_romance , dt_dateUpdated
        FROM tb_uom 
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
        ORDER BY dt_dateUpdated DESC     
    </CFQUERY>
    <CFQUERY NAME="q_features" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 vc_sku, dt_dateUpdated
        FROM dbo.tb_features
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
        ORDER BY dt_dateUpdated DESC
    </CFQUERY>
    <CFQUERY NAME="q_bullets" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 vc_sku, dt_dateUpdated
        FROM dbo.tb_longDesc3
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
        ORDER BY dt_dateUpdated DESC     
    </CFQUERY>

    <CFQUERY NAME="q_uom_count" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(DISTINCT vc_sku) as leftToGo
        FROM tb_uom 
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
    </CFQUERY>
    <CFQUERY NAME="q_features_count" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(DISTINCT vc_sku) as leftToGo
        FROM dbo.tb_features
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
    </CFQUERY>
    <CFQUERY NAME="q_bullets_count" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(DISTINCT vc_sku) as leftToGo
        FROM dbo.tb_longDesc3
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
    </CFQUERY>
    <!--- tb5a count left to go --->
    <CFQUERY NAME="q_tb5a_leftToGo" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(vc_sku) as leftToGo
        FROM dbo.tb_detail5_admin tb5a
        WHERE NOT EXISTS(
            SELECT 1
            FROM tb_longDesc3 tbl3
            WHERE tb5a.vc_sku = tbl3.vc_sku
            AND dt_dateUpdated > '#dateFromWhichToCheck#'
        )
    </CFQUERY>
    <CFIF q_tb5a_leftToGo.leftToGo NEQ 0>
        <SPAN class="willDoThis">
        <CFOUTPUT>
            <B>#q_uom_count.leftToGo#</B><BR>
            #q_uom.vc_sku#,      #q_uom.vc_romance#,  #q_uom.dt_dateUpdated#<BR><BR>

            <B>#q_features_count.leftToGo#</B><BR>
            #q_features.vc_sku#,                      #q_features.dt_dateUpdated#<BR><BR>

            <B>#q_bullets_count.leftToGo#</B><BR>
            #q_bullets.vc_sku#,                       #q_bullets.dt_dateUpdated#<BR>
            <BR>
        </SPAN>
            left to go: <SPAN class="red">#q_tb5a_leftToGo.leftToGo# 
            <CFIF q_tb5a_leftToGo.leftToGo EQ 0><SPAN class="green">---->goto step 4.) c.) below</SPAN></CFIF></SPAN>
        </CFOUTPUT>
        <FORM method="post">
            <INPUT type="submit" name="formSubmitName_goto4" value="goto 4"> <SPAN 
            class="willDoThis">check again</SPAN>
        </FORM>
    <CFELSE>
        <DIV style="background-color:#ffff80">
            4.) c.)<BR>
            Now that "left to go" = 0, click "goto 5" button
            <FORM method="post">
                <INPUT type="submit" name="formSubmitName_goto5" value="goto 5"> <SPAN 
                class="willDoThis">update tb2/cn</SPAN>
            </FORM>
        </DIV>
    </CFIF>    
<!--- 5555555555555555555555555555555555555555555555555555555555555555555555555555555555555 --->
<CFELSEIF IsDefined("FORM.formSubmitName_goto5")>
    5.) a.) wait 2 minutes for purple message to appear below<BR><BR>
    <CFFLUSH>
    <CFQUERY NAME="q_updateInsert_tb2_tbcn" DATASOURCE="#application.bhs_inventory1#" result="thisResult">
        <CFINCLUDE TEMPLATE="update_tb2_uom_from_tbu.sql">
    </CFQUERY>
    5.) b.) IM Tony purple message below: <BR>
    <CFOUTPUT>
        <DIV class="t">
            update_tb2_uom_from_tbu.sql was run. 
            thisResult.RecordCount:   #thisResult.RecordCount#; 
            thisResult.ExecutionTime: #thisResult.ExecutionTime#</DIV><BR><BR>
    </CFOUTPUT>
    5.) c.) all set with Admin3.0. Close this window and goto next task.
<!--- 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111 --->
<CFELSE>
    1.) begin by clicking "goto 2" button: <BR>
    <CFFLUSH>
    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto2" value="goto 2"> <SPAN 
        class="willDoThis">(C:\Z\imagesUploadBats_gsutil\windowPopper_uploadToGcloud_vm.bat)</SPAN>
    </FORM>
    <HR>
</CFIF>



