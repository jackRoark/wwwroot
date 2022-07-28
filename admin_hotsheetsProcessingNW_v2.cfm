<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW_v2.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               Tony 12/07/14 4:51A Sunday

Description:        admin for processing new items not yet in tb_detail

Notes:              aka "nw" (new, waiting [for quantity to be > 0 to go live])
                    copied from admin_hotsheetsProcessingNW.cfm

                    remember, these are CURRENTLY NOT IN TB_DETAIL
                                        CURRENTLY ARE IN TB_DETAIL_NEWDELETED
                    
                    from admin_hotsheetsProcessingNW.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFPARAM NAME="leftToGo" DEFAULT="?">
<CFPARAM NAME="messageColor" DEFAULT="red">
<CFPARAM NAME="message" DEFAULT="">
<CFPARAM NAME="useOther" DEFAULT="no">
<CFPARAM NAME="formToShow" DEFAULT="admin_hotsheetsProcessingNW3_v2.inc">
<CFPARAM NAME="step" DEFAULT="3">
<CFPARAM name="SESSION.list_skipTheseSKUs" type="string" default="0000000">
    <CFIF IsDefined("URL.skipThisSKU")>
         <cfset SESSION.list_skipTheseSKUs = ListAppend(SESSION.list_skipTheseSKUs, URL.skipThisSKU)>
    </CFIF>
            
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">

<CFIF IsDefined("URL.oldImages")>
    <CFSET bodyBackgroundColor = "moccasin">
    <CFSET title               = "OI">
    <CFSET projectMessage      = "If bhs image matches acenet image, leave as is. <SPAN STYLE=color:red>If NOT, use acenet's image.</SPAN></SPAN>">
    <CFSET thisURLstring       = "oldImages">
<CFELSEIF IsDefined("URL.oneQuote")>
    <CFSET bodyBackgroundColor = "LemonChiffon">
    <CFSET title               = "OQ">
    <CFSET projectMessage      = "These have something wrong with the title as far as quotes">
    <CFSET thisURLstring       = "oneQuote">
<CFELSEIF IsDefined("URL.lowestSellable")>
    <CFSET bodyBackgroundColor = "honeydew">
    <CFSET title               = "LS">
    <CFSET projectMessage      = "Lowest sellable unit: If Level 2 is lower than &quot;OM w/o HC&quot; AND the &quot;Order Mult&quot; is 1, &quot;Each Cost&quot; = &quot;OM w/o HC&quot; x 1.1">
    <CFSET thisURLstring       = "lowestSellable">
<CFELSEIF IsDefined("URL.verifyInfo")>
    <CFSET bodyBackgroundColor = "Linen">
    <CFSET title               = "VI">
    <CFSET projectMessage      = "Verify all info because at least one of the following has changed: OMrsc mfgNum OMtext merchClass productGroupCode description, image ">
    <CFSET thisURLstring       = "verifyInfo">
<CFELSEIF IsDefined("URL.newWaitingNonVirgin")>
    <CFSET bodyBackgroundColor = "paleturquoise">
    <CFSET title               = "NW (non-virgins)">
    <CFSET projectMessage      = "New, Waiting for qty in at least 1 of the 4 RSCs.">
    <CFSET thisURLstring       = "newWaitingNonVirgin">
<CFELSEIF IsDefined("URL.newNow")>
    <CFSET bodyBackgroundColor = "burlywood">
    <CFSET title               = "NN">
    <CFSET projectMessage      = "These are not brand new so they should be able to go live now.">
    <CFSET thisURLstring       = "newNow">
<CFELSEIF IsDefined("URL.ebayLive")>
    <CFSET bodyBackgroundColor = "palegreen">
    <CFSET title               = "Ebay Live">
    <CFSET projectMessage      = "These are live on ebay and have to make sure there's qty!">
    <CFSET thisURLstring       = "ebayLive">
<CFELSE><!--- NW,virgins --->
    <CFSET bodyBackgroundColor = "aliceblue">
    <CFSET title               = "NW (virgins)">
    <CFSET projectMessage      = "New, Waiting - new items to be added if enough qty in 4 RSCs.">
    <CFSET thisURLstring       = "">
</CFIF>




<CFIF IsDefined("FORM.text_changedNumber") OR IsDefined("URL.text_changedNumber")>
    <!---when coming from amzPriceUpdates_bottom--->
    <CFIF IsDefined("URL.text_changedNumber")>
        <CFSET aceNumber_passedIn = URL.text_changedNumber>
    <CFELSE>
        <CFSET aceNumber_passedIn = FORM.text_changedNumber>
    </CFIF>
    <CFQUERY NAME="q_allStatuses" DATASOURCE="#application.bhs_inventory1#">
    	SELECT *
    	FROM  tb_canceledNew_admin
    	WHERE in_aceNumber = '#aceNumber_passedIn#'
        AND in_aceNumber != #dontUseSKU1#
        AND in_aceNumber != #dontUseSKU2#
    </CFQUERY>
    <CFIF q_allStatuses.RecordCount GT 0>
        <CFSET aceNumber = q_allStatuses.in_aceNumber>
        <CFSET lastUpdated = DateFormat(q_allStatuses.dt_dateUpdated, "m/d/yy")>
        <CFSET status = q_allStatuses.ch_status>
        <CFSET thisQty = q_allStatuses.in_qty>
    <CFELSE>
        <CFIF application.tonysSKU IS FORM.text_changedNumber>
            <CFSET activeUser = "Tony">
        <CFELSEIF application.mamsSKU IS FORM.text_changedNumber>
            <CFSET activeUser = "Gloria">
        <CFELSEIF application.hopesSKU IS FORM.text_changedNumber>
            <CFSET activeUser = "Jessica">
        <CFELSE>
            <CFSET activeUser = "None">
        </CFIF>

        <CFIF activeUser IS "None">
            <CFSET message = FORM.text_changedNumber & " doesn't exist in the Canceled/New database. A new number is ready below.">
        <CFELSE>
            <CFSET message = "<SPAN STYLE=color:blue>" & activeUser & "</SPAN> is currently working on <SPAN STYLE=color:blue>" & FORM.text_changedNumber & "</SPAN>. A new number is ready below.">
        </CFIF>

        <CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#">
        	SELECT *
        	FROM  tb_canceledNew_admin
        	WHERE ch_status = 'nw'
            AND dt_dateUpdated < #DateAdd("D",-3 ,Now())#<!---
            AND in_qty IS NULL--->
            AND in_aceNumber != #dontUseSKU1#
            AND in_aceNumber != #dontUseSKU2#
        </CFQUERY>
        <CFSET aceNumber = q_nw.in_aceNumber>
        <CFSET leftToGo = q_nw.RecordCount>
        <CFSET lastUpdated = DateFormat(q_allStatuses.dt_dateUpdated, "m/d/yy")>
        <CFSET status = q_allStatuses.ch_status>
        <CFSET thisQty = q_nw.in_qty>
    </CFIF>
    <CFSWITCH EXPRESSION="#thisUser#">
        <CFCASE VALUE="tony">
            <CFSET application.tonysSKU = aceNumber>
        </CFCASE>
        <CFCASE VALUE="mam">
            <CFSET application.mamsSKU = aceNumber>
        </CFCASE>
        <CFCASE VALUE="hope">
            <CFSET application.hopesSKU = aceNumber>
        </CFCASE>
        <CFDEFAULTCASE><!---
            <CFSET userSKU_NW[3][3] = q_nw.in_aceNumber>--->
        </CFDEFAULTCASE>
    </CFSWITCH>

    <CFSET formToShow = "admin_hotsheetsProcessingNW3_v2.inc">
<!---process form3 (longDesc), x(show form4 (image))--->
<CFELSEIF IsDefined("FORM.textArea_longDesc")>
    <CFSET array_bullets = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <CFLOOP FROM="1" TO="#ArrayLen(array_bullets)#" INDEX="i">
        <CFIF Len(i) IS 1>
            <CFSET thisSequenceNumber = "0" & i>
        <CFELSE>
            <CFSET thisSequenceNumber = i>
        </CFIF>
        <CFQUERY name="q_longDesc" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_longDesc
            WHERE ace_sku = '#FORM.hidden_aceNumber#'
            AND sequence_number = '#thisSequenceNumber#'
        </CFQUERY>
        <CFIF q_longDesc.RecordCount IS 0>
            <CFQUERY name="q_i" DATASOURCE="#application.bhs_inventory1#">
                INSERT tb_longDesc(
                    ace_sku,
                    sequence_number,
                    bullet_text
                )
                VALUES(
                    '#FORM.hidden_aceNumber#',
                    '#thisSequenceNumber#',
                    '#Trim(array_bullets[i])#'
                )
            </CFQUERY>
        <CFELSE>
            <CFQUERY name="q_u" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_longDesc
                SET bullet_text = '#Trim(array_bullets[i])#'
                WHERE ace_sku = '#FORM.hidden_aceNumber#'
                AND sequence_number = '#thisSequenceNumber#'
            </CFQUERY>
        </CFIF>
    </CFLOOP>
    <!---now delete leftover rows--->
    <CFQUERY name="q_longDesc_all" DATASOURCE="#application.bhs_inventory1#">
        SELECT *
        FROM tb_longDesc
        WHERE ace_sku = '#FORM.hidden_aceNumber#'
    </CFQUERY>
    <CFIF q_longDesc_all.RecordCount GT ArrayLen(array_bullets)>
        <CFSET lastSequenceNumber = ArrayLen(array_bullets)>
        <CFIF Len(lastSequenceNumber) IS 1>
            <CFSET lastSequenceNumber = "0" & i>
        <CFELSE>
            <CFSET thisSequenceNumber = i>
        </CFIF>
        <CFQUERY name="q_uLeftOver" DATASOURCE="#application.bhs_inventory1#">
            DELETE
            FROM tb_longDesc
            WHERE ace_sku = '#FORM.hidden_aceNumber#'
            AND sequence_number > '#lastSequenceNumber#'
        </CFQUERY>
        <CFSET bullets          = getBullets(FORM.hidden_aceNumber)>
        <CFSET firstBullet      = bullets.firstBullet>
    </CFIF>
    <!--- set status --->
    <!---insert into tb_detail, other 3 steps, then go to STEP 2--->
    <CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
        <!---1 insert--->
        INSERT INTO tb_detail
        SELECT *
        FROM  tb_detail_newDeleted
        WHERE stk_num = #FORM.hidden_aceNumber#
        <!---2 delete--->
        DELETE
        FROM  tb_detail_newDeleted
        WHERE stk_num = #FORM.hidden_aceNumber#
        <!---3 ups--->
        <!---4 update--->
        UPDATE tb_canceledNew_admin
        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
        in_qty = #FORM.text_availableCorpInv#,
        ch_status = 'do',
        vc_reasonDeleted = 'NW4'
        WHERE in_aceNumber = #FORM.hidden_aceNumber#
    </CFQUERY>
    <CFSET message = "Update in Step 1 OK. (" & FORM.hidden_aceNumber & ", " & FORM.radio_status & ", " & FORM.radio_UPS & ", " & FORM.text_availableCorpInv &") updated, ll">
    <CFSET messageColor = "green"><!--- 
    <CFSET step = 3>
    <CFSET formToShow = "admin_hotsheetsProcessingNW3_v2.inc"> --->

<!---DEFAULT ***************************************************************--->
<CFELSE>2
    <CFQUERY NAME="q_nw" DATASOURCE="#application.bhs_inventory1#">
    	SELECT *
    	FROM  tb_canceledNew_admin

        <CFIF IsDefined("URL.oneQuote")>
            WHERE in_aceNumber IN (
					SELECT ace_sku
					FROM tb_longDesc
					WHERE sequence_number = '01'
					AND (bullet_text LIKE '*%')
					OR  (bullet_text LIKE '"%' AND CHARINDEX ('"',bullet_text, 2) = 0)
                    )


            AND (ch_status = 'll')

        <CFELSEIF IsDefined("URL.lowestSellable")>
            WHERE in_aceNumber IN <!--- (
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code  IN(
                                                        '310',
                                                        '311',
                                                        '341',
                                                        '369',
                                                        '762',
                                                        '150',
                                                        '575',
                                                        '577',
                                                        '682',
                                                        '887',
                                                        '466',
                                                        '475',
                                                        '570',
                                                        '586',
                                                        '679',
                                                        '463',
                                                        '478',
                                                        '488',
                                                        '490',
                                                        '546' <!--- wasn't on ace's list (5408810) --->
                                                        )
                                )
            AND (ch_status = 'nw' OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi' OR ch_status = 'll')
            <!---  AND in_qty = 0 ---><!---
            AND (in_aceNumber LIKE '6%'  OR in_aceNumber LIKE '9%'  <!--- OR in_aceNumber LIKE '2%' ---> ) --->
            AND dt_dateUpdated <  '2007-10-19 13:47:58.000' --->
			                         (2136968,2136976,2136984,2137057,2137065,2137073,2137081,2137099,2137107,2137115,2295079,2295087,2295095,2295103,2295111,2295129,2295137,2295194,2295202,2295251,2295533,2295673,2295806,2295814,2295830,2298107,2298396,2301166,2301331,2301778,2301786,2301794,2301802,2301810,2302560,2302610,2302636,2302685,2305530,3301934,3301975,3302502,3314119,8292823,8292831,8292849,8292856,8292864,8292872)
            AND (ch_status != 'll')
            AND dt_dateUpdated < #DateAdd("D",-5 ,Now())#

        <CFELSEIF IsDefined("URL.verifyInfo")>
            WHERE ch_status = 'vi'<!---
            WHERE in_qty IS NULL
            AND (ch_status = 'nw' OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi' --->

        <!--- non-virgins --->
        <CFELSEIF IsDefined("URL.newWaitingNonVirgin")>
            WHERE ch_status = 'nw'
            AND dt_dateUpdated < #DateAdd("D",-33 ,Now())#<!---
            AND in_aceNumber NOT LIKE '9%' --->

        <!--- NN --->
        <CFELSEIF IsDefined("URL.newNow")>
            WHERE ch_status = 'nn'<!---
            this isn't working
            AND in_aceNumber NOT IN(
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code = 955
                                )   ---> <!---
            no because 0 qty in NN turn into NW --or does it? --->
            AND dt_dateUpdated < #DateAdd("D",-7 ,Now())# <!---
            AND in_aceNumber NOT LIKE '9%' --->
            
        <!--- EL --->
        <CFELSEIF IsDefined("URL.newNow")>
            WHERE ch_status = 'll'
            AND in_aceNumber  IN(
                                SELECT Custom
                                FROM tb_ebay
                                WHERE merch_cls_code = 955
                                ) 
            AND dt_dateUpdated < #DateAdd("D",-7 ,Now())#

        <!--- virgins --->
        <CFELSE>
            WHERE in_qty IS NULL
            AND (ch_status = 'nw'<!---   OR ch_status = 'nn' OR ch_status = 'ni' OR ch_status = 'vi'OR ch_status = 'll' --->)<!--- why was I adding non-virgins? --->
            <!--- AND in_aceNumber IN (
                                SELECT stk_num
                                FROM tb_detail
                                WHERE merch_cls_code = 923
                                ) ---><!---
                                AND dt_dateUpdated <  '2007-12-18 13:47:58.000' --->
			<CFIF IsDefined("URL.skipThisSKU")>
				AND in_aceNumber NOT IN (#SESSION.list_skipTheseSKUs#)
			</CFIF>
        </CFIF>
        <CFIF useOther IS "yes">
            AND in_aceNumber <> #FORM.hidden_aceNumber#
        </CFIF><!--- no need when status will change on the fly--->  <!---
        AND dt_dateUpdated < #DateAdd("D",-20 ,Now())# ---><!---
        AND dt_dateUpdated >  '2007-08-25 13:47:58.000' --->

        <!--- don't use anyone's current SKU, not even current user's, since it's set AFTER this --->
        AND in_aceNumber != #application.tonysSku#
        AND in_aceNumber != #application.gloriasSKU#
        AND in_aceNumber != #application.lalasSku#
        AND in_aceNumber != #application.jessikasSku#
        AND in_aceNumber != #application.rosasSku#

        <!---
        (AND not in merchClass AND not in prodGroup)---><!---
        AND in_aceNumber IN (
                            SELECT stk_num
                            FROM tb_detail
                            WHERE upc IS NULL OR upc = ''
                            )--->
        <!---classes not used--->
        AND in_aceNumber NOT IN (
                                SELECT stk_num
                                FROM tb_detail_newDeleted
                                WHERE merch_cls_code IN(
                                                        SELECT ch_classID
                                                        FROM tb_classesNotUsed
                                                        )
                                )
        ORDER BY dt_dateUpdated ASC
    </CFQUERY>


    <CFIF q_nw.in_aceNumber GT 0>
        <CFSWITCH EXPRESSION="#thisUser#">
            <CFCASE VALUE="Tony">
                <CFSET application.tonysSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Gloria">
                <CFSET application.gloriasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Lala">
                <CFSET application.lalasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Jessika">
                <CFSET application.jessikasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFCASE VALUE="Rosa">
                <CFSET application.rosasSKU = q_nw.in_aceNumber>
            </CFCASE>
            <CFDEFAULTCASE><!---
                <CFSET userSKU_NW[3][3] = q_nw.in_aceNumber>--->
            </CFDEFAULTCASE>
        </CFSWITCH>
    </CFIF>

    <CFSET aceNumber = q_nw.in_aceNumber>
    <CFSET leftToGo = q_nw.RecordCount>
    <CFSET lastUpdated = DateFormat(q_nw.dt_dateUpdated, "m/d/yy")>
    <CFSET status = "#q_nw.ch_status#">
    <CFSET thisQty = q_nw.in_qty>
    
    
    <CFSET bullets          = getBullets(aceNumber)>
    <CFSET firstBullet      = bullets.firstBullet>
    <CFSET remainingBullets = bullets.remainingBullets>
</CFIF><!---
<HR>
<CFOUTPUT>
this user is #thisUser#<BR>
tonysSKU #application.tonysSKU#<BR>
gloriasSKU #application.gloriasSKU#<BR>
lalasSKU #application.lalasSKU#<BR>
jessikasSKU #application.jessikasSKU#<BR>
rosasSKU #application.rosasSKU#<BR>
dontUseSKU1 #dontUseSKU1#<BR>
dontUseSKU2 #dontUseSKU2#<BR>
</CFOUTPUT> --->
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="formValidation.js"></SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="trimWhitespace.js"></SCRIPT>
<SCRIPT>
    self.resizeTo(614,1010);
    self.moveTo(0,0);
    function openAcenet(){
        window.open('http://www.acehardware-acenet.com','windowNameRight','width=660,height=850,screenX=515,screenY=0,top=0,left=611,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
    }
<CFIF formToShow IS "admin_hotsheetsProcessingNW1.inc">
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
            if(newAceNumber == '<CFOUTPUT>#aceNumber#</CFOUTPUT>'){
                if(thisRadioValue.value == 'other' || thisRadioValue.value == 'ltl' || thisRadioValue.value == 'no' || thisRadioValue.value == 'no_descAvail' || thisRadioValue.value == 'yes_descAvail' && validateQty()==true){
                    form_radios.submit();
                }else{
                    return false;
                }
            }else{
                alert("Whoa!  What are you doing?  You changed the number but you didn't hit Enter!  Which number are you working on?");
                return false;
            }
        }else{
            alert("You didn't copy and paste the number first.  Make sure your're have <CFOUTPUT>#aceNumber#</CFOUTPUT> open in Acenet.");
        }
    }
</CFIF>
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

    function popWindow_writesToOpener(url,windowName,width,height,left,top,location,toolbar){
        msgWindow=open(url,windowName,'menubar=no,toolbar=' + toolbar + ',location=' + location + ',directories=0,titlebar=no,width=' + width + ',height=' + height + ',scrollbars=yes,resizable=yes,left=' + left + ',top=' + top + '');
        msgWindow.focus();
        if (msgWindow.opener == null)
            msgWindow.opener = self;
    }


</SCRIPT>
<CFOUTPUT>
<HEAD>
    <STYLE>
        BODY,TD,INPUT{font-family:verdana;font-size:11px;margin:10,10,5,10}
        BODY{background-color:#bodyBackgroundColor#}
        .small{font-size:10px;color:gray}
        .smallBlack{font-size:10px;}
        .detailUsed         {font:8pt "MS Sans Serif";font-weight:bold;padding:1}
        .detailUsedData     {font:8pt "MS Sans Serif";                 padding:1;border:0px;background-color:white;width:60;margin:0,0,0,0}
        .detailUsedData_desc{font: 8pt 'Arial Narrow';                 padding:1;border:0px;background-color:white;width:150;margin:0,0,0,0}
        .detailNotUsed      {font:8pt "MS Sans Serif";font-weight:bold;padding:1;color:BBBBBB}
        .detailNotUsedData  {font:8pt "MS Sans Serif";                ;padding:1;color:BBBBBB;margin:0,0,0,0}
    </STYLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <TITLE>CN - NW - Step #step#</TITLE>
</HEAD>
<BR>
<SPAN CLASS="header">Canceled/New Admin - <SPAN STYLE="background-Color:yellow">#title#</SPAN> - Step #step#</SPAN><BR>
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingCW.cfm">CW</A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?"><CFIF title IS "NW"><B STYLE=color:red></CFIF>NW (virgins)</B></A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?newWaitingNonVirgin"><CFIF title IS "NW"><B STYLE=color:red></CFIF>NW (non-virgins)</B></A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?oldImages"><CFIF title IS "OI"><B STYLE=color:red></CFIF>OI</B></A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?oneQuote" ><CFIF title IS "OQ"><B STYLE=color:red></CFIF>OQ</B></A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?lowestSellable"><CFIF title IS "LS"><B STYLE=color:red></CFIF>LS</B></A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?verifyInfo"><CFIF title IS "VI"><B STYLE=color:red></CFIF>VI</B></A>&nbsp;
<A style="color:C3C3C3" HREF="admin_hotsheetsProcessingNW.cfm?newNow"><CFIF title IS "NN"><B STYLE=color:red></CFIF>NN</B></A>&nbsp;
<A style="color:C3C3C3" HREF="x"><CFIF title IS "EL"><B STYLE=color:red></CFIF>EL</B></A>&nbsp;
<DIV STYLE="padding:2"></DIV>
<A HREF="admin_hotsheetsProcessingCW_v2.cfm">CW</A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?"><CFIF title IS "NW"><B STYLE=color:red></CFIF>NW (virgins)</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?newWaitingNonVirgin"><CFIF title IS "NW"><B STYLE=color:red></CFIF>NW (non-virgins)</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?oldImages"><CFIF title IS "OI"><B STYLE=color:red></CFIF>OI</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?oneQuote" ><CFIF title IS "OQ"><B STYLE=color:red></CFIF>OQ</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?lowestSellable"><CFIF title IS "LS"><B STYLE=color:red></CFIF>LS</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?verifyInfo"><CFIF title IS "VI"><B STYLE=color:red></CFIF>VI</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW_v2.cfm?newNow"><CFIF title IS "NN"><B STYLE=color:red></CFIF>NN</B></A>&nbsp;
<A HREF="x"><CFIF title IS "EL"><B STYLE=color:red></CFIF>EL</B></A>&nbsp;
<DIV STYLE="padding:2"></DIV>
<DIV STYLE="border:solid 1px ##green;padding:2;background-color:white">#projectMessage#</DIV>
</CFOUTPUT>
<!--- 
<cfoutput>#formToShow#</cfoutput>
<CFINCLUDE TEMPLATE="#formToShow#"> --->

        
<CFOUTPUT><!--- 
    <CFIF firstBullet NEQ ""> --->

    <DIV CLASS="detailUsed" STYLE="font-weight:normal;FONT-SIZE: 10pt;border:1px solid green">
    <B STYLE="color:green">Current description for <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B>
        <BR>
        #firstBullet#
        #remainingBullets#
        <!--- "ok as is" button --->
        <FORM NAME="form3_longDescOK" METHOD="post">
            <INPUT TYPE="Hidden" NAME="hidden_noChangesLongDesc">
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="ok as is">    
        </FORM>
        <BR>
    
        <FORM NAME="form3_longDesc" METHOD="post">
            <B STYLE="color:green">Enter new Description for <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B><br />
            <TEXTAREA NAME="textArea_longDesc" STYLE="width:300;height:220;font:8pt 'MS Sans Serif'"></TEXTAREA><BR>
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="save">
        </FORM>
    </DIV>
</CFOUTPUT>