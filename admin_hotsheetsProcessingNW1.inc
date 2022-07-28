<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW1.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFOUTPUT>
    #leftToGo# left to go in #LCase(title)#<BR><BR>

    <TABLE CELLPADDING="5" CELLSPACING="0" BORDER="1">
        <TR>
        	<TD COLSPAN="6" STYLE="color:#messageColor#;font-weight:bold">
                #message#</TD>
        </TR>
        <TR>
        	<TD COLSPAN="6">
                Open <A HREF="javascript:openAcenet()">Acenet</A></TD>
        </TR>
        <TR>
        	<TD ALIGN="right">Stock ##:</TD>
            <FORM METHOD="post" NAME="form_changeNumber" ONSUBMIT="return changeNumber()" ACTION="admin_hotsheetsProcessingNW.cfm?<CFOUTPUT>#thisURLstring#</CFOUTPUT>">
                 	<TD COLSPAN="5">
                <INPUT NAME="text_changedNumber" STYLE="font-size:16px;font-weight:bold;width:100" VALUE="#aceNumber#" ONCLICK="select(this);numberWasCopied=true;this.style.backgroundColor = 'FFFFCC';" MAXLENGTH="7">
                <SPAN CLASS="smallBlack">(Last update: #lastUpdated#, #status#)</SPAN><BR>
                <SPAN CLASS="small"><A HREF="admin_hotsheetsProcessing.cfm?text_changedNumber=#aceNumber#">Process #aceNumber# in  <B>cn-cw</B></A>&nbsp;&nbsp;<A HREF="http://www.buyhardwaresupplies.com/admin_item.cfm?aceNumber=#aceNumber#">View #aceNumber# in <B>Admin Item</B></A></SPAN>
				<A HREF="?skipThisSKU=#aceNumber#">.</A></TD>
            </FORM>
        </TR>
        <FORM METHOD="post" NAME="form_radios" ONSUBMIT="return validateQty()">
        <TR>
        	<TD ALIGN="right">Status:</TD>
        	<TD ALIGN="center">Active<BR>or<BR>New Item<BR>or<BR>(blank)<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="blank" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">Cancelled<BR>or<BR><SPAN STYLE="font-size:9px">REASON<BR>CLOSED<BR>OUT<BR></SPAN><INPUT TYPE="radio" NAME="radio_status" VALUE="canceled" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">Future Itm<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="futureItm" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">Paint Div<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="paintDiv" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">(other)<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="other" ONCLICK="validateRadios(this)"></TD>
        </TR>
        <TR>
        	<TD ALIGN="right" STYLE="color:green">Ship UPS:</TD>
        	<TD ALIGN="center">YES<BR>or<BR>(blank)<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="Y" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">OS1<BR>&<BR>OS2<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="O" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">OS3<BR>&<BR>LTL<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="L" ONCLICK="alert('If this is true, then do this in cn-cw');this.checked=false"></TD>
        	<TD ALIGN="center">NO<BR>or<BR>Hazardous<BR>or<BR>Restricted<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="N" ONCLICK="alert('If this is true, then do this in cn-cw');this.checked=false"></TD>
        	<TD ALIGN="center">(other)<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="other" ONCLICK="validateRadios(this)"></TD>
        </TR>
        <TR style=display:none>
        	<TD ALIGN="right" STYLE="color:blue" NOWRAP>Enter the largest qty<BR>of the 4 RSCs:</TD>
        	<TD COLSPAN="5">
                <INPUT TYPE="Text" NAME="text_availableCorpInv" VALUE="7432" STYLE="width:80">
                <SPAN CLASS="smallBlack">(Qty. on #lastUpdated#: #thisQty#)</SPAN></TD>
        </TR><!--- 
        <TR>
            <TD ALIGN="right">Description Available?:</TD>
            <TD ALIGN="center">YES<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="yes_descAvail" ONCLICK="validateRadios(this)"></TD>
            <TD ALIGN="center">NO<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="no_descAvail" ONCLICK="validateRadios(this)"></TD>
            <TD COLSPAN="3">&nbsp;</TD>
        </TR> --->
        <TR>
            <TD ALIGN="right">Which RSC has<br />the highest qty?:</TD>
            <TD ALIGN="center">X<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="yes_descAvail" ONCLICK="validateRadios(this)"></TD>
            <TD ALIGN="center">I<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="yes_descAvail" ONCLICK="validateRadios(this)"></TD>
            <TD ALIGN="center">E<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="yes_descAvail" ONCLICK="validateRadios(this)"></TD>
            <TD ALIGN="center">S<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="yes_descAvail" ONCLICK="validateRadios(this)"></TD>
            <TD ALIGN="center">NONE<BR><INPUT TYPE="radio" NAME="radio_descAvail" VALUE="no_descAvail" ONCLICK="validateRadios(this)"></TD>
        </TR><!---
        <TR>
        	<TD COLSPAN="6" ALIGN="center">
                <SPAN CLASS="small">(Hit Enter to go to the next step or click on the button below:)<BR></SPAN>
                <INPUT TYPE="Submit" NAME="submit_next" VALUE="Next Step"></TD>
        </TR>--->
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
        </FORM>
    </TABLE><BR>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc"><TR>
            <TD COLSPAN="3" STYLE="background-color:eeeeee">
                <CFQUERY NAME="q_cna" DATASOURCE="#application.bhs_inventory1#">
                	SELECT *
                	FROM  tb_canceledNew_admin
                	WHERE in_aceNumber = '#aceNumber#'
                </CFQUERY>               
                <CFQUERY NAME="q_detail2" DATASOURCE="#application.bhs_inventory1#">
                	SELECT *
                	FROM  tb_detail2
                	WHERE vc_AceStockNumber = '#aceNumber#'
                </CFQUERY>                
                <SPAN CLASS="small">
                    last update: #DateFormat(q_cna.dt_dateUpdated, "m/d/yy")#, #q_cna.ch_status#
                    (#q_cna.vc_reasonDeleted#)
                    <HR SIZE="1" NOSHADE CLASS="small">
                    last HOT: #DateFormat(q_cna.dt_dateUpdatedHOT, "m/d/yy")#, #q_cna.ch_lastHOTstatus#
                    (<B>#q_cna.vc_lastHOTstatus_reason#</B><br /><SPAN style=color:green>if mfg, new or OM, probably needs new image</SPAN> )
                    <HR SIZE="1" NOSHADE CLASS="small">                    
                    last HOT level2/upc/brand update: #DateFormat(q_detail2.dt_updatedHOT, "m/d/yy")#
                </SPAN></TD>
        </TR>
    </TABLE>
    <DIV ALIGN="center"><BR>
        <IMG SRC="http://www.buyhardwaresupplies.com/images/products/newJpgs/#Left(aceNumber,2)#/#aceNumber#.jpg" BORDER="0">
    </DIV><br />
	<cfdump var="#SESSION.list_skipTheseSKUs#">
</CFOUTPUT>