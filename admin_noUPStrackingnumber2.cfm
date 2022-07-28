<!--- ==========================================================================

Template:           admin_noUPStrackingnumber.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               7/10/2005

Description:        find out which orders don't have UPS numbers and may not
                    shipped

Notes:				tags UPS, tracking, order info, 

					11/27/18 8:51A Tuesday
					updating for jejco
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<TITLE>No UPS Tracking Numbers 2</TITLE>
<STYLE>
    BODY, TD,input{font-family:tahoma;font-size:11px}
    INPUT,TEXTAREA,BODY{font-family:tahoma;font-size:10px;width:800;}
</STYLE>

<A HREF="http://162.255.137.100/index.php/tickets/compose" CLASS="linksInDiv" TARGET="_blank">open helpDesk</A><BR>
<A HREF="/admin2.0/admin_noUPStrackingnumber.cfm" CLASS="linksInDiv">back to "no ups"</A>
<CFOUTPUT>#FORM.select_thisRSC#</CFOUTPUT>
<CFIF NOT IsDefined("FORM.submit_updateRequestSent")>

	<CFQUERY NAME="q_noTrackingNumbers" DATASOURCE="#application.bhsOrderInfo1#">
	    SELECT *
	    FROM tb_specialOrderListings
	    WHERE ch_upsTrackingN = ''
	    AND dt_createDate > #DateAdd("D",-10 ,Now())#
	   -- AND dt_createDate < #DateAdd("D", 0 ,Now())#
	    AND vc_shippingMethod <> 'Ace Fleet'
	    AND ch_rsc = '#FORM.select_thisRSC#'
	    AND (b_tNrequestSent <> 1 OR b_tNrequestSent IS NULL)
	    ORDER BY dt_CreateDate
	</CFQUERY>
	<CFQUERY NAME="q_rscEmail" DATASOURCE="#application.bhsOrderInfo1#">
	    SELECT *
	    FROM tb_rscContacts2
	    WHERE ch_rsc = '#select_thisRSC#'
	</CFQUERY>
	<CFSET list_emails = "">
	<CFOUTPUT query="q_rscEmail">
		<CFIF CurrentRow NEQ RecordCount>
			<CFSET commaQ = ",">
		<CFELSE>
			<CFSET commaQ = "">
		</CFIF>
		<CFSET list_emails = list_emails & vc_nameEmail & commaQ>
	</CFOUTPUT>
	<SCRIPT>
	function copyToClipBoard(thisObject){
	    thisObject.innerText = thisObject.value;
	    thisValue = thisObject.createTextRange();
	    thisValue.execCommand("Copy");
	    thisObject.style.backgroundColor = 'FFFFCC';
	}
	</SCRIPT>
	<CFSCRIPT>
		if(q_noTrackingNumbers.RecordCount GT 1){
			isPlural = true;
		}else{
			isPlural = false;
		}
	</CFSCRIPT>
	<FORM METHOD="post">
	<HR>
	1.) Create the email:<br />
	<cfoutput>
		Requestor: <INPUT TYPE="text" NAME="requestor" ID="requestor" VALUE="#htmlEditFormat(list_emails)#" READONLY CLASS="address" onClick="this.select()"><BR>
	</cfoutput>
	Subject: <INPUT TYPE="text" NAME="requestor" ID="requestor" VALUE="Store 9053, <cfoutput>#q_noTrackingNumbers.RecordCount#</cfoutput> tracking #<CFIF isPlural>s</CFIF> not coming up on Acenet (<CFOUTPUT>#DateFormat(now(),"short")#</CFOUTPUT>)" READONLY CLASS="address" onClick="copyToClipBoard(this)"><br />
	<!---
	Requester: <INPUT TYPE="Text" NAME="text_toEmail" VALUE="#emailContent_toEmail#" STYLE="width:300" ONCLICK="copyToClipBoard(this)" READONLY><BR>
	Subject: <INPUT TYPE="Text" NAME="text_toEmail" VALUE="#emailContent_subject#" STYLE="width:333" ONCLICK="copyToClipBoard(this)" READONLY><BR> --->

	<TEXTAREA NAME="textArea_content"
		STYLE="width:800;height:600;border:1px solid gray"
		ONKEYDOWN="this.style.backgroundColor = 'FFFFFF'"
		ONCLICK="this.select()">Good morning,  

May I please have the UPS tracking number<CFIF isPlural>s</CFIF> for the SOA order<CFIF isPlural>s</CFIF> below? <CFIF isPlural>They're<CFELSE>It's</CFIF> coming up blank on Acenet:
    
<CFOUTPUT QUERY="q_noTrackingNumbers"><CFIF isPlural>#q_noTrackingNumbers.CurrentRow#.) </CFIF>#Trim(ch_orderNumber)#, #DateFormat(dt_ExtractDate,"mm/dd/yy")#, PO:#vc_customerPON#, SKU:#vc_stockNumber#
#Chr(13)#</CFOUTPUT>
Thank you!
--Tony
______________________________________
Tony Bilbao
Store 9053
orders@ace9053F.com
480-818-6691
	</TEXTAREA>
	<br /><br />
	<HR>
	2.) Now associate the tk with these:<BR><!--- 
		<TEXTAREA NAME="textArea_content"
		    STYLE="width:400;height:125;border:1px solid gray"
		    ONKEYDOWN="this.style.backgroundColor = 'FFFFFF'"
		    ONCLICK="copyToClipBoard(this)"><CFLOOP QUERY="q_noTrackingNumbers"><CFIF Left(vc_customerPON,3) NEQ "500">
		           <CFSET q_noTrackingNumbers.vc_customerPON = "000">
		        </CFIF><CFQUERY NAME="q_noTrackingNumbers_emails" DATASOURCE="#application.bhs_cart1#">
		            SELECT vc_username
		            FROM tb_customers
		            WHERE pk_customer_id = (
		                SELECT in_customer_id
		                FROM tb_invoices
		                WHERE pk_invoice_id = #vc_customerPON#
		            )
		        </CFQUERY><CFOUTPUT QUERY="q_noTrackingNumbers_emails">#vc_username##Chr(13)#</CFOUTPUT></CFLOOP></TEXTAREA>
		</FORM>
		<FORM METHOD="post" Name="form_updateRequests">
			<HR>
			3.) Now tell the system you've already emailed this RSC on these orders:<br />
	        <INPUT Type="hidden" value="<cfoutput>#ValueList(q_noTrackingNumbers.pk_specialOrderListingID)#</cfoutput>" name="hidden_listIDs">
			<INput type="submit" value="Remove these orders from &quot;no ups&quot; list." Name="submit_updateRequestSent">
		</FORM>
	
	<br /><br />
	 --->

<CFELSE>

	<CFQUERY NAME="u_requestSent" DATASOURCE="#application.bhsOrderInfo1#">
	    UPDATE tb_specialOrderListings
	    SET b_tNrequestSent = 1
	    WHERE pk_specialOrderListingID IN (<cfoutput>#FORM.hidden_listIDs#</cfoutput>)
	</CFQUERY>
    <br /><br />Database updated.

</CFIF>































