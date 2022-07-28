<!--- ==========================================================================

   Template:    .cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:     

Description:    
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>stats</TITLE>

<!--- <CFQUERY NAME="q_l2" DATASOURCE="#application.bhs_inventory1#">    
    SELECT count(*) AS tDescription --TOP 1 vc_sku AS in_aceNumber
                FROM tb_detail5_admin
                WHERE vc_sku NOT IN (
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    WHERE vc_reasonDeleted = 'admin2.0 qtys'
                    AND dt_dateUpdated > #DateAdd("D",-7 ,Now())#
                )
    and ch_status = 'l2'
</CFQUERY>

<CFQUERY NAME="q_n2" DATASOURCE="#application.bhs_inventory1#">
    SELECT count(*) AS tNEW--TOP 1 vc_sku AS in_aceNumber
                FROM tb_detail5_admin
                WHERE vc_sku NOT IN (
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    WHERE vc_reasonDeleted = 'admin2.0 qtys'
                    AND dt_dateUpdated > #DateAdd("D",-7 ,Now())#
                )
    and ch_status = 'n2'
</CFQUERY>

<CFQUERY NAME="q_v2" DATASOURCE="#application.bhs_inventory1#">
    SELECT count(*) AS tVI--TOP 1 vc_sku AS in_aceNumber
                FROM tb_detail5_admin
                WHERE vc_sku NOT IN (
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    WHERE vc_reasonDeleted = 'admin2.0 qtys'
                    AND dt_dateUpdated > #DateAdd("D",-7 ,Now())#
                )
    and ch_status =  'v2'
</CFQUERY>

<CFQUERY NAME="q_02" DATASOURCE="#application.bhs_inventory1#">
    SELECT count(*) AS tNull_notLive--TOP 1 vc_sku AS in_aceNumber
                FROM tb_detail5_admin
                WHERE vc_sku NOT IN (
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    WHERE vc_reasonDeleted = 'admin2.0 qtys'
                    AND dt_dateUpdated > #DateAdd("D",-7 ,Now())#
                )
    and ch_status IS NULL
</CFQUERY>

<CFSET total = q_l2.tDescription + q_n2.tNEW + q_v2.tVI + q_02.tNull_notLive >
<CFQUERY NAME="q_howManyDoneToday" DATASOURCE="#application.bhs_inventory1#">        
    SELECT COUNT(in_aceNumber) AS 'doneToday'
    FROM  tb_canceledNew_admin 
    WHERE dt_dateUpdated > '#DateFormat(Now(),"mm/dd/yy")#'
</CFQUERY>  

<STYLE>
   TABLE{border-collapse: collapse;}
   TD   {padding:4;font-family:tahoma;font-size:11px;border:1px solid gray}
</STYLE>
<CFOUTPUT>
    <TABLE>
        <TR style="font-weight:bold">
            <TD>
                status</TD>
            <TD>
                left to go</TD>
        </TR>
        <TR>
            <TD>
                need description</TD>
            <TD>
                #q_l2.tDescription#</TD>
        </TR>
        <TR>
            <TD>
                new</TD>
            <TD>
                #q_n2.tNEW#</TD>
        </TR>
        <TR>
            <TD>
                vi</TD>
            <TD>
                #q_v2.tVI#</TD>
        </TR>
        <TR>
            <TD>
                not live</TD>
            <TD>
                #q_02.tNull_notLive#</TD>
        </TR>
    </TABLE>
<BR><BR>
    <TABLE>
        <TR style="font-weight:bold;color:purple    ">
            <TD>
                done today</TD>
            <TD>
                total left to go</TD>
        </TR>
        <TR>
            <TD>
                #q_howManyDoneToday.doneToday#</TD>
            <TD>
                #total#</TD>
        </TR>
    </TABLE>
</CFOUTPUT> --->



<CFQUERY NAME="q_allStatuses" DATASOURCE="#application.bhs_inventory1#">
 select ch_status, count(ch_status) as numOccurences, count(*) as allofthem
 FROM tb_detail5_admin
 GROUP by ch_status
 ORDER BY allofthem
</CFQUERY><!--- 
<CFDUMP VAR="#q_allStatuses#" EXPAND="yes"> --->
<CFQUERY NAME="q_howManyDoneToday" DATASOURCE="#application.bhs_inventory1#">
    SELECT COUNT(in_aceNumber) AS 'doneToday'
    FROM  tb_canceledNew_admin
    WHERE dt_dateUpdated > '#DateFormat(Now(),"mm/dd/yy")#'
</CFQUERY>

<CFQUERY NAME="q_leftToGo" DATASOURCE="#application.bhs_inventory1#">
 select count(*) as leftToGo
 FROM tb_detail5_admin
</CFQUERY>

<STYLE>
   TABLE{border-collapse: collapse;}
   TD   {padding:4;font-family:tahoma;font-size:11px;border:1px solid gray}
</STYLE>
<span style="color:gray">gotta run WTL and tb5a again if you want a fresh list</span>
<span style="color:lightgray"><CFOUTPUT>#DateFormat(Now(),"mm/dd/yy")#</CFOUTPUT></span>
<TABLE>
    <TR style="font-weight:bold">
        <TD>
            status</TD>
        <TD>
            qty</TD>
    </TR>
    <CFOUTPUT query="q_allStatuses">
        <TR>
            <TD>
                #ch_status#
                <CFIF ch_status EQ "">
                    virgins
                </CFIF></TD>
            <TD>
                #allofthem#</TD>
        </TR>        
    </CFOUTPUT>
    <TR style="font-weight:bold">
        <TD>
            &nbsp;</TD>
        <TD>
            &nbsp;</TD>
    </TR>
    <TR style="font-weight:bold">
        <TD>
            done today</TD>
        <TD>
            left to go</TD>
    </TR>
    <TR>
        <TD>
            <CFOUTPUT>#q_howManyDoneToday.doneToday#</CFOUTPUT></TD>
        <TD>
            <CFOUTPUT>#q_leftToGo.leftToGo#</CFOUTPUT></TD>
    </TR>
</TABLE>
