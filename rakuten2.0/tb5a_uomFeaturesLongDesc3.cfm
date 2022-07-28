<!--- ==========================================================================

Template:           tb5a_uomFeaturesLongDesc3.cfm minint 
a.k.a.              ADMIN3.0

Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rak
Date:               10/23/19 3:18A Wednesday

Description:        it's like an admin3.0: after tb_detail5_admin is populated
                    from hotsheets, it scrapes uom, features, longDesc using
                    uom_CaseQuantity_ProductOverview_Description.vbs
                    tb2 gets updated below (update_tb2_uom_from_tbu.sql) but tb_longDes2 gets 
                    updated in "step 5. replace tbld2 with tbld3.sql"

Notes:              from template_formSteps.cfm
                    
                    currently gets manually copied to ec2C from vm
                    
                    this is:
                    pre-"steps" flow: -1.) uom_CaseQuantity_ProductOverview_Description
                    pre-"steps" flow:  0.) update_tb2_uom_from_tbu.sql 

                    does this: 
                    1.) kill_all_IE_wscript_cscript.bat
                    2.) uom_CaseQuantity_ProductOverview_Description.vbs via uom_tb5a.bat
                    3.) query tb_uom, tb_features, tb_longDesc3, tb_detail5_admin to check 
                        progress
                    4.) update_tb2_uom_from_tbu.sql
                    5.) IM tony

                    kept on ec2C, to use the bandwidth
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<!--- <CFDUMP VAR="#FORM#" EXPAND="yes"> --->
<STYLE>
    BODY{font-family: verdana; font-size: 12px;margin-left: 5px
        <CFIF isDefined("scrapeSecond")>
            ;background-color: aliceblue
        </CFIF>
    }
    HR{border:1px solid darkgreen;/*background-color: purple; height: 10px;*/}
    .fileInfo{color:darkgreen;font-weight:bold}
    .willDoThis{font-size:11px;color:brown;}
    .red{color:red;font-weight:bold}
    .green{color:darkgreen;font-weight:bold}
    .t{font-weight: bold;font-size:110%;color:purple;padding:20;display: block;}
    .header{font-size: 17px;font-weight: bold}
    DIV{display:none;}
    .done{color:darkgreen;font-size: 125%;font-weight: bold}
</STYLE>
<SCRIPT>
    function showDoneSteps(stepNumber){
        display1 = document.getElementById("IDdiv_donestep1").style;
        display2 = document.getElementById("IDdiv_donestep2").style;
        display3 = document.getElementById("IDdiv_donestep3").style;
        display4 = document.getElementById("IDdiv_donestep4").style;
        display11 = document.getElementById("IDdiv_donestep11").style;
        display12 = document.getElementById("IDdiv_donestep12").style;
        display13 = document.getElementById("IDdiv_donestep13").style;
        display14 = document.getElementById("IDdiv_donestep14").style;
        display15 = document.getElementById("IDdiv_donestep15").style;

        if (stepNumber >= 4 && stepNumber < 11){
            display1.display = "block";
            display2.display = "block";
            display3.display = "block";
            display4.display = "block";
        }else if (stepNumber >= 3 && stepNumber < 11){
            display1.display = "block";
            display2.display = "block";
            display3.display = "block";
        }else if (stepNumber >= 2 && stepNumber < 11){
            display1.display = "block";
            display2.display = "block";
        }else if (stepNumber >= 1 && stepNumber < 11){
            display1.display = "block";

        }else if (stepNumber >= 15){
            display11.display = "block";
            display12.display = "block";
            display13.display = "block";
            display14.display = "block";
            display15.display = "block";
        }else if (stepNumber >= 14){
            display11.display = "block";
            display12.display = "block";
            display13.display = "block";
            display14.display = "block";
        }else if (stepNumber >= 13){
            display11.display = "block";
            display12.display = "block";
            display13.display = "block";
        }else if (stepNumber >= 12){
            display11.display = "block";
            display12.display = "block";
        }else if (stepNumber >= 11){
            display11.display = "block";
        }

        if (stepNumber > 0){
            document.getElementById("IDhr").style.display = "block";
        }
        // alert(stepNumber);
    } 
</SCRIPT>
<cfset startTime = getTickCount() />
<SPAN class="header">
    <CFIF isDefined("scrapeSecond")>
        Scrape Second
        <CFSET thisURLstring = "?scrapeSecond">
    <CFELSE>
        Admin 3.1
        <CFSET thisURLstring = "">
    </CFIF><BR>
</SPAN><!--- 
    now it's: <CFOUTPUT>#DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmt")# </CFOUTPUT> --->
<SPAN class="willDoThis">
    (ignore anything in brown
    <A HREF="<CFOUTPUT>#thisURLstring#</CFOUTPUT>" class="willDoThis"><CFOUTPUT>#thisTemplate##thisURLstring#</CFOUTPUT></A>)
</SPAN>
<HR>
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
 <!--- for tb5a --------------------------------------------------------------------------- --->
<DIV id="IDdiv_donestep1">1.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(ran kill_all_IE_wscript_cscript)</SPAN>
</DIV>
<DIV id="IDdiv_donestep2">2.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(ran uom_tb5a.bat
        <I>uom...vbs, comingFrom_tb5a</I>)
    </SPAN>
</DIV>
<DIV id="IDdiv_donestep3">3.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(checked if it was moving
        <I>queried tb5a</I>)
    </SPAN>
</DIV>
<DIV id="IDdiv_donestep4">4.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(confirmed it was moving
        <I>showed end message</I>)
    </SPAN>
</DIV>
<!--- for scanSecond ---------------------------------------------------------------------- --->
<DIV id="IDdiv_donestep11">1.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(confirmed admin3.0 was done, ran kill)</SPAN>
</DIV>
<DIV id="IDdiv_donestep12">2.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(ran update_tb2_uom_from_tbu.sql</SPAN>
</DIV>
<DIV id="IDdiv_donestep13">3.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(ran uom_vbs__comingFrom_scrapeSecond.bat
        <I>uom...vbs, comingFrom_tb5a</I>)
    </SPAN>
</DIV>
<DIV id="IDdiv_donestep14">4.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(checked if it was moving
        <I>queried tb5a</I>)
    </SPAN>
</DIV>
<DIV id="IDdiv_donestep15">5.)
    <SPAN class="done">done</SPAN>
    <SPAN class="willDoThis">(confirmed it was moving
        <I>showed end message</I>)
    </SPAN>
</DIV>
<HR ID="IDhr" style="display:none">



<!--- kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill  --->
<!--- kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill  --->
<!--- kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill kill  --->
<CFIF IsDefined("FORM.formSubmitName_kill")>
    <CFSCRIPT>
        if(IsDefined("scrapeSecond")){
            showDoneStepNumber = 11;
            nextButtonBlurb1 = "complete step 2";
            nextButtonBlurb2 = "update_tb2_uom_from_tbu"
            setFormTo        = "formSubmitName_update_tb2";

            stepBlurb1 = "2.) now click """ & nextButtonBlurb1 &""" button:";
            stepBlurb2 = "";
        }else{
            showDoneStepNumber = 1;
            nextButtonBlurb1 = "complete step 2";
            nextButtonBlurb2 = "will open ie, sleep, run uom_tb5a.bat"
            setFormTo        = "formSubmitName_uom_vbs";

            stepBlurb1 = "2.) now click """ & nextButtonBlurb1 &""" button:";
            stepBlurb2 = "lerm ipsum";

        }
    </CFSCRIPT>
    <CFOUTPUT><SCRIPT>showDoneSteps(#showDoneStepNumber#)</SCRIPT></CFOUTPUT>
    <CFFLUSH>
    <CFOUTPUT>
        #stepBlurb1#<BR>
            <CFFLUSH>
            <!--- <SPAN class="willDoThis">doing kill_all_IE_wscript_cscript <BR> --->
            <CFEXECUTE 
                NAME       = "C:\Z\scrapes\kill_all_IE_wscript_cscript.bat"
                outputFile = "C:\Z\scrapes\outputFile_kill_all_IE_wscript_cscript.txt"  
                errorFile  = "C:\Z\scrapeserrorFile_kill_all_IE_wscript_cscript.txt"  >
            </CFEXECUTE>
            <!--- did it. now run uom_CaseQuantity_ProductOverview_Description.vbs:</SPAN><BR> --->
        <FORM method="post">
            <DIV style="padding:3;display:block"></DIV>
            <INPUT type="submit" name="#setFormTo#" value="complete step 2"> <SPAN 
            class="willDoThis">(#nextButtonBlurb2#)</SPAN>
        </FORM>
    </CFOUTPUT>




<!--- uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom  --->
<!--- uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom  --->
<!--- uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom_vbs  uom  --->
<CFELSEIF IsDefined("FORM.formSubmitName_uom_vbs")>
    <CFSCRIPT>
        if(IsDefined("scrapeSecond")){
            showDoneStepNumber = 13;
            nextButtonBlurb1 = "complete step 4";
            nextButtonBlurb2 = "query tbu";
            setFormTo        = "formSubmitName_query_tbu";

            stepBlurb1 = "4.) now check if it's moving by clicking """ & nextButtonBlurb1 &""" button";
            // stepBlurb2 = "";
            // whichBat    = "C:\Z\scrapes\uom_vbs__comingFrom_scrapeSecond.bat";
            whichBat    = "C:\Z\scrapes\uom_vbs__schtasks_scrapeSecond.bat";

        }else{
            showDoneStepNumber = 2;
            nextButtonBlurb1 = "complete step 3";
            nextButtonBlurb2 = "query tb5a twice"
            setFormTo        = "formSubmitName_query_tb5a_twice";

            stepBlurb1 = "3.) now check if it's moving by clicking """ & nextButtonBlurb1 &""" button";
            // stepBlurb2 = "";
            whichBat   = "C:\Z\scrapes\uom_vbs__schtasks_admin31.bat";

        }
        whichOutput = "C:\Z\scrapes\outputFile_tb5a_uomFeaturesLongDesc3_" & DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "HHmmss") & ".txt";
        whichError  = "C:\Z\scrapes\errorFile_tb5a_uomFeaturesLongDesc3_" & DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "HHmmss") & ".txt";
    </CFSCRIPT>
    <CFOUTPUT><SCRIPT>showDoneSteps(#showDoneStepNumber#)</SCRIPT></CFOUTPUT>
    <CFFLUSH>
    <CFOUTPUT>
        #stepBlurb1#<BR>
        <CFFLUSH>
        <!--- running this now... --->
        <CFEXECUTE 
            NAME       = "C:\Program Files\Internet Explorer\iexplore.exe"
            outputFile = "C:\Z\scrapes\outputFile_tb5a_uomFeaturesLongDesc3_ie.txt"  
            errorFile  = "C:\Z\scrapes\errorFile_tb5a_uomFeaturesLongDesc3_ie.txt"  >
        </CFEXECUTE>
        <!--- <SPAN class="willDoThis">opened ie and waiting 3 seconds/SPAN> --->
        <CFFLUSH>
        <CFSCRIPT>sleep(3001);</CFSCRIPT>
        <CFEXECUTE 
            NAME       = #whichBat#
            outputFile = #whichOutput#
            errorFile  = #whichError#>
        </CFEXECUTE>
        <FORM method="post">
            <DIV style="padding:3;display:block"></DIV>
            <INPUT type="submit" name="#setFormTo#" value="#nextButtonBlurb1#"> <SPAN 
            class="willDoThis">(#nextButtonBlurb2#)</SPAN>
        </FORM>
    </CFOUTPUT>




<!--- query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu--->
<!--- query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu--->
<!--- query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu  query_tbu--->
<!--- this needs to go before next block because next block has " OR IsDefined("scrapeSecond")" --->
<CFELSEIF IsDefined("FORM.formSubmitName_query_tbu")>
    <CFSCRIPT>
        if(IsDefined("scrapeSecond")){
            showDoneStepNumber = 14;
            nextButtonBlurb1 = "complete step 5";
            nextButtonBlurb2 = "done message";
            setFormTo        = "formSubmitName_DONE";

            stepBlurb1 = "5.) if green number is greater than zero, click """ & nextButtonBlurb1 &""" button";
            stepBlurb2 = "if it's not, click ""check again"" button or tell Tony";
        }else{
            // showDoneStepNumber = 3;
            // nextButtonBlurb1 = "complete step 2";
            // nextButtonBlurb2 = "show done message"
            // setFormTo        = "formSubmitName_DONE";

            // stepBlurb1 = "4.) if it's moving, click """ & nextButtonBlurb1 &""" button";
            // stepBlurb2 = "if it's not moving, click ""check again"" button or tell Tony";

        }
    </CFSCRIPT>
    <CFOUTPUT><SCRIPT>showDoneSteps(#showDoneStepNumber#)</SCRIPT></CFOUTPUT>
    <CFFLUSH>
    <CFSET dateFromWhichToCheck = DateTimeFormat(Now(), "MM/dd/yy")>
    <!--- tbu count --->
    <CFQUERY NAME="q_tbu_count" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) as startedAt
        FROM dbo.tb_uom tbu
    </CFQUERY>
    <!--- tbu count left to go --->
    <CFQUERY NAME="q_tbu_left" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) as leftToGo
        FROM dbo.tb_uom tbu
        -- updated today:
        WHERE dt_dateUpdated > '#dateFromWhichToCheck#'
    </CFQUERY>
    <CFOUTPUT>
        #stepBlurb1#<BR>
        <SPAN style="padding-left:17">&nbsp;</SPAN>(#stepBlurb2#):
            <BLOCKQUOTE></BLOCKQUOTE>
                done today: <SPAN class="green">#q_tbu_left.leftToGo#</SPAN><BR>
                (date <&nbsp;#dateFromWhichToCheck#: #q_tbu_count.startedAt#)<BR>
            </BLOCKQUOTE><BR> 
        <FORM method="post">
                <INPUT type="submit" name="#setFormTo#" value="#nextButtonBlurb1#"> 
                <SPAN class="willDoThis">(#nextButtonBlurb2#)</SPAN>
            <DIV style="padding:3;display:block"></DIV>
                <INPUT type="submit" name="formSubmitName_query_tbu" value="check again"> 
                <SPAN class="willDoThis">(query tbu)</SPAN>
        </FORM>
    </CFOUTPUT>







<!--- update_tb2  update_tb2  update_tb2  update_tb2  update_tb2  update_tb2  update_tb2  u --->
<!--- update_tb2  update_tb2  update_tb2  update_tb2  update_tb2  update_tb2  update_tb2  u --->
<CFELSEIF IsDefined("FORM.formSubmitName_update_tb2")>
    <CFOUTPUT><SCRIPT>showDoneSteps(12)</SCRIPT></CFOUTPUT>
    <CFFLUSH>
    <SCRIPT>showDoneSteps(12)</SCRIPT>
    3a.) wait 2 minutes for purple message to appear below (now it's: <CFOUTPUT>#DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmt")# </CFOUTPUT>)<BR><BR>
    <CFFLUSH>
    <CFQUERY NAME="q_updateInsert_tb2_tbcn" DATASOURCE="#application.bhs_inventory1#" result="thisResult">
        <CFINCLUDE TEMPLATE="update_tb2_uom_from_tbu.sql">
    </CFQUERY>
    3b.) IM Tony purple message below: <BR>
    <CFOUTPUT>
        <DIV class="t">
            update_tb2_uom_from_tbu.sql was run. 
            thisResult.RecordCount:   #thisResult.RecordCount#; 
            thisResult.ExecutionTime: #thisResult.ExecutionTime#</DIV><BR>
    </CFOUTPUT>
    3c.) click "complete step 4" button:
    <FORM method="post">
        <DIV style="padding:3;display:block"></DIV>
        <INPUT type="submit" name="formSubmitName_uom_vbs" value="complete step 4"> <SPAN 
        class="willDoThis">will open uom_vbs (scrapeSecond)</SPAN>
    </FORM>





<!--- DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE  --->
<!--- DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE  --->
<!--- DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE DONE  --->
<CFELSEIF IsDefined("FORM.formSubmitName_DONE")>
    <CFSCRIPT>
        if(IsDefined("scrapeSecond")){
            showDoneStepNumber = 15;
            nextButtonBlurb1 = "complete step 2";
            nextButtonBlurb2 = "kill_all_IE_wscript_cscript";
            nextButtonBlurb3 = "query tb5q";
            setFormTo        = "formSubmitName_kill";

            stepBlurb1 = "6.) <SPAN class=""done"">done</SPAN> with Scrape Second. close this window and go back to DT.";
        }else{
            showDoneStepNumber = 4;
            nextButtonBlurb1 = "complete step 5";
            nextButtonBlurb2 = "show done message"
            nextButtonBlurb3 = "query tb5q twice";
            setFormTo        = "formSubmitName_DONE";

            stepBlurb1 = "5.) <SPAN class=""done"">done</SPAN> with admin3.1. close this window and go back to DT.";

        }
    </CFSCRIPT>
    <CFOUTPUT><SCRIPT>showDoneSteps(#showDoneStepNumber#)</SCRIPT></CFOUTPUT>
    <CFFLUSH>
    <SCRIPT>showDoneSteps(#showDoneStepNumber#)</SCRIPT>
    <CFOUTPUT>#stepBlurb1#</CFOUTPUT>






<!--- query_tb5a_twice  query_tb5a_twice  query_tb5a_twice  query_tb5a_twice  query_tb5a_tw --->
<!--- query_tb5a_twice  query_tb5a_twice  query_tb5a_twice  query_tb5a_twice  query_tb5a_tw --->
<!--- query_tb5a_twice  query_tb5a_twice  query_tb5a_twice  query_tb5a_twice  query_tb5a_tw --->
<CFELSEIF IsDefined("FORM.formSubmitName_query_tb5a_twice") OR IsDefined("scrapeSecond")>
    <CFSCRIPT>
        if(IsDefined("scrapeSecond")){
            showDoneStepNumber = 00;
            nextButtonBlurb1 = "complete step 1";
            nextButtonBlurb2 = "kill_all_IE_wscript_cscript";
            nextButtonBlurb3 = "query tb5q";
            setFormTo        = "formSubmitName_kill";

            stepBlurb1 = "if Admin 3.1 finished (green = 0), click """ & nextButtonBlurb1 &""" button";
            stepBlurb2 = "if it's not finished, come back later and click ""check again"" button";
        }else{
            showDoneStepNumber = 3;
            nextButtonBlurb1 = "complete step 5";
            nextButtonBlurb2 = "show done message"
            nextButtonBlurb3 = "query tb5q twice";
            setFormTo        = "formSubmitName_DONE";

            stepBlurb1 = "4.) if it's moving, click """ & nextButtonBlurb1 &""" button";
            stepBlurb2 = "if it's not moving, click ""check again"" button or tell Tony";

        }
    </CFSCRIPT>
    <CFOUTPUT><SCRIPT>showDoneSteps(#showDoneStepNumber#)</SCRIPT></CFOUTPUT>
    <CFFLUSH>
    <CFSET dateFromWhichToCheck = DateTimeFormat(Now(), "MM/dd/yy")><!--- 
    <CFSET dateFromWhichToCheck = '11/7/19'> ---><!--- 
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
    </CFQUERY> --->
    <!--- tb5a count --->
    <CFQUERY NAME="q_tb5a_startedAt" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) as startedAt
        FROM dbo.tb_detail5_admin tb5a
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
    </CFQUERY>    <!--- 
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
                        <CFIF q_tb5a_leftToGo.leftToGo EQ 0><SPAN class="green">----goto step 4.) c.) below</SPAN></CFIF></SPAN>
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
                </CFIF>     ---><!--- 
    <CFIF q_tb5a_leftToGo.leftToGo NEQ 0> --->
    <CFIF NOT isDefined("FORMSUBMITNAME_QUERY_TB5A_TWICE")>
        <CFSET onOrOff = "DISABLED">
    <CFELSE>
        <CFSET onOROff = "">
    </CFIF>
    <SCRIPT>
        function sayWTF(){
            if(document.getElementByName("<CFOUTPUT>#setFormTo#</CFOUTPUT>").disabled == true;){
                alert("why you tring");
                return false;
            } 

        }
    </SCRIPT>
    <CFOUTPUT>
        #stepBlurb1#<BR>
        <SPAN style="padding-left:17">&nbsp;</SPAN>(#stepBlurb2#):
            <BLOCKQUOTE></BLOCKQUOTE>
                total to do: <SPAN class="red">#q_tb5a_startedAt.startedAt#</SPAN><BR>
                left to go: <SPAN class="green">#q_tb5a_leftToGo.leftToGo#</SPAN><BR>
                <SPAN class="willDoThis">#dateFromWhichToCheck#</SPAN>
            </BLOCKQUOTE><BR> 
        <FORM method="post">
                <INPUT type="submit" name="formSubmitName_query_tb5a_twice" value="check again"> 
                <SPAN class="willDoThis">(#nextButtonBlurb3#)</SPAN>
            <DIV style="padding:3;display:block"></DIV>
                <INPUT type="submit" name="#setFormTo#" value="#nextButtonBlurb1#" #onOROff# onclick="sayWTF()"> 
                <SPAN class="willDoThis">(#nextButtonBlurb2#)</SPAN>
        </FORM>
    </CFOUTPUT>




<!--- start (admin3.1 only) start (admin3.1 only) start (admin3.1 only) start (admin3.1 onl --->
<!--- start (admin3.1 only) start (admin3.1 only) start (admin3.1 only) start (admin3.1 onl --->
<!--- start (admin3.1 only) start (admin3.1 only) start (admin3.1 only) start (admin3.1 onl --->
<CFELSEIF NOT IsDefined("scrapeSecond")>
    1.) begin by clicking "complete step 1" button: <BR>
    <CFFLUSH>
    <FORM method="post">
        <DIV style="padding:3;display:block"></DIV>
        <INPUT type="submit" name="formSubmitName_kill" value="complete step 1"> <SPAN 
        class="willDoThis">(will run kill_all_IE_wscript_cscript)</SPAN>
    </FORM><!--- 
    <HR>
    <DIV style="padding:15;color:blue;font-size:smaller;background-color:#eeeeee">
        jump to last step to check progress:<BR>
    
        <FORM method="post">
            <DIV style="padding:3;display:block"></DIV>
            <INPUT type="submit" name="formSubmitName_goto4" value="goto 4"> <SPAN 
        </FORM>
    </DIV> --->



<CFELSE>
    error
</CFIF>



