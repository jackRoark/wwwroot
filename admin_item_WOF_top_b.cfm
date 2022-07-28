<!--- ==========================================================================

Template:           admin_item_WOF_top.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:

Description:

Notes:

=========================================================================== --->
<!---
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF NOT IsDefined("SESSION.papLoggedIn")>
    <CFSET SESSION.papLoggedIn = false>
</CFIF>
<CFIF CGI.REMOTE_ADDR NEQ "71.229.98.160">
    <CFIF SESSION.papLoggedIn EQ false>
        <CFLOCATION url="admin_item_WOF_login.cfm" addtoken="no">
    </CFIF>
</CFIF> --->

<CFPARAM NAME="thisSKU" DEFAULT="30272">
<CFPARAM NAME="message" DEFAULT="">
<CFPARAM NAME="message2" DEFAULT="">


<CFIF IsDefined("FORM.text_aceNumber")>
    <CFSET thisSKU = FORM.text_aceNumber>
<CFELSEIF IsDefined("URL.lookup")>
    <CFSET thisSKU = URL.lookup>
<CFELSE>
    <CFSET thisSKU = 5073507>
</CFIF>


<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_description.inc"><!--- 
<CFINCLUDE TEMPLATE="udf_bullets.inc"> --->
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_fixPrice_minUnits.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="trackMarketing.inc">
<CFINCLUDE TEMPLATE="udf_keywords.inc">
<CFINCLUDE TEMPLATE="opa/nextTuesday.inc">

<TITLE>WOF top</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet.css" type="text/css">
<STYLE>
    BODY,TD{font-family:tahoma,arial;font-size:11px;padding-left:5}
    TD{white-space: nowrap}
    .t5_details_header{color:navy}
    INPUT{font-family:tahoma,arial;font-size:11px;}
    .detail4Table{
        border-collapse: collapse;
        border-width: 1
        }
    .skuDEsc{font-weight: bold;font-family: verdana;font-size:17px}
    .rightPad{padding-right:15px;}
</STYLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="windowPopper.js"></SCRIPT>
<SCRIPT>
    function copyToClipBoard(thisObject){
        thisObject.innerText = thisObject.value;
        thisValue = thisObject.createTextRange();
        thisValue.execCommand("Copy");
        thisObject.style.backgroundColor = 'FFFFCC';
    }
    function openAcenet(url,windoww){
        window.open(url,windoww,'width=660,height=1010,screenX=614,screenY=0,top=0,left=614,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
    }
</SCRIPT>
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
</HEAD>
</SCRIPT>
<CFIF IsDefined("URL.submittedSKU")>
    <BODY ONLOAD="document.getElementById('id_text_qty').select();document.getElementById('id_text_qty').style.backgroundColor = 'ffffc0';"><!--- 
<CFELSE>
    <BODY ONLOAD="document.getElementById('id_text_sku').select();"> --->
</CFIF><!--- 
MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  
MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  
MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -   --->
<CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
    SELECT TOP 1 *
    FROM tb_detail
    WHERE stk_num = '#thisSKU#'
</CFQUERY>
<!--- tb_detail4 details --->
<CFQUERY name="q_detail4" datasource="#application.bhs_inventory1#">
    SELECT TOP 1 *
    FROM tb_detail5
    WHERE vc_sku = '#thisSKU#'
</CFQUERY>
<!--- rsc-F qty --->
<CFQUERY name="q_f" datasource="#application.bhs_inventory1#">
    SELECT TOP 1 si_maxRscQty
    FROM tb_detail5
    WHERE vc_sku = '#thisSKU#'
    AND ch_rsc = 'FL01'
</CFQUERY>
<!--- rsc-X qty --->
<CFQUERY name="q_x" datasource="#application.bhs_inventory1#">
    SELECT TOP 1 si_maxRscQty
    FROM tb_detail5
    WHERE vc_sku = '#thisSKU#'
    AND ch_rsc = 'AL01'
</CFQUERY>



<CFIF q_detail.RecordCount EQ 0 AND q_detail4.RecordCount EQ 0>
    <CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_detail_newDeleted
        WHERE stk_num = '#thisSKU#'
    </CFQUERY>
    <CFSET message = "not in tb_detail<!--- This item was removed from BHS for some reason so please check it in Acenet if you haven't lately. --->">
    <CFSET message = "not found in neither old nor new database">
    <CFSET message2 = ".."><!--- 
    <CFIF q_detail.RecordCount EQ 0><!--- 
        <CFOUTPUT><DIV ALIGN="center" STYLE="padding:20;color:red"><B><PRE STYLE="font-size:17px">"#thisSKU#"</PRE></B> was not found.  Go <A HREF="javascript:history.back(1)">back</A>.</DIV></CFOUTPUT>
         --->
         <CFOUTPUT>
            <DIV ALIGN="center" STYLE="padding:20;color:red">
                <B><PRE STYLE="font-size:17px">"#thisSKU#"</PRE></B> was not found.  Go <A HREF="javascript:history.back(1)">back</A>.
            </DIV>
            <DIV ALIGN="center">
                <B STYLE="font-size:13px">However, since we're not using the new database yet<BR>
                if you're sure it's correct, order it:</B><!--- 
                <CFEXIT> --->
                <SCRIPT>
                    function validateOM(){
                       // if(document.getElementById('id_text_qty').value){
                       //     alert('asdf');
                      //      return false;
                      //  }else{
                            document.getElementById('id_text_sku').focus();
                            document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';
                            document.getElementById('id_text_qty').style.backgroundColor = 'white';
                            return true;
                        //}
                    }
                </SCRIPT>
                <FORM METHOD="post" ACTION="admin_item_WOF_bottom.cfm?notInDb" NAME="form_add" TARGET="frame_bottom" ONSUBMIT="return validateOM()">
                    Qty:<INPUT TYPE="text" NAME="text_qty" ID="id_text_qty" VALUE="1"
                    STYLE="width:40;font-size:10px;font-family:verdana" ONCLICK="this.select()" MAXLENGTH="3"><!--- 
                    <CFSET each_cost_hc = q_detail.each_cost + q_detail.each_cost * .10>
                    <CFSET OMcost = each_cost_hc * q_detail.dom_qty> --->
                    <INPUT TYPE="Hidden" NAME="hidden_OMcost_add" VALUE="0">
                    <INPUT TYPE="Hidden" NAME="hidden_sku_add" VALUE="#thisSKU#">
                    <INPUT TYPE="Hidden" NAME="hidden_OM_add" VALUE="1">
                    <INPUT TYPE="Hidden" NAME="hidden_desc_add" VALUE="tba">
                    <INPUT TYPE="Submit" VALUE="add" ONCLICK="document.getElementById('id_text_sku').focus();document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';document.getElementById('id_text_qty').style.backgroundColor = 'white'">
                </FORM>
            <FORM  METHOD="post" ACTION="admin_item_WOF_top.cfm">
                =================================================<BR><BR>
                Next SKU:&nbsp;<INPUT TYPE="text" NAME="text_aceNumber" ID="id_text_sku" MAXLENGTH="7" STYLE="width:75;font-size:10px;font-family:verdana">
                <INPUT TYPE="Submit" VALUE="look up">

            </FORM>
            </DIV>
        </CFOUTPUT>
    </CFIF> --->
</CFIF>





<CFSET debuggedDescription_thisOne = fixDescription(q_detail.description)>

<CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#">
    SELECT vendorName
    FROM tb_vendorNumNam
    WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' <!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
</CFQUERY>
<!--- 
<CFQUERY name="q_bullets" datasource="#application.bhs_inventory1#">
    SELECT *
    FROM tb_longDesc
    WHERE ace_sku = '#thisSKU#'
    ORDER BY sequence_number
</CFQUERY> --->

<!---set these here to not call function (and run query more than once)---><!--- 
<CFSET bullets          = getBullets(Left(thisSKU,7))>
<CFSET firstBullet      = bullets.firstBullet>
<CFSET remainingBullets = bullets.remainingBullets> --->

<CFIF q_f.si_maxRscQty EQ "">
    <CFSET rscFqty = 0>
<CFELSE>
    <CFSET rscFqty = q_f.si_maxRscQty>    
</CFIF>
<CFIF q_X.si_maxRscQty EQ "">
    <CFSET rscXqty = 0>
<CFELSE>
    <CFSET rscXqty = q_X.si_maxRscQty>    
</CFIF>
<CFIF rscFqty + rscXqty EQ 0>
    <SCRIPT>
        $(function(){
            $('body').css('background-color', 'blue');
            $('.qtys').css('background-color', 'yellow');
            $('.qtys').css('font-weight', 'bold');
        });
    </SCRIPT>
</CFIF>    
<TABLE BORDER="0" WIDTH="500">
    <TR>
        <TD VALIGN="top" WIDTH="280"><!--- 
            image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__
            image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__
            image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__
             --->
            <CFOUTPUT query="q_detail">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" WIDTH="280">
                    <TR>
                        <!--- image --->
                        <TD VALIGN="top"<!---  STYLE="padding-right:10;background-color:yellow" WIDTH="100" --->>
    <!---                         <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"100","100")>
                            <CFIF rv_newWidthOrHeight.newHeight IS "none">
                                <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR>coming<BR>soon!<BR><BR><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
                                <CFELSE>
                                <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#" ALT="#debuggedDescription_thisOne#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
                            </CFIF>
                            <BR>
                            if larger image exists, show link for popup, //but only if it's a jpg
                            <CFIF rv_newWidthOrHeight.isReduced IS true AND rv_newWidthOrHeight.newHeight NEQ "none"<!--- AND isJPG IS true--->>
                                <CFSET popupWidth = rv_newWidthOrHeight.originalWidth + 50>
                                <CFSET popupHeight = rv_newWidthOrHeight.originalHeight + 100>
                                <IMG SRC="images/icon_magnifyingGlass3.gif" ALT="" WIDTH="11" HEIGHT="11" BORDER="0" STYLE="position:relative;top:3;left:-2"> 
                                <!---URLEncodedFormat twice for pound sign issue--->
                                <A HREF="javascript:popWindow('largerImage.cfm?path=#thisImageVirtualPath#&title=#URLEncodedFormat(URLEncodedFormat(firstBullet))#&width=#rv_newWidthOrHeight.originalWidth#&height=#rv_newWidthOrHeight.originalHeight#','win_invoice#RandRange( 1,  999999)#','#popupWidth#','#popupHeight#','0','0','no','no')" CLASS="viewLargerImage">enlarge</A>
                            </CFIF> --->
                        <!--- new image way --->
                        <IMG SRC="http://assets.zuhof.com/#Trim(stk_num)#a.jpg" ALT="#debuggedDescription_thisOne#" TITLE="#debuggedDescription_thisOne#" BORDER="0" WIDTH="100" HEIGHT=""></TD>
                        <!--- bullets --->
                		<TD VALIGN="top" WIDTH="180"
                            <SPAN CLASS="t5_subHeader" xSTYLE="white-space:pre-wrap;">#debuggedDescription_thisOne#</SPAN><BR><!--- 
                                                        <SPAN CLASS="header" STYLE="position:relative;top:3;font-size:13px;white-space:pre-wrap;"><B>#firstBullet#</B></SPAN>
                                                        <SPAN STYLE="white-space:pre-wrap;">#remainingBullets#</SPAN><!--- --->
                            <SPAN CLASS="t5_price">#fixPrice(dom_qty, each_cost, ace_retail)#</SPAN>--->
                            <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
                            #rv_OMtext.OMtext#</TD>
                	</TR>

                    <CFIF rv_OMtext.explantoryText NEQ "">
                        <TR>
                            <TD CLASS="t5_explanatoryText" COLSPAN="2" WIDTH="100">
                                (1 Unit = #rv_OMtext.OMtext#)
                                <CFIF message NEQ "">
                                    <BR><DIV STYLE="color:red;font-weight:bold<!--- ;width:200 --->">#message#</SPAN>
                                </CFIF></TD>
                        </TR>
                    </CFIF>
                </TABLE>
            </CFOUTPUT><br /><CFOUTPUT>
            <IMG SRC="http://assets.zuhof.com/#Trim(q_detail4.vc_sku)#a.jpg" BORDER="0" WIDTH="100" HEIGHT=""><BR></CFOUTPUT>
            <B>Open <A HREF="javascript:openAcenet('https://acenet.aceservices.com','win_acenet')">Acenet</A> on the right.</B></TD>
        <TD VALIGN="top"><!--- 
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
             --->
             <CFOUTPUT query="q_detail4">                                                   
                <TABLE>
                    <TR><TD style="font-size:23px;" class="skuDEsc">#vc_sku#</TD>
                        <TD style="font-size:17px;" class="skuDEsc">#Replace("#vc_shortDesc#", '""',  "&quot;",  "all")#&nbsp;&nbsp;&nbsp;</TD></TR></TABLE>                 
                   
                <TABLE class="detail4Table" border=1>  
                    <TR><TD>eachCost</TD>       <TD>#cleanFormat(sm_eachCost)#</TD>         <TD CLASS="qtys">rsc-F</TD>                  <TD CLASS="qtys">#rscFqty#</TD></TR>          
                    <TR><TD>aceRetail</TD>      <TD>#cleanFormat(sm_aceRetail)#</TD>        <TD CLASS="qtys">rsc-X</TD>                  <TD CLASS="qtys">#rscXqty#</TD></TR>          
                    <TR><TD>level1</TD>         <TD>#cleanFormat(sm_level1)#</TD>           <TD>lastPurchaseDate</TD>       <TD>#ch_lastPurchaseDate#</TD></TR>          
                    <TR><TD>level2</TD>         <TD>#cleanFormat(sm_level2)#</TD>           <TD>expectedArrivalDate</TD>    <TD>#ch_expectedArrivalDate#</TD></TR>          
                    <TR><TD>ahCom</TD>          <TD>#cleanFormat(sm_ahCom)#</TD>            <TD>l x w x h</TD>              <TD class="rightPad">#dc_length# x #dc_width# x #dc_height#</TD></TR>          
                    <TR><TD>articleStatus</TD>  <TD>#ch_articleStatus#</TD>                 <TD>cubic</TD>                  <TD>#dc_cubic#</TD></TR> 
                    <TR><TD>om</TD>             <TD>#si_om#</TD>                            <TD>weight</TD>                 <TD>#dc_weight#</TD></TR>            
                    <TR><TD>retailUnits</TD>    <TD>#si_retailUnits#</TD>                   <TD>velocity</TD>               <TD>#ch_velocity#</TD></TR>                 
                    <TR><TD>GTIN</TD>           <TD class="rightPad">#vc_GTIN#</TD>         <TD>countryOfOrigin</TD>        <TD>#ch_countryOfOrigin#</TD></TR>             
                </TABLE>
                <!--- 
                vc_vendorNumber
                vc_priceStrategy
                ch_commGroup
                ch_merchClass
                ch_prodGroup
                vc_prodDefinition
                ch_discoveryItem
                 --->
             </CFOUTPUT>
            <CFIF q_detail4.RecordCount EQ 0>   
                <DIV style="font-weight:bold;color:yellow;font-size:15px"><CFOUTPUT>"#thisSKU#"</CFOUTPUT> NOT FOUND IN CURRENT DATABASE!; <BR>
                     goto acenet for replacement.  (<A HREF="admin_item_WOF_top.cfm" style="font-weight:bold;color:yellow">go back</A>)
                     <BR>
                     <span  style="font-weight:normal;color:white">please remove/update bin tag</span>
                 </DIV>             
                <CFOUTPUT query="q_detail">
                    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
                        <TR>
                            <TD ALIGN="center" COLSPAN="4">
                                <SPAN STYLE="FONT: bold 22pt 'Times New Roman'; HEIGHT: 24pt">#stk_num#</SPAN>
                                <CFIF message2 NEQ "">
                                    <BR><SPAN STYLE="color:red;">#message2#</SPAN>
                                </CFIF></TD>
                        </TR>
                        <TR>
                            <TD CLASS="detailNotUsed">RSC Qty</TD>
                            <TD CLASS="detailNotUsedData">&nbsp;</TD>
                            <!--- costYesHC is displayed, not costNoHC (each_cost) --->
                            <CFSET costYesHC = each_cost * 1.1>
                            <CFSET OMcost = costYesHC * dom_qty>
                            <TD ID="eachCost" CLASS="detailUsed" ONCLICK="checkOff(this);eachCost = true;">Each Cost</TD>
                            <TD>#Trim(cleanFormat(costYesHC))#</TD>
                        </TR>
                        <TR>
                            <TD ID="om" CLASS="detailUsed" ONCLICK="checkOff(this);om = true;">Order Mult</TD>
                            <TD>#Trim(dom_qty)#</TD>
                            <TD CLASS="detailNotUsed">OMcost</TD>
                            <TD>#cleanFormat(OMcost)#</TD>
                        </TR>
                        <TR>
                            <TD CLASS="detailNotUsed">Retail Units</TD>
                            <TD>&nbsp;</TD>
                            <TD CLASS="detailNotUsed">Ace Retail</TD>
                            <TD>&nbsp;</TD>
                        </TR>
                        <TR>
                            <TD ID="uom" CLASS="detailUsed" ONCLICK="checkOff(this);uom = true;">UOM</TD>
                            <TD>#Trim(q_detail.uom_text)#&nbsp;</TD>
                            <TD CLASS="detailNotUsed">Level 1</TD>
                            <TD>&nbsp;</TD>
                        </TR>
                        <TR>
                            <TD CLASS="detailNotUsed">Status</TD>
                            <TD CLASS="detailNotUsedData">?</TD><!---
                        <CFIF Right(q_detail.ace_retail,1) EQ "9"> --->
                            <TD ID="level2" CLASS="detailUsed" ONCLICK="checkOff(this);level2 = true;">Level 2</TD>
                            <TD>#Trim(cleanFormat(q_detail.ace_retail))#&nbsp;</TD>
                       <!---  <CFELSE>
                            <TD ID="level2" CLASS="detailUsed" ONCLICK="checkOff(this);level2 = true;">Level 2</TD>
                            <TD><INPUT TYPE="Text" NAME="text_aceRetail" VALUE="#Trim(cleanFormat(q_detail.ace_retail))#" CLASS="detailUsedData" ONCLICK="this.select();alert('this is a custom-made price--do not lower it')" ONFOCUS="checkOffID('level2');level2 = true;" STYLE="color:blue" READONLY>&nbsp;</TD>
                        </CFIF> --->
                        </TR>
                        <TR>
                             <TD ID="mfg" CLASS="detailUsed" ONCLICK="checkOff(this);mfg = true;">MFG ##</TD>
                             <TD>#Trim(q_detail.mfr_num)#</TD>
                             <TD CLASS="detailNotUsed">Your Retail&nbsp;&nbsp;&nbsp;</TD>
                            <TD>&nbsp;</TD>
                        </TR>
                        <TR>
                            <TD CLASS="detailNotUsed">RSC Fill</TD>
                            <TD>&nbsp;</TD>
                            <TD ALIGN="center" CLASS="detailNotUsed" COLSPAN="2">MSDS</TD>
                        </TR>
                        <TR>
                            <TD CLASS="detailNotUsed" STYLE="font-weight:normal">AVAIL CORP INV</TD>
                            <TD CLASS="detailNotUsedData">?</TD>
                            <TD CLASS="detailNotUsed">Ship UPS</TD>
                            <TD CLASS="detailNotUsedData">?</TD>
                        </TR>
                    </TABLE>
                </CFOUTPUT>                
            </CFIF>


                    <SCRIPT>
                        function validateOM(){
                           // if(document.getElementById('id_text_qty').value){
                           //     alert('asdf');
                          //      return false;
                          //  }else{
                                document.getElementById('id_text_sku').focus();
                                document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';
                                document.getElementById('id_text_qty').style.backgroundColor = 'white';
                                return true;
                            //}
                        }
                    </SCRIPT>

            <CFIF q_detail4.RecordCount GT 0>
                <CFOUTPUT query="q_detail4">
                    <FORM METHOD="post" ACTION="admin_item_WOF_top.cfm?submittedSKU">
                        SKU:<INPUT TYPE="text" NAME="text_aceNumber" ID="id_text_sku" MAXLENGTH="7" STYLE="width:75;font-size:10px;font-family:verdana">
                        <INPUT TYPE="Submit" VALUE="look up">
                    </FORM>
                    <FORM METHOD="post" ACTION="admin_item_WOF_bottom.cfm" NAME="form_add" TARGET="frame_bottom" ONSUBMIT="return validateOM()">
                        Qty:<INPUT TYPE="text" NAME="text_qty" ID="id_text_qty" VALUE="#Trim(si_om)#"
                        STYLE="width:40;font-size:10px;font-family:verdana" ONCLICK="this.select()" MAXLENGTH="3">
                        <CFSET this_OMcost = sm_eachCost * si_om>
                        <INPUT TYPE="Hidden" NAME="hidden_this_OMcost_add"  VALUE="#this_OMcost#">
                        <INPUT TYPE="Hidden" NAME="hidden_sku_add"          VALUE="#Trim(vc_sku)#">
                        <INPUT TYPE="Hidden" NAME="hidden_OM_add"           VALUE="#Trim(si_om)#">
                        <INPUT TYPE="Hidden" NAME="hidden_desc_add"         VALUE="#Replace("#vc_shortDesc#", '""',  '&quot;',  "all")#">
                        <INPUT TYPE="Hidden" NAME="hidden_eachCost_add"     VALUE="#Trim(sm_eachCost)#">
                        <INPUT TYPE="Hidden" NAME="hidden_aceRetail_add"    VALUE="#Trim(sm_aceRetail)#">

                        <INPUT TYPE="Submit" VALUE="add" 
                            ONCLICK="document.getElementById('id_text_sku').focus();
                                     document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';
                                     document.getElementById('id_text_qty').style.backgroundColor = 'white'">
                    </FORM>

                </CFOUTPUT>
            <CFELSE><!--- can't add it if it's not in tb_detail4!
                <CFOUTPUT>
                    <FORM  METHOD="post" ACTION="admin_item_WOF_top.cfm">
                        SKU:<INPUT TYPE="text" NAME="text_aceNumber" ID="id_text_sku" MAXLENGTH="7" STYLE="width:75;font-size:10px;font-family:verdana">
                        <INPUT TYPE="Submit" VALUE="look up">
                    </FORM>
                    <FORM METHOD="post" ACTION="admin_item_WOF_bottom.cfm" NAME="form_add" TARGET="frame_bottom" ONSUBMIT="return validateOM()">
                        Qty:<INPUT TYPE="text" NAME="text_qty" ID="id_text_qty" VALUE="#Trim(dom_qty)#"
                        STYLE="width:40;font-size:10px;font-family:verdana" ONCLICK="this.select()" MAXLENGTH="3">
                        <CFSET each_cost_hc = q_detail.each_cost + q_detail.each_cost * .10>
                        <CFSET OMcost = each_cost_hc * q_detail.dom_qty>
                        <INPUT TYPE="Hidden" NAME="hidden_OMcost_add" VALUE="#OMcost#">
                        <INPUT TYPE="Hidden" NAME="hidden_sku_add" VALUE="#Trim(stk_num)#">
                        <INPUT TYPE="Hidden" NAME="hidden_OM_add" VALUE="#Trim(dom_qty)#">
                        <INPUT TYPE="Hidden" NAME="hidden_desc_add" VALUE="#HTMLEditFormat(description)#">
                        <INPUT TYPE="Submit" VALUE="add" ONCLICK="document.getElementById('id_text_sku').focus();document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';document.getElementById('id_text_qty').style.backgroundColor = 'white'">
                    </FORM>
                </CFOUTPUT> --->
            </CFIF>   



            </TD>
        </TR>
    </TABLE>
</BODY>