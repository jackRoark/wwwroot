<!--- ==========================================================================

Template:           admin_noUPStrackingnumber.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/10/2005 

Description:        find out which orders don't have UPS numbers and may not
                    shipped

Notes:              tags UPS, tracking, order info, 
                    8/24/17 10:24A Thursday
                    2.0 version of:
                    C:\_\eclipseWorkspaces64\bhsViaLogmein\bhsViaLogmeinFromT06toM\admin_noUPStrackingnumber.cfm
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFINCLUDE TEMPLATE="/udf_cleanFormat.cfm">
<CFINCLUDE TEMPLATE="/udf_businessDaysAdd.inc">
<CFIF IsDefined("FORM.text_upsTrackingN")>
    <CFQUERY Name="q_updateAMZ1" Datasource="#application.bhsOrderInfo1#">
        UPDATE tb_specialOrderListings
        SET ch_upsTrackingN = '#Left(Replace(FORM.text_upsTrackingN," ", "", "ALL"),50)#'
        WHERE vc_stockNumber = '#FORM.hidden_vc_stockNumber#'
        AND   ch_orderNumber = '#FORM.hidden_ch_orderNumber#'
    </CFQUERY>
</CFIF>
<CFQUERY NAME="q_noTrackingNumbers" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_specialOrderListings
    WHERE Left(ch_upsTrackingN,2)  <> '1Z'
    AND   Left(ch_upsTrackingN,10) <> 'notShipped'
    AND   Left(ch_upsTrackingN,6)  <> 'allSet'
    AND dt_createDate > #DateAdd("D",-10 ,Now())#
    AND dt_createDate < #businessDaysAdd(Now(),0)#
    AND vc_shippingMethod <> 'Ace Fleet'
    AND vc_logonID <> 'alex2'
    AND vc_logonID <> 'boss1'
    AND vc_logonID <> 'ERijo1'
    AND vc_logonID <> 'kkkkk1'
    AND (b_tNrequestSent <> 1 OR b_tNrequestSent IS NULL)
    ORDER BY <!--- ch_rsc,  --->dt_createDate
</CFQUERY><!--- 
<cfdump var="#q_noTrackingNumbers#"> --->
<TITLE>No UPS Tracking Numbers</TITLE>
<STYLE>
    BODY, TD,input,SELECT{font-family:tahoma;font-size:11px}
</STYLE>
<CFOUTPUT>#q_noTrackingNumbers.RecordCount#</CFOUTPUT><BR><!--- 
<SPAN STYLE="color:red">click <A HREF="http://buyhardwaresupplies.com/admin_xmlBuild_OrderFulfillment.cfm">order fulfillment XML</A> if you entered at least one new t#</SPAN> --->
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
        <TR>
            <TD>#</TD>
            <TD>Stock Number</TD>
            <TD>RSC</TD>
            <TD>Ord Qty</TD>
            <TD>Create Date</TD>
            <TD>Extract Date</TD>
            <TD>Shipping Method</TD><!--- 
                        <TD>UPS Code</TD> --->
            <TD>UPS Tracking #</TD>
            <TD>Total Cost</TD>
            <TD>Shipping/Pickup Info</TD>
            <TD>Order Num</TD>
            <TD>Customer PO</TD><!--- 
            <TD>Logon ID</TD> --->
            <TD>Ace Invoice #</TD>
            <TD>prepare t# request</TD>
            <TD>Comments</TD>
        </TR>
    <CFOUTPUT QUERY="q_noTrackingNumbers">
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';" STYLE="border-color:<CFIF ch_rsc IS "E">blue<CFELSEIF ch_rsc IS "E">fushia</CFIF>">
               
            <TD>#CurrentRow#</TD>
            <TD>#vc_stockNumber#</TD>
            <TD>#ch_rsc#</TD>
            <TD>#in_ordQty#</TD>
        <TD>#DateFormat(dt_createDate,"mm/dd/yy")#</TD>
        <TD>#DateFormat(dt_ExtractDate,"mm/dd/yy")#</TD>
            <TD><CFIF vc_shippingMethod NEQ "UPS  to Customer"><B STYLE="color:red">ERROR</B></CFIF></TD><!--- 
                        <TD<CFIF ch_upsCode NEQ 0> STYLE="color:red;font-weight:bold"</CFIF>><!--- #ch_upsCode# ---></TD> --->
            <FORM METHOD="post">
            <TD>
                <INPUT TYPE="Text" NAME="text_upsTrackingN" VALUE="#ch_upsTrackingN#" STYLE="width:120"><INPUT TYPE="Submit" STYLE="width:30" value="go">
                <INPUT TYPE="Hidden" NAME="hidden_vc_stockNumber" VALUE="#vc_stockNumber#">
                <INPUT TYPE="Hidden" NAME="hidden_ch_orderNumber" VALUE="#ch_orderNumber#"><!--- 
                <INPUT TYPE="Hidden" NAME="hidden_vc_shippingPickupInfo" VALUE="#vc_shippingPickupInfo#"> ---></TD>
            </FORM>
            <TD>#cleanFormat(sm_totalCost)#</TD>
            <TD>#vc_shippingPickupInfo#</TD>
            <TD>#ch_orderNumber#</TD>
            <TD>
            <INPUT TYPE="Text" value="#vc_customerPON#" ONCLICK="this.select();"></TD><!--- 
            <TD>#vc_logonID#</TD> --->
            <TD>#vc_aceInvoiceNumber_acenet#</TD>
            <TD ALIGN="center"><A HREF="/admin_upsTnRequest.cfm?thisInvoiceNumber=#vc_commentsStorePON#" TARGET="_blank">email detail</A></TD>
            <TD>
            <INPUT TYPE="Text" value="#vc_commentsStorePON#" ONCLICK="this.select();"></TD>
       </TR>
    </CFOUTPUT>
</TABLE>
<BR>
Thanks!
--Tony

store 9053F
480-818-6691

<!--- for rsc select list --->
<!--- <CFQUERY NAME="q_noTrackingNumbers_rscs" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT ch_rsc
    FROM tb_specialOrderListings
    WHERE ch_upsTrackingN = ''
    AND dt_createDate > #DateAdd("D",-20 ,Now())#
    AND dt_createDate < #businessDaysAdd(Now(),-1)#
    AND vc_shippingMethod <> 'Ace Fleet'
    AND vc_logonID <> 'Master'
    AND (b_tNrequestSent <> 1 OR b_tNrequestSent IS NULL)
    ORDER BY ch_rsc
</CFQUERY>
 --->
<cfquery name="q_noTrackingNumbers_rscs" dbtype="query">
      SELECT  ch_rsc 
      FROM    q_noTrackingNumbers
      GROUP BY ch_rsc
</cfquery>



<br /><br />
Select an rsc to generate a list of orders missing tracking numbers for that rsc:
<FORM METHOD="post" ACTION="/admin_noUPStrackingnumber2.cfm"<!---  TARGET="_blank" --->>
    <SELECT NAME="select_thisRSC" ONCHANGE="this.form.submit()">
        <OPTION>
        <CFLOOP QUERY="q_noTrackingNumbers_rscs">
            <CFOUTPUT><OPTION>#ch_rsc#</CFOUTPUT>
        </CFLOOP>
        
    </SELECT>
</FORM><br /><br />

<BR><BR>
<HR>
now run fulfilment again<BR>
<HR>