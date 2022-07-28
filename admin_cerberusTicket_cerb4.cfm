<!--- ==========================================================================

Template:           admin_cerberusTicket_cerb4.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/30/2008  

Description:        

Notes:              4/11/19 5:24A Thursday
                    replaced cerb4 with dsn_mysql_cerb4
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="URL.email" DEFAULT="tbilbao@gmail.com">
<CFPARAM NAME="status" DEFAULT="status?">


<STYLE>BODY{font-family:verdana;font-size:10px;background-color: Cornsilk ;}</STYLE>
<CFQUERY NAME="q_ticket" DATASOURCE="dsn_mysql_cerb4">
    SELECT *
    FROM address, requester, ticket
    WHERE requester.address_id = address.id
    AND Trim(address.email) = '#Trim(URL.email)#'    
    AND requester.ticket_id = ticket.id
    AND ticket.is_deleted = 0 
</CFQUERY>

<CFIF q_ticket.RecordCount EQ 0 OR Len(Trim(q_ticket.ticket_id)) IS 0>
    <SPAN STYLE="color:gray">noNew</SPAN>
<CFELSE>
    <CFSET counter = 1>
    <CFOUTPUT QUERY="q_ticket">
        <CFIF counter LTE 2>
            <CFIF is_deleted NEQ "1"><!--- 
                <CFIF ticket_status IS "customer-reply" OR ticket_status IS "new" OR ticket_status IS "ACTION NEEDED"> --->
                <A HREF="http://52.226.68.22:8500/cerb4/index.php/display/#ticket_id#" TARGET="_blank" STYLE="color:
                <CFIF FindNoCase("@buyhardwaresupplies.com", email)> IS 0 <!---  OR is_closed NEQ "1"OR ticket_status IS "ACTION NEEDED" --->>
                    red<CFSET status = "cust. reply">
                <CFELSEIF is_waiting IS "1">
                    green<CFSET status = "awaiting reply">
                <CFELSE>
                    blue<CFSET status = "cust. reply">
                </CFIF>">#ticket_id#<CFIF is_closed NEQ "1"> #status#</CFIF></A>&nbsp;   
                <CFSET counter = counter + 1>
            </CFIF>
        </CFIF>
    </CFOUTPUT>
    <CFIF q_ticket.RecordCount GT 2>
        <CFOUTPUT><A HREF="admin_cerberusTicket_more_cerb4.cfm?allTickets=#ValueList(q_ticket.ticket_id)#" TARGET="frame_local">allNew</A></CFOUTPUT>
    </CFIF>
</CFIF>

<CFQUERY NAME="q_associateTicketIDs" DATASOURCE="dsn_mysql_cerb4">
    SELECT *
    FROM associates
    WHERE Trim(associates.email) = '#Trim(URL.email)#'
    AND ticket_id NOT IN (
                        SELECT id
                        FROM ticket
                        WHERE is_deleted = 1
                        )       
</CFQUERY>


    <CFSET counter = 1>
    <CFOUTPUT QUERY="q_associateTicketIDs">
        <CFIF counter LTE 2>
		
		
		
    <A HREF="http://52.226.68.22:8500/cerb4/index.php/display/#ticket_id#" TARGET="_blank" TITLE="Associated only" STYLE="color:orange">#ticket_id#</A>
                <CFSET counter = counter + 1>
            </CFIF>
    </CFOUTPUT>
 <CFIF q_associateTicketIDs.RecordCount GT 2>
     <CFOUTPUT><A HREF="http://52.226.68.22/admin_cerberusTicket_more_cerb4.cfm?allTickets=#ValueList(q_associateTicketIDs.ticket_id)#" TARGET="frame_local">more</A></CFOUTPUT>
 </CFIF>