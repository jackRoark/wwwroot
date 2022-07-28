<CFSET thisStartTime = #DateAdd("n",5.5,Now())#>

<CFSCHEDULE
    action="update"
    task="testInsertIntoScratchDb"
    operation="HTTPRequest"
    startDate="#Now()#"
    startTime="#thisStartTime#"
    url="http://54.165.169.31/admin2.0/cfschedule_testInsert.cfm"
    interval="once">


<CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
    INSERT INTO tb_scratch(
        country,
        dt_now,
        Birth_Date
        )
    VALUES (
        'test .5 min',
        #Now()#,
         #thisStartTime#
        )
</CFQUERY>