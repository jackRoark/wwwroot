<!--- ==========================================================================

Template:           admin_enterTrackingNumber.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/22/2008  1/24/11

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<SCRIPT>
    window.onload = function() {
      document.getElementById("id_trackingNumber").focus();
    };
</SCRIPT>
<STYLE>#id_trackingNumber{width:450;}</STYLE>
<CFIF NOT IsDefined("FORM.submit_updateTn")>
	<FORM METHOD="post">
	    <INPUT TYPE="Text"   VALUE="<cfoutput>#URL.thisTnNotes#</cfoutput>" NAME="text_tN"ID="id_trackingNumber">
        <INPUT Type="hidden" VALUE="<cfoutput>#URL.thisSOAid#</cfoutput>"   NAME="hidden_SOAid"><br />
        <INput TYPE="submit" VALUE="Insert Tracking Number."                NAME="submit_updateTn"> 
	</FORM>
<CFELSE>
    <CFQUERY NAME="u_tN" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_specialOrderListings
        -- SET ch_upsTrackingN = '#Left(FORM.text_tN,50)#'
        SET ch_upsTrackingN = '#FORM.text_tN#'
        WHERE pk_specialOrderListingID IN (<cfoutput>#FORM.hidden_SOAid#</cfoutput>)
    </CFQUERY>
    <!--- <A HREF="javacast(self.close())"> --->Done. Click save button above to see if it's there now.</>

</CFIF>

	