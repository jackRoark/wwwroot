<!--- ==========================================================================

Template:       .cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:            
Date:           11/14/11 

Description:    

Notes:          

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFQUERY NAME="q_checkFirst" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_dailyTasks
    WHERE ch_date = '#URL.thisDate#'
    AND ch_day  = '#URL.thisDay#'
    AND vc_task = '#URL.thisTask#'
    AND b_done = 1
</CFQUERY>
<CFIF q_checkFirst.RecordCount EQ 0>
    <CFQUERY NAME="q_udpate" DATASOURCE="#application.bhsOrderInfo1#">
        INSERT INTO tb_dailyTasks(
            b_done,
            ch_date,
            ch_day, 
            vc_task 
        )VALUES(
            1,
            '#URL.thisDate#',
            '#URL.thisDay#',
            '#URL.thisTask#'
        )
    </CFQUERY>
<CFELSE>0</CFIF>