<!--- ==========================================================================

Template:           admin_returns_insertedToday.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:

Description:

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<HEAD>
<TITLE>Returns Admin</TITLE>
<STYLE>BODY,TD,INPUT,LI{font-family:tahoma;font-size:11px}
    BODY{margin : 10 10 10 10}TD{white-space: nowrap}
    A.a1{color:blue}
    A.a2{color:green}
    A:hover{color:red}</STYLE>
</HEAD>

<CFIF IsDefined("URL.id") AND NOT IsDefined("FORM.text_STK_NUM")>
    <CFQUERY name="q_todaysReturns" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#">
        SELECT *
        FROM tb_returnedItems
        WHERE pk_ID = '#URL.id#'
    </CFQUERY>
    <CFSCRIPT>
        this_text_STK_NUM       = q_todaysReturns.vc_sku;
        this_text_DOM_QTY       = q_todaysReturns.in_qty;
        this_text_description   = q_todaysReturns.vc_shortDesc;
        this_text_EACH_COST     = q_todaysReturns.sm_cost;
        this_text_oon           = q_todaysReturns.vc_originalordernumber;
        this_text_condition     = q_todaysReturns.vc_condition;
        this_text_MFR_NUM       = q_todaysReturns.vc_mfg;
        this_text_UPC           = q_todaysReturns.ch_upc;

        radio_image        = q_todaysReturns.b_image;
        radio_mfg          = q_todaysReturns.b_mfg;
        radio_upc          = q_todaysReturns.b_upc;

        this_radio_image        = q_todaysReturns.b_image;
        this_radio_mfg          = q_todaysReturns.b_mfg;
        this_radio_upc          = q_todaysReturns.b_upc;

        this_hidden_id          = q_todaysReturns.pk_ID;
    </CFSCRIPT>
    <B style=color:red>Edit item that was already inserted:</B>

    <CFINCLUDE TEMPLATE="admin_returns_form.inc">
    <INPUT TYPE="Submit" Value="Update">
    </FORM>
</CFIF>

<CFIF IsDefined("FORM.text_STK_NUM")>
    <CFQUERY name="u_editReturn" datasource="#application.bhs_inventory1#">
        UPDATE tb_returnedItems
        SET vc_sku          = '#FORM.text_STK_NUM#',
            in_qty          = #FORM.text_DOM_QTY#,
            vc_shortDesc    = '#FORM.text_description#',
            sm_cost         = #FORM.text_EACH_COST#,
            vc_originalordernumber = '#FORM.text_oon#',
            vc_condition    = '#FORM.text_condition#',
            vc_mfg          = '#FORM.text_MFR_NUM#',
            ch_upc          = '#FORM.text_UPC#'<!--- ,

            b_image          = '#FORM.this_radio_image#',
            b_mfg          = '#FORM.this_radio_mfg#',
            b_upc          = '#FORM.this_radio_upc#' --->

        WHERE pk_ID = #FORM.hidden_id#
    </CFQUERY>
</CFIF>


<CFQUERY name="q_todaysReturns" datasource="#application.bhs_inventory1#">
    SELECT *
    FROM tb_returnedItems <!---
    WHERE dt_dateReceived >= '11/4/2008' --->
        <!--- WHERE pk_ID > 890 --->
        ORDER BY pk_id

</CFQUERY>

  <B>Returns Inserted Today</B>
<TABLE CELLPADDING="2" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
	<TR>
	<TD>#</TD>
	<TD>date</TD>
	<TD>order number</TD>
	<TD>qty</TD>
	<TD>short desc</TD>
	<TD>sku</TD>
    <TD>upc</TD>
	<TD>mfg</TD>
	<TD>condition</TD>
	<TD>cost</TD>
	<TD>location</TD>
	<TD>image</TD>
	<TD>mfg</TD>
	<TD>upc</TD></TR>
<CFOUTPUT QUERY="q_todaysReturns">
    <TR  ONCLICK="this.style.backgroundColor = 'yellow'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
	<TD>#CurrentRow#</TD>
    	<TD>#DateFormat(dt_datereceived,'m/d/yy')#</TD>
    	<TD><A HREF="?id=#pk_id#" TITLE="click to edit" STYLE="text-decoration:none" CLASS="a1">#vc_originalordernumber#</A></TD>
    	<TD>#in_qty#</TD>
    	<TD><A HREF="?id=#pk_id#" TITLE="click to edit" STYLE="text-decoration:none" CLASS="a1">#vc_shortdesc#</A></TD>
    	<TD><A HREF="http://buyhardwaresupplies.com/?t=5&itemNumber=#vc_sku#" TARGET="<!--- _blank --->win_nicky" TITLE="View at BHS live" STYLE="text-decoration:none" CLASS="a2">#vc_sku#</A></TD>
        <TD STYLE="font-family:'Lucida Console'">#ch_upc#</TD>
    	<TD>#vc_mfg#</TD>
    	<TD>#vc_condition#</TD>
    	<TD>#cleanFormat(sm_cost)#</TD>
    	<TD>#ch_location#&nbsp;</TD>
	<TD>#b_image#&nbsp;</TD>
	<TD>#b_mfg#&nbsp;</TD>
	<TD>#b_upc#&nbsp;</TD>
    </TR>
</CFOUTPUT>
</TABLE>

