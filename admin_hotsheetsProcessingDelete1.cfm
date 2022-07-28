<!--- ==========================================================================

Template:           admin_hotsheetsProcessing.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               9/28/2005

Description:        admin for processing canceled items currently in tb_detail

Notes:              aka "cw" (canceled, waiting [for qty to fall to zero, before
                    deleting from tb_detail])

                    DEPRECATED see admin_hotsheetsProcessingCW.cfm
                    --no, still used for removing a single item

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="leftToGo" DEFAULT="?">
<CFPARAM NAME="bVirgin" DEFAULT="?">
<CFPARAM NAME="messageColor" DEFAULT="red">
<CFPARAM NAME="message" DEFAULT="">
<CFPARAM NAME="useOther" DEFAULT="no">
<SPAN STYLE="font-size:9px;color:gray">debug:</SPAN>


<!---currently only coded for cw --->



<!---ON SUBMIT - radios ****************************************************--->
<!---submits from otherStatus, otherUPS or submitButton.  If otherStatus was
    clicked, let pass, otherwise, require both --->
<CFIF IsDefined("FORM.radio_status") AND IsDefined("FORM.radio_ups")><!---text_availableCorpInv is checked client-side --->
    <!---do nothing--->
    <CFIF FORM.radio_UPS IS "other">a
            <CFSET message = "Tell Tony that <SPAN STYLE=color:navy>" & FORM.hidden_aceNumber & "</SPAN> has a <I>Ship UPS</I> of &quot;other&quot;!  The next number is ready below.">
            <CFSET useOther = "yes">
    <!---delete--->
    <CFELSEIF FORM.radio_UPS IS "ltl" OR FORM.radio_UPS IS "no">b
            <CFIF FORM.radio_status NEQ "canceled" AND FORM.radio_UPS IS "no">
                <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, hazmat, ud)">
                <CFSET messageColor = "green">
                <CFSET ltlUPSstatus = "ud">
            <CFELSEIF FORM.radio_UPS IS "ltl">
                <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, ltl, ld)">
                <CFSET messageColor = "green">
                <CFSET ltlUPSstatus = "ld">
            <CFELSEIF FORM.radio_UPS IS "no"><!---canceled, not hazmat--->
                <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, canceled, cd">
                <CFSET messageColor = "green">
                <CFSET ltlUPSstatus = "cd">
            <CFELSE>
                <CFSET message = "Tell Tony the <I>Status</I> and </I>Ship UPS of " & FORM.hidden_aceNumber & ". The next number is ready below. (" & FORM.hidden_aceNumber & FORM.radio_status & FORM.radio_UPS & " , deleted, canceled, cd">
                <CFSET ltlUPSstatus = "cd">
            </CFIF>
            <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                INSERT INTO tb_detail_newDeleted
                SELECT *
                FROM  tb_detail
                WHERE stk_num = #FORM.hidden_aceNumber#

                DELETE
                FROM  tb_detail
                WHERE stk_num = #FORM.hidden_aceNumber#

                UPDATE tb_canceledNew_admin
                SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                ch_status = '#ltlUPSstatus#',
                vc_reasonDeleted = 'hotsheet1'
                WHERE in_aceNumber = #FORM.hidden_aceNumber#

		        DELETE
		        FROM bhs_cart1.dbo.tb_orders
		        WHERE in_item_id = #FORM.hidden_aceNumber#
                AND in_status_id = 1
            </CFQUERY>
    <!---delete or update--->
    <CFELSE>
            <CFIF FORM.radio_status EQ "blank" OR FORM.radio_status EQ "futureItm" OR FORM.radio_status EQ "paintDiv">
                <!---if qty = 0, set as nn, (out of stock, delete from tb_detail, etc.)--->
                <CFIF FORM.text_availableCorpInv LT 10>c
    				<CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
		                INSERT INTO tb_detail_newDeleted
		                SELECT *
		                FROM  tb_detail
		                WHERE stk_num = #FORM.hidden_aceNumber#

		                DELETE
		                FROM  tb_detail
		                WHERE stk_num = #FORM.hidden_aceNumber#

		                UPDATE tb_canceledNew_admin
		                SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
		                in_qty = 0,
		                ch_status = 'nn',
		                vc_reasonDeleted = 'hotsheet2'
		                WHERE in_aceNumber = #FORM.hidden_aceNumber#

		                DELETE
		                FROM bhs_cart1.dbo.tb_orders
		                WHERE in_item_id = #FORM.hidden_aceNumber#
		                AND in_status_id = 1
    				</CFQUERY>
                    <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ") deleted, nw">
                    <CFSET messageColor = "green">
                <!---if qty > 0, set as ll (since already in db --->
                <CFELSE>d
                    <!---update--->
    				<CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
                        UPDATE tb_canceledNew_admin
                        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                        in_qty = #FORM.text_availableCorpInv#,
                        ch_status = 'll',
                        vc_reasonDeleted = 'hotsheet3'
                        WHERE in_aceNumber = #FORM.hidden_aceNumber#
    				</CFQUERY>
                    <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &") updated, ll">
                    <CFSET messageColor = "green">
                </CFIF>
            <CFELSEIF FORM.radio_status EQ "canceled">e
                <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                    SELECT dom_qty
                    FROM tb_detail_newDeleted
                    WHERE stk_num = '#FORM.hidden_aceNumber#'
                </CFQUERY>
                <CFIF q_om.RecordCount IS 0><!--- quick fix --->
                    <CFQUERY NAME="q_om" DATASOURCE="#application.bhs_inventory1#">
                        SELECT dom_qty
                        FROM tb_detail
                        WHERE stk_num = '#FORM.hidden_aceNumber#'
                    </CFQUERY>
                </CFIF>
                <CFIF q_om.RecordCount IS 0><H1>error 568, tell tony</H1></CFIF>
                <CFIF (FORM.text_availableCorpInv / q_om.dom_qty) LT 10>h
                    <!---if canceled and none left, insert into tb_detail_newDeleted, delete from tb_detail, update status--->
    				<CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                        INSERT INTO tb_detail_newDeleted
    					SELECT *
    					FROM  tb_detail
    					WHERE stk_num = #FORM.hidden_aceNumber#

                        DELETE
    					FROM  tb_detail
    					WHERE stk_num = #FORM.hidden_aceNumber#

                        UPDATE tb_canceledNew_admin
                        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                        ch_status = 'cd',
                        vc_reasonDeleted = 'hotsheet4'
                        WHERE in_aceNumber = #FORM.hidden_aceNumber#

				        DELETE
				        FROM bhs_cart1.dbo.tb_orders
				        WHERE in_item_id = #FORM.hidden_aceNumber#
		                AND in_status_id = 1
    				</CFQUERY>
                    <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &") deleted, cd">
                    <CFSET messageColor = "green">
                <CFELSE>f
                    <!---update--->
    				<CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
                        UPDATE tb_canceledNew_admin
                        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
                        in_qty = #FORM.text_availableCorpInv#,
                        ch_status = 'cw',
                        vc_reasonDeleted = 'hotsheet5'
                        WHERE in_aceNumber = #FORM.hidden_aceNumber#
    				</CFQUERY>
                    <CFSET message = "Update OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &") updated, cw">
                    <CFSET messageColor = "green">
                </CFIF>
            <CFELSE>
                ERROR!
            </CFIF>

    </CFIF>
<!---if coming with aceStatus only --->
<CFELSEIF IsDefined("FORM.radio_status")>g
    <CFIF FORM.radio_status IS "other">h
        <CFSET message = "Tell Tony that <SPAN STYLE=color:olive>" & FORM.hidden_aceNumber & "</SPAN> has a <I>Status</I> of &quot;other&quot;!  The next number is ready below.">
        <CFSET useOther = "yes">
    <CFELSE>o
        <CFSET message = "You didn't select anything for Ship UPS!">
    </CFIF>
<!---if coming with shipUPS only --->
<CFELSEIF IsDefined("FORM.radio_UPS")>i
        <CFSET message = "You didn't select anything for Status!">
<!---if coming with availableCorpInv only --->
<CFELSEIF IsDefined("FORM.text_availableCorpInv")>j
    <CFSET message = "You didn't select anything for neither Status nor Ship UPS!">
</CFIF>

<CFIF IsDefined("URL.text_changedNumber")>
    <CFSET FORM.text_changedNumber = URL.text_changedNumber>
</CFIF>

<CFIF IsDefined("FORM.text_changedNumber")>1
    <CFQUERY NAME="q_allStatuses" DATASOURCE="#application.bhs_inventory1#">
    	SELECT *
    	FROM  tb_canceledNew_admin
    	WHERE in_aceNumber = #FORM.text_changedNumber#
    </CFQUERY>
    <CFIF q_allStatuses.RecordCount GT 0>
        <CFSET aceNumber = "#FORM.text_changedNumber#">
        <CFSET lastUpdated = DateFormat(q_allStatuses.dt_dateUpdated, "m/d/yy")>
        <CFSET status = "#q_allStatuses.ch_status#">
        <CFSET thisQty = q_allStatuses.in_qty>
        <CFSET reason = q_allStatuses.vc_reasonDeleted>
    <CFELSE>
        <CFSET message = FORM.text_changedNumber & " doesn't exist in the Canceled/New database. A new number is ready below.">
        <CFQUERY NAME="q_cw" DATASOURCE="#application.bhs_inventory1#">
        	SELECT *
        	FROM  tb_canceledNew_admin
        	WHERE ch_status = 'cw'
            AND dt_dateUpdated < #DateAdd("D",-3 ,Now())#<!---
            AND in_qty IS NULL--->
        </CFQUERY>
        <CFSET aceNumber = q_cw.in_aceNumber>
        <CFSET leftToGo = q_cw.RecordCount>
        <CFSET lastUpdated = DateFormat(q_allStatuses.dt_dateUpdated, "m/d/yy")>
        <CFSET status = "#q_allStatuses.ch_status#">
        <CFSET thisQty = q_cw.in_qty>
        <CFSET reason = q_cw.vc_reasonDeleted>
    </CFIF>
<!---DEFAULT ***************************************************************--->
<CFELSE>2
    <CFQUERY NAME="q_cw" DATASOURCE="#application.bhs_inventory1#">
    	SELECT *
    	FROM  tb_canceledNew_admin
    	WHERE ch_status = 'cw' <!---
        WHERE in_aceNumber IN (
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code = '517'
                                AND prod_grp_cod = '01'
                                )   --->
        <CFIF useOther IS "yes">
            AND in_aceNumber <> #FORM.hidden_aceNumber#
        </CFIF>
            AND (in_qty IS NULL OR in_qty = 100) <!---
            AND dt_dateUpdated < #DateAdd("D",-1 ,Now())# --->




            <!--- 123 --->
            <!---
    	SELECT *
    	FROM  tb_canceledNew_admin
            WHERE in_qty = 123<!---
            AND in_aceNumber IN (
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code = 955
                                ) --->
<!--- AND in_aceNumber LIKE '9%' --->
            AND  (ch_status = 'nw' OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi' OR ch_status = 'll')
            AND dt_dateUpdated <  '2007-11-28 00:47:58.000'

<CFIF IsDefined("cookie.donnasCookie")>
    ORDER BY in_aceNumber DESC
</CFIF>
             --->


    </CFQUERY>
    <CFIF q_cw.RecordCount EQ 0>
        <CFQUERY NAME="q_cw" DATASOURCE="#application.bhs_inventory1#">
        	SELECT *
        	FROM  tb_canceledNew_admin
        	WHERE ch_status = 'cw'
            <CFIF useOther IS "yes">
                AND in_aceNumber <> #FORM.hidden_aceNumber#
            </CFIF>
                AND (dt_dateUpdated < #DateAdd("D",-30 ,Now())# OR (in_qty < 10 AND dt_dateUpdated < #DateAdd("D",-7 ,Now())#))
                ORDER BY in_qty
        </CFQUERY>
        <CFIF q_cw.RecordCount EQ 0>
            <CFQUERY NAME="q_cw" DATASOURCE="#application.bhs_inventory1#">
            	SELECT *
            	FROM  tb_canceledNew_admin
            	WHERE ch_status = 'cw'
                <CFIF useOther IS "yes">
                    AND in_aceNumber <> #FORM.hidden_aceNumber#
                </CFIF>
                    AND (dt_dateUpdated < #DateAdd("D",-20 ,Now())# OR (in_qty < 20 AND dt_dateUpdated < #DateAdd("D",-7 ,Now())#))
                    ORDER BY in_qty
            </CFQUERY>
            <CFIF q_cw.RecordCount EQ 0>
                <CFQUERY NAME="q_cw" DATASOURCE="#application.bhs_inventory1#">
                	SELECT *
                	FROM  tb_canceledNew_admin
                	WHERE ch_status = 'cw'
                    <CFIF useOther IS "yes">
                        AND in_aceNumber <> #FORM.hidden_aceNumber#
                    </CFIF>
                        AND (dt_dateUpdated < #DateAdd("D",-10 ,Now())# OR (in_qty < 100 AND dt_dateUpdated < #DateAdd("D",-7 ,Now())#))
                        ORDER BY in_qty
                </CFQUERY>
                <CFIF q_cw.RecordCount EQ 0>
                    <CFQUERY NAME="q_cw" DATASOURCE="#application.bhs_inventory1#">
                    	SELECT *
                    	FROM  tb_canceledNew_admin
                    	WHERE ch_status = 'cw'
                        <CFIF useOther IS "yes">
                            AND in_aceNumber <> #FORM.hidden_aceNumber#
                        </CFIF>
                            ORDER BY in_qty
                    </CFQUERY>
                    <CFSET bVirgin = "Group 5 - (LT 10 days old or GT 100 left)">
                <CFELSE>
                    <CFSET bVirgin = "Group 4 - (10 days old or LT 100 left)">
                </CFIF>
            <CFELSE>
                <CFSET bVirgin = "Group 3 - (20 days old or LT 20 left)">
            </CFIF>
        <CFELSE>
            <CFSET bVirgin = "Group 2 - (30 days old or LT 10 left)">
        </CFIF>
    <CFELSE>
        <CFSET bVirgin = "Group 1 - (new)">
    </CFIF>


    <CFIF q_cw.RecordCount EQ 0>
       <BR><BR><H1>Finished!</H1>
    </CFIF>
    <CFSET aceNumber = q_cw.in_aceNumber>
    <CFSET leftToGo = q_cw.RecordCount>
    <CFSET lastUpdated = DateFormat(q_cw.dt_dateUpdated, "m/d/yy")>
    <CFSET status = "#q_cw.ch_status#">
    <CFSET thisQty = q_cw.in_qty>
    <CFSET reason = q_cw.vc_reasonDeleted>
</CFIF>

<HEAD>
<TITLE>CN-CW</TITLE>
<STYLE>
    BODY,TD,INPUT{font-family:verdana;font-size:11px;margin:10,10,5,10}
    .small{font-size:10px;color:gray}
    .smallBlack{font-size:10px;}

</STYLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="formValidation.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="trimWhitespace.js"></SCRIPT>
<SCRIPT>
self.resizeTo(500,670);
self.moveTo(0,0);
function openAcenet(){
    window.open('http://www.acehardware-acenet.com','windowNameRight','width=770,height=550,screenX=495,screenY=0,top=0,left=495,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
}
function changeNumber(){
    newAceNumber = Trim(form_changeNumber.text_changedNumber.value);
    if(  (!isWholeNumber(newAceNumber))  || (newAceNumber.length < 5 ) || (newAceNumber.length == 6 )   ){
        alert("You tried to change the number to  \"" + (newAceNumber) + "\" \n\nPAY ATTENTION!");
        return false;
    }else{
        //alert("ok, should submit");
        //location.href = 'admin_hotsheetsProcessing.cfm?message=<CFOUTPUT>#aceNumber#</CFOUTPUT>&other=<CFOUTPUT>#aceNumber#</CFOUTPUT>&what=' + what;
        return true ;
    }
}
function validateRadios(thisRadioValue){
    if (numberWasCopied==true){
        newAceNumber = Trim(form_changeNumber.text_changedNumber.value);
        if(newAceNumber == <CFOUTPUT>#aceNumber#</CFOUTPUT>){
            if(thisRadioValue.value == 'other' || thisRadioValue.value == 'ltl' || thisRadioValue.value == 'no'){
                form_radios.submit();
            }else{
                return false;
            }
        }else{
            alert("Whoa!  What are you doing?  You changed the number but you didn't hit Enter!  Which number are you working with?");
            return false;
        }
    }else{
        alert("You didn't copy and paste the number first.  Make sure your're have <CFOUTPUT>#aceNumber#</CFOUTPUT> open in Acenet.");
    }
}
function validateQty(){
        thisQty = Trim(form_radios.text_availableCorpInv.value);
        if(    (!isWholeNumber(thisQty)) || (!isNotBlank(thisQty))){
            alert("You entered \"" + thisQty + "\" for Available Corp Inv!\nDid you have your coffee this morning?");
            return false;
        }else{
            return true;
        }
}
function copyToClipBoard(thisObject){
    thisObject.innerText = thisObject.value;
    thisValue = thisObject.createTextRange();
    thisValue.execCommand("Copy");
    thisObject.style.backgroundColor = 'FFFFCC';
    thisObject.select();
}

var numberWasCopied = false;
</SCRIPT>
</HEAD>
<BODY<!--- ONLOAD="copyToClipBoard(form_changeNumber.text_changedNumber)"--->>
<BR><SPAN STYLE="font-size:17px;font-weight:bold">Canceled/New Admin - <SPAN STYLE="background-color: yellow;">CW</SPAN></SPAN><BR>
<A HREF="admin_hotsheetsProcessingCW.cfm"><B STYLE=color:purple>cw</B></A>&nbsp;&nbsp;<A HREF="admin_hotsheetsProcessingNW.cfm">nw</A>&nbsp;&nbsp;<A HREF="admin_hotsheetsProcessingNW.cfm?oldImages">oi</A>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

<CFOUTPUT>
    #leftToGo# left in CW,<!--- (canceled, waiting - Canceled by Ace but there are still some left in stock so they're waiting around until they die and go to heaven.)--->
    #bVirgin#<BR><BR>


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
            <FORM ACTION="?rand=#Randomize(9)#" METHOD="post" NAME="form_changeNumber" ONSUBMIT="return changeNumber()">
        	<TD COLSPAN="2">
                <INPUT NAME="text_changedNumber" STYLE="font-size:16px;font-weight:bold;width:100" VALUE="#aceNumber#" ONCLICK="select(this);numberWasCopied=true;this.style.backgroundColor = 'FFFFCC';" MAXLENGTH="7"></TD>
            </FORM>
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
                    last update: #DateFormat(q_cna.dt_dateUpdated, "m/d/yy")#, #q_cna.ch_status#<BR>
                    (#q_cna.vc_reasonDeleted#)
                    <HR SIZE="1" NOSHADE CLASS="small">
                    last HOT: #DateFormat(q_cna.dt_dateUpdatedHOT, "m/d/yy")#,#q_cna.ch_lastHOTstatus#
                    (#q_cna.vc_lastHOTstatus_reason#)
                    <HR SIZE="1" NOSHADE CLASS="small">
                    last HOT level2/upc/brand update: #DateFormat(q_detail2.dt_updatedHOT, "m/d/yy")#
                </SPAN></TD>
        </TR>
        <FORM ACTION="?rand=#Randomize(9)#" METHOD="post" NAME="form_radios" ONSUBMIT="return validateQty()"><!---
        <TR>
        	<TD COLSPAN="6"><SPAN STYLE="color:blue">READ DESC FIRST!</SPAN><BR>If <SPAN STYLE="color:red">"Bulletin only item - No RSC
stock available"</SPAN>, Status = "Cancelled"</TD> --->
        <TR>
        	<TD ALIGN="right">Status:</TD>
        	<TD ALIGN="center">(blank)<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="blank" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">Cancelled<BR>or<BR><SPAN STYLE="font-size:9px">REASON<BR>CLOSED<BR>OUT<BR></SPAN><INPUT TYPE="radio" NAME="radio_status" VALUE="canceled" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">Future Itm<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="futureItm" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">Paint Div<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="paintDiv" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">(other)<BR><INPUT TYPE="radio" NAME="radio_status" VALUE="other" ONCLICK="validateRadios(this)"></TD>
        </TR><!---
        <TR>
        	<TD ALIGN="right">Ship UPS:</TD>
        	<TD ALIGN="center">YES<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="yes" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">OVR<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="ovr" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">LTL<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="ltl" ONCLICK="x=confirm('This is ONLY IF the item is actually LTL!');if(!x){this.checked=false}else{validateRadios(this)}"></TD>
        	<TD ALIGN="center">NO<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="no" ONCLICK="x=confirm('This is ONLY IF the item is Hazardous or Restricted!');if(!x){this.checked=false}else{validateRadios(this)}"></TD>
        	<TD ALIGN="center">(other)<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="other" ONCLICK="validateRadios(this)"></TD>
        </TR> --->
        <TR>
        	<TD ALIGN="right" STYLE="color:green">Ship to Retailer:</TD>
        	<TD ALIGN="center">&nbsp;<BR>(blank)<BR><BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="yes" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">OS1<BR>&<BR>OS2<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="ovr" ONCLICK="validateRadios(this)"></TD>
        	<TD ALIGN="center">OS3<BR>&<BR>LTL<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="ltl" ONCLICK="x=confirm('This is ONLY IF the item is LTL or OS3!');if(!x){this.checked=false}else{validateRadios(this)}"></TD>
        	<TD ALIGN="center">Hazardous<BR>or<BR>Restricted<BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="no" ONCLICK="x=confirm('This is ONLY IF the item is Hazardous or Restricted!');if(!x){this.checked=false}else{validateRadios(this)}"></TD>
        	<TD ALIGN="center">&nbsp;<BR>(other)<BR><BR><INPUT TYPE="radio" NAME="radio_ups" VALUE="other" ONCLICK="validateRadios(this)"></TD>
        </TR>
        <TR>
        	<TD ALIGN="right" STYLE="color:blue" NOWRAP>Available Corp Inv:</TD>
        	<TD COLSPAN="5">
                <INPUT TYPE="Text" NAME="text_availableCorpInv" VALUE="" STYLE="width:80">
                <SPAN CLASS="smallBlack">(Qty. on #lastUpdated#: #thisQty#)</SPAN></TD>
        </TR>
        <TR>
        	<TD COLSPAN="6" ALIGN="center">
                <SPAN CLASS="small">(Hit Enter to save or click on the button below:)<BR></SPAN>
                <INPUT TYPE="Submit" NAME="submit_next" VALUE="Save"></TD>
        </TR>
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
        </FORM>
    </TABLE>


<!---
        <A HREF="admin_xmlBuild_Product_delete_single.cfm?sku=#aceNumber#">DELETE #aceNumber# from AMZ</A>&nbsp;&nbsp;<A HREF="##">ZERO out #aceNumber# on AMZ</A> --->
</CFOUTPUT>
</BODY>