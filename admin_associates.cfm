<!--- ==========================================================================

Template:           admin_associates.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/2/2008  

Description:        associate a ticket not originally having the cust's
                    email address with the cust's order 

Notes:              
                        
=========================================================================== --->
<CFPARAM NAME="URL.ticketID" DEFAULT="79">


<CFIF IsDefined("textarea_emailList")>
    <CFSET list_emails = Replacelist(textarea_emailList,"#chr(10)#,#chr(13)#","~")>
    <CFSET list_emails_q = ListQualify(list_emails, "'",  "~",  "char" )><!--- 
    <HR>
    list_emails(((<CFDUMP VAR="#list_emails#">)))<BR>
    list_emails_q(((<CFDUMP VAR="#list_emails_q#">)))<HR> --->
    
    <CFLOOP INDEX="i" LIST="#list_emails#" DELIMITERS="~">
        <CFQUERY NAME="q_requesterTicketIDs" DATASOURCE="dsn_mysql_cerb4"> 
            INSERT INTO associates(
                 ticket_id, email
                )VALUES(
                 '#URL.ticketID#','#i#'
                ) 
        </CFQUERY>
    </CFLOOP>
</CFIF>

<CFQUERY NAME="q_requesterTicketIDs" DATASOURCE="dsn_mysql_cerb4">
    SELECT *
    FROM address, requester
    WHERE address.id = requester.address_id
    AND requester.ticket_id = '#URL.ticketID#'
</CFQUERY>
<CFQUERY NAME="q_associateTicketIDs" DATASOURCE="dsn_mysql_cerb4">
    SELECT *
    FROM associates
    WHERE associates.ticket_id = '#URL.ticketID#'
</CFQUERY>
<!--- 
<!--- The number of instances of value in the list. --->
ListValueCount(list, value [, delimiters ])<BR>

<!--- A delimited list of the values of each record returned from an executed query. --->
ValueList(query.column [, delimiter ])<BR>

<!--- A delimited list of the values of each record returned from an executed query. Each value is enclosed in single quotation marks. --->
QuotedValueList(query.column [, delimiter ])<BR>

<!--- A copy of the list, with qualifier before and after the specified element(s). --->
ListQualify(list, qualifier [, delimiters ] [, elements ])<BR> --->


<HEAD>
<TITLE>Associate</TITLE>
</HEAD>
<BODY STYLE="background-color:aliceblue">
<!--- 

onunload="opener.location=('http://10.1.10.18/helpdesk/index.php/display/<CFOUTPUT>#URL.ticketID#</CFOUTPUT>'); "
window.opener.opener = top;window.opener.close()
 ONSUBMIT="self.close()"
 
 
  --->
<SPAN STYLE="font-family:arial;color:#000090;font-size:18px"><B>Associate with:</B></SPAN>

<FORM  METHOD="post">
<blockquote style="margin:10px;">
		<table CELLPADDING="2" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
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
		</table>
		<br>
	
	<b>Add more associates:</b> (one e-mail address per line)<br>
	<textarea NAME="textarea_emailList" STYLE="width:200;height:100" ></textarea><br>
	
	<br>
	<button type="submit">Insert</button><!--- <BR>
    <A HREF="javascript:self.close()">done</A> --->
</blockquote>
</FORM></BODY>