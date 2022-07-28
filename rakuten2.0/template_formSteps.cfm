<!--- ==========================================================================

Template:           template_formSteps.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rak
Date:               10/22/19 2:01P Tuesday

Description:        from dropCreate_tb_rakLiveMinimal.cfm
                    for admin pages with several steps
Notes:              
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>

<STYLE>
    BODY{font-family: verdana}
    HR{border:2px solid darkgreen;/*background-color: purple; height: 10px;*/}
    .fileInfo{color:darkgreen;font-weight:bold}
    .willDoThis{color:grat;font-size:11px;color:brown;}
</STYLE>
<cfset startTime = getTickCount() />

now it's: <CFOUTPUT>#DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmt")# </CFOUTPUT>
<SPAN class="willDoThis">(ignore anything in brown <A HREF="<CFOUTPUT>#thisTemplate#</CFOUTPUT>" class="willDoThis"><CFOUTPUT>#thisTemplate#</CFOUTPUT></A>)</SPAN><HR>
<!--- 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111 --->
<!--- moved to bottom --->





<!--- 2222222222222222222222222222222222222222222222222222222222222222222222222222222222222 --->
<CFIF IsDefined("FORM.formSubmitName_goto2")>
    2.) now it's running. <BR>
    <CFFLUSH>
    <CFEXECUTE 
        NAME       = "c:\Windows\System32\cscript.exe"
        arguments  = "\\25.18.124.16\z\scrapes\uom_CaseQuantity_ProductOverview_Description.vbs"
        outputFile = "C:\temp\outputFile.txt"  
        errorFile  = "C:\temp\errorFile.txt"  >
    </CFEXECUTE>

    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto3" value="formValueName_goto3"> <SPAN 
        class="willDoThis">(will convert to tsv)</SPAN>
    </FORM>

<!--- 3333333333333333333333333333333333333333333333333333333333333333333333333333333333333 --->
<CFELSEIF IsDefined("FORM.formSubmitName_goto3")>
    3.) Wait for two <BR><BR>
    <CFFLUSH>
    <CFQUERY NAME="q_uom" DATASOURCE="#application.bhs_inventory1#" maxrows="1">
        SELECT vc_sku, vc_romance , dt_dateUpdated
        FROM tb_uom 
        WHERE dt_dateUpdated > '<CFOUTPUT>#DateTimeFormat(Now(), "MM/dd/yy", "GMT")#</CFOUTPUT>'
        ORDER BY dt_dateUpdated DESC     
    </CFQUERY>
    <CFQUERY NAME="q_features" DATASOURCE="#application.bhs_inventory1#" maxrows="1">
        SELECT vc_sku, dt_dateUpdated
        FROM dbo.tb_features
        WHERE dt_dateUpdated > '<CFOUTPUT>#DateTimeFormat(Now(), "MM/dd/yy", "GMT")#</CFOUTPUT>'
        ORDER BY dt_dateUpdated DESC
    </CFQUERY>
    <CFQUERY NAME="q_bullets" DATASOURCE="#application.bhs_inventory1#" maxrows="1">
        SELECT vc_sku, dt_dateUpdated
        FROM dbo.tb_longDesc3
        WHERE dt_dateUpdated > '<CFOUTPUT>#DateTimeFormat(Now(), "MM/dd/yy", "GMT")#</CFOUTPUT>'
        ORDER BY dt_dateUpdated DESC     
    </CFQUERY>
    <CFOUTPUT>
        <B>#q_uom.RecordCount#</B><BR>
        #q_uom.vc_sku#,      #q_uom.vc_romance#,  #q_uom.dt_dateUpdated#<BR><BR>

        <B>#q_features.RecordCount#</B><BR>
        #q_features.vc_sku#,                      #q_features.dt_dateUpdated#<BR><BR>

        <B>#q_bullets.RecordCount#</B><BR>
        #q_bullets.vc_sku#,                       #q_bullets.dt_dateUpdated#<BR>
    </CFOUTPUT>
    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto3" value="formValueName_goto3"> <SPAN 
        class="willDoThis">again</SPAN>
    </FORM>
    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto4" value="formValueName_goto4"> <SPAN 
        class="willDoThis">goto 4</SPAN>
    </FORM>

<!--- 4444444444444444444444444444444444444444444444444444444444444444444444444444444444444 --->
<CFELSEIF IsDefined("FORM.formSubmitName_goto4")>
    4.) Wait about 25 seconds for instructions:....<BR>
    <!---  --->
    <CFFLUSH>
    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_rakLiveMinimal
    </CFQUERY>
    <TEXTAREA rows="1" cols="65" 
        onclick="this.select()" 
        READONLY
        style="color:darkgreen;font-weight:bold;background-color:lightgreen">
Total rows in tb_rakLiveMinimal after bcp in: <CFOUTPUT>#q_success.numberOfRows#</CFOUTPUT>
    </TEXTAREA><BR>

    IM Tony the green message above.<BR>

    Close this window and go back to DT.


<!--- 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111 --->
<CFELSE>
    1.) begin by.. <BR>
    <CFFLUSH>
    <FORM method="post">
        <INPUT type="submit" name="formSubmitName_goto2" value="formValueName_goto2"> <SPAN 
        class="willDoThis">(will run kill_all_IE_wscript_cscript)</SPAN>
    </FORM>
</CFIF>



