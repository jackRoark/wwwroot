<!--- ==========================================================================

Template:           admin_associates_listEmail.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/4/2008   

Description:        lists email address for display on HD

Notes:              
                        
=========================================================================== --->
<CFIF IsDefined("textarea_emailList")>

    <CFQUERY NAME="q_associateTicketIDs" DATASOURCE="cerb4">
        SELECT *
        FROM associates
        WHERE associates.ticket_id = '#URL.ticketID#'
    </CFQUERY>
    <CFIF q_associateTicketIDs.RecordCount GT 0>
		<tr>
			<td><b>E-mail</b></td>
			<td align="center"><b>delete</b></td>
		</tr>
    <CFELSE>
        <TR><TD COLSPAN="2" STYLE="color:gray">(none)</TD></TR>
    </CFIF><!--- 
		<CFOUTPUT QUERY="q_requesterTicketIDs">
			<tr>
				<td align="left">#email#</td>
				<td align="center"><input DISABLED type="checkbox"></td>
			</tr>
		</CFOUTPUT> --->
		<CFOUTPUT QUERY="q_associateTicketIDs">
			<tr>
				<td align="left">#email#</td>
				<td align="center"><input DISABLED type="checkbox"></td>
			</tr>
		</CFOUTPUT>
<CFELSE>
    "textarea_emailList" is not defined
</CFIF>