<!--- ==========================================================================

Template:           admin_cerberusTicket_more_NEW.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/28/2008  

Description:        

Notes:              mysql> SELECT * FROM address where email LIKE '%buyhard%' ;
                    +-----+---------------------------------+------------+-----------+-------+----------------+----------+-------------+-----------+--------+-------------+----------------+
                    | id  | email                           | first_name | last_name | phone | contact_org_id | num_spam | num_nonspam | is_banned | sla_id | sla_expires | last_autoreply |
                    +-----+---------------------------------+------------+-----------+-------+----------------+----------+-------------+-----------+--------+-------------+----------------+
                    |   1 | tbilbao@buyhardwaresupplies.com |            |           |       |              0 |        0 |           0 |         0 |      0 |           0 |              0 |
                    |   3 | rosa@buyhardwaresupplies.com    |            |           |       |              0 |        0 |           0 |         0 |      0 |           0 |              0 |
                    |   4 | tony@buyhardwaresupplies.com    |            |           |       |              0 |        0 |           0 |         0 |      0 |           0 |              0 |
                    |   5 | service@buyhardwaresupplies.com |            |           |       |              0 |        0 |           3 |         0 |      0 |           0 |              0 |
                    | 165 | lduffy@buyhardwaresupplies.com  |            |           |       |              0 |        0 |           0 |         0 |      0 |           0 |              0 |
                    | 182 | perry@buyhardwaresupplies.com   |            |           |       |              0 |        0 |           0 |         0 |      0 |           0 |              0 |
                    +-----+---------------------------------+------------+-----------+-------+----------------+----------+-------------+-----------+--------+-------------+----------------+
                    6 rows in set (0.00 sec)  
=========================================================================== --->
<CFPARAM NAME="URL.allTickets" DEFAULT="112">

<CFQUERY NAME="q_ticket" DATASOURCE="dsn_mySql_cerb4">
    SELECT *
    FROM ticket
    WHERE ticket.id IN (#URL.allTickets#)
    ORDER BY ticket.id DESC
</CFQUERY>

<STYLE>BODY{margin:10 10 10 10}TD{font-family:verdana;font-size:10px;white-space:nowrap}</STYLE>
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
	<TR>
        <TD>ticket_id</TD>
    	<TD>ticket_status</TD>
    	<TD>ticket_date</TD>
    	<TD>ticket_subject</TD>
    </TR>
    <CFOUTPUT QUERY="q_ticket">
        <CFSET ticket_status = "status">
        <CFIF is_closed IS 1>
            <CFSET ticket_status = "closed">        
        </CFIF>
        <CFIF is_deleted IS 1>
            <CFSET ticket_status = "deleted">        
        </CFIF>
        <CFIF ListFind("1,3,4,5,165,182",last_wrote_address_id) IS 0>
            <CFSET ticket_status = "customer reply">        
        </CFIF>
        <CFIF ListFind("1,3,4,5,165,182",last_wrote_address_id) IS 1 AND is_closed IS 0>
            <CFSET ticket_status = "awaiting-reply">        
        </CFIF>
        <CFIF is_closed IS 0>
            <CFSET ticket_status = "ACTION NEEDED">        
        </CFIF>
    	<TR>
            <TD>
                <A HREF="http://52.226.68.22:8500/cerb4/index.php/display/#id#" TARGET="_blank" STYLE="color:
                <CFIF is_waiting IS "customer-reply" OR ticket_status IS "new"<!---  OR ticket_status IS "ACTION NEEDED" --->>
                    red
                <CFELSEIF ticket_status IS "later">
                    red
                <CFELSEIF ticket_status IS "awaiting-reply">
                    green
                <CFELSEIF is_deleted IS 1>
                    gray
                <CFELSE>
                    blue
                </CFIF>">#id#</A>&nbsp;   
            <TD STYLE="color:
                <CFIF ticket_status IS "customer-reply" OR ticket_status IS "new" <!--- OR ticket_status IS "ACTION NEEDED" --->>
                    red
                <CFELSEIF ticket_status IS "awaiting-reply">
                    green
                <CFELSEIF is_deleted IS 1>
                    gray
                <CFELSE>
                    blue
                </CFIF>">#ticket_status#</TD>
        	<TD>#DateFormat(DateAdd("s",updated_date,"1/1/1970"),"short")# #TimeFormat(DateAdd("s",updated_date,"1/1/1970"),"short")#</TD>
        	<TD>#subject#</TD>
        </TR>
    </CFOUTPUT>
</TABLE>
<!--- 
<HR>

<CFLOOP INDEX="i" LIST="#URL.allTickets#" DELIMITERS=",">
    <CFOUTPUT>
        <A HREF="http://10.1.10.12/cerberus-gui/display.php?ticket=#i#" TARGET="_blank"<!--- <CFIF ticket_status IS "customer-reply" OR ticket_status IS "new">  STYLE="color:red"</CFIF>--->>#i#<!---   #ticket_status#  ---></A><BR>
    </CFOUTPUT>
</CFLOOP> --->