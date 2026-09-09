<!--- ==========================================================================

Template:           admin_item_WOF_top.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:

Description:        look up sku
                    send sku, qty to form in admin_item_WOF_bottom

Notes:

=========================================================================== --->
<!---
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


<CFINCLUDE TEMPLATE="udf_fixPrice_minUnits.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
<CFINCLUDE TEMPLATE="opa/nextTuesday.inc">

<TITLE>WOF top</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet.css" type="text/css">
<STYLE>
    BODY,TD{font-family:tahoma,arial;font-size:11px;padding-left:5;padding-right:5}
    TD{white-space: nowrap}
    .t5_details_header{color:navy}
    INPUT{font-family:tahoma,arial;font-size:11px;}
    .detail4Table{
        border-collapse: collapse;
        border-width: 1
        }
    .skuDEsc{font-weight: bold;font-family: verdana;font-size:17px}
    .rightPad{padding-right:15px;}
    .hide{border:0px}
</STYLE><!--- 
███████  ██████ ██████  ██ ██████  ████████ 
██      ██      ██   ██ ██ ██   ██    ██    
███████ ██      ██████  ██ ██████     ██    
     ██ ██      ██   ██ ██ ██         ██    
███████  ██████ ██   ██ ██ ██         ██     --->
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
<script>
    document.addEventListener("DOMContentLoaded", function () {
    const trigger = document.getElementById("open-both");
    if (!trigger) return;

    trigger.addEventListener("click", function (e) {
        e.preventDefault();
        const sku = this.dataset.sku;
        if (!sku) {
        console.warn("SKU missing on trigger link");
        return;
        }

        // Popup dimension and general options
        const width = 1200;
        const height = 1500;
        const topOffset = 0; // top of current window

        // Anchor to the current browser window's screen position (works better on multi-monitor)
        const anchorX = (typeof window.screenX !== "undefined") ? window.screenX : (window.screenLeft || 0);
        const anchorY = (typeof window.screenY !== "undefined") ? window.screenY : (window.screenTop || 0);

        // Build URLs
        const href1 = `https:\/\/acenet.aceservices.com/item-detail-direct-sku?SKU=${encodeURIComponent(sku)}`;
        const href2 = `https:\/\/acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22${sku}%22%7D`;

        // Helper to open or update a popup of a given type
        const popupState = {}; // persists across this single click only — add globally if you want longer-lived state

        function openOrUpdatePopup(linkType, href) {
        const windowName = "newwindow_" + linkType; // distinct names: newwindow_link1, newwindow_link2

        // Decide left/top relative to the anchor (left for link1, right for link2)
        let left;
        if (linkType === "link2") {
            // place on the right edge of the current window/monitor
            const currentWindowWidth = window.outerWidth || document.documentElement.clientWidth || 1024;
            left = anchorX + Math.max(0, currentWindowWidth - width);
        } else {
            // place on the left edge of the current window/monitor
            left = anchorX;
        }
        let top = anchorY + topOffset;

        // Clamp to virtual screen bounds (best-effort)
        const virtualScreenWidth = (screen && typeof screen.availWidth === "number") ? screen.availWidth : (screen.width || 0);
        if (virtualScreenWidth && left + width > virtualScreenWidth) {
            left = Math.max(0, virtualScreenWidth - width);
        }

        const features = `left=${Math.round(left)},top=${Math.round(top)},width=${width},height=${height},status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes`;

        console.log("Opening/updating", windowName, "href:", href, "features:", features);

        // Try to reuse existing popup reference if still present
        let popup = popupState[windowName]?.window;
        if (popup && !popup.closed) {
            try {
            if (popup.location && popup.location.href !== href) {
                popup.location.href = href;
                console.log("Updated existing popup", windowName);
            } else {
                console.log("Reusing existing popup (no URL change)", windowName);
            }
            popup.focus();
            // store sku if desired: popupState[windowName].sku = sku;
            return popup;
            } catch (err) {
            // cross-origin access to popup.location may throw; fall back to opening a new one
            console.warn("Couldn't access existing popup (cross-origin?), opening new:", err);
            }
        }

        // Open a new popup (may be blocked by popup blocker)
        popup = window.open(href, windowName, features);
        console.log("popup returned:", popup);
        if (popup) {
            try { popup.focus(); } catch (err) { /* ignore focus errors */ }
            popupState[windowName] = { window: popup };
        } else {
            // *** FALLBACK: open normal window/tab ***
            window.open(href, "_blank");  // behaves like target="_blank"
            console.warn("Popup blocked (returned null). Falling back to regular window/tab…", href);
        }

        return popup;
        }

        // Open both (left first then right — order is arbitrary)
        openOrUpdatePopup("link1", href1);
        openOrUpdatePopup("link2", href2);
    });
    });
</script>
</HEAD>
<CFIF IsDefined("URL.submittedSKU")>
    <BODY ONLOAD="document.getElementById('id_text_qty').select();document.getElementById('id_text_qty').style.backgroundColor = 'ffffc0';"><!--- 
<CFELSE>
    <BODY ONLOAD="document.getElementById('id_text_sku').select();"> --->
</CFIF>

<!--- MAIN SKU LOOKUP---------------------------------------------------------------------------------------------  --->
<CFQUERY name="q_detail4" datasource="#application.bhs_inventory1#">
    SELECT 
        *
    FROM tb_detail4
    WHERE vc_sku = '#thisSKU#'
    AND ch_rsc = 'FL02'
</CFQUERY>
<!--- if no plant city, then loxley --->
<CFIF q_detail4.RecordCount EQ 0>
    <CFQUERY name="q_detail4" datasource="#application.bhs_inventory1#">
        SELECT 
            *
        FROM tb_detail4
        WHERE vc_sku = '#thisSKU#'
        AND ch_rsc = 'AL02'
    </CFQUERY>
</CFIF>    
<!--- if no loxley, then anywhere --->
<CFIF q_detail4.RecordCount EQ 0>
    <CFQUERY name="q_detail4" datasource="#application.bhs_inventory1#">
        SELECT 
            *
        FROM tb_detail4
        WHERE vc_sku = '#thisSKU#'
    </CFQUERY>
</CFIF>    

<!--- NOT FOUND, show old info------------------------------------------------------------------------------ ---><!--- 
███    ██  ██████  ████████     ███████  ██████  ██    ██ ███    ██ ██████  
████   ██ ██    ██    ██        ██      ██    ██ ██    ██ ████   ██ ██   ██ 
██ ██  ██ ██    ██    ██        █████   ██    ██ ██    ██ ██ ██  ██ ██   ██ 
██  ██ ██ ██    ██    ██        ██      ██    ██ ██    ██ ██  ██ ██ ██   ██ 
██   ████  ██████     ██        ██       ██████   ██████  ██   ████ ██████   --->
<CFIF q_detail4.RecordCount EQ 0>   
    <DIV><!---  style="font-weight:bold;font-size:15px;padding:20px" --->

        <TABLE BORDER="0" WIDTH="500">
            <TR>
                <TD style=padding-right:25px>
                    <CFOUTPUT>
                        <!--- see original code below --->
                        <cfset sku = Trim(thisSKU)>
                        <cfset basePath = "https://cdn-itemimages.aceservices.com/#Left(sku,2)#/#Mid(sku,3,2)#/">
                        <cfset primary  = "#basePath##sku#_A.eps_High.jpg">
                        <cfset fallback = "#basePath##sku#_LA.eps_High.jpg">
                        <img src="#primary#" 
                            width="100" 
                            alt="Item Image"
                            onerror="this.onerror=null; this.src='#fallback#';">
                        <BR><BR><!--- 
                        <B>Open this SKU in <A 
                            href="https://acenet.aceservices.com/item-detail-direct-sku?SKU=#thisSKU#" 
                            target="_blank">acenet</A> --->
                    </CFOUTPUT>
                </TD>
                <TD style="font-weight:bold;font-size:23px;color:black">
                    <cfif thisSKU NEQ '8888888'>
                        <CFOUTPUT>#thisSKU#</CFOUTPUT>
                    </cfif>
                        <BR><BR><SPAN style="font-weight:bold;font-size:14px;">CANCELED / RESTRICTED / Not Available via Ace RSC</SPAN>
                    <cfif thisSKU NEQ '8888888'>
                        <BR>
                        <BR>
                        <cfoutput>
                            <a href="https://acenet.aceservices.com/item-detail-direct-sku?SKU=#thisSKU#"
                                style="font-weight:bold;font-size:16px;color:purple"
                                target="_blank">see #thisSKU# on acenet</a>
                        </cfoutput>
                        <BR>
                        <BR>
                        <A HREF="admin_item_WOF_top.cfm" style="font-weight:bold;">go back</A>
                    </cfif>
                </TD>
            </TR>
        </TABLE>



            </DIV><!--- this wasn't being used

    <CFQUERY name="q_detail6" datasource="#application.bhs_inventory1#">
        SELECT 
            *
        FROM tb_detail6
        WHERE vc_sku = '#thisSKU#'
    </CFQUERY>
    <CFQUERY name="q_longDesc" datasource="#application.bhs_inventory1#">
        SELECT 
            TOP 1 bullet_text
        FROM tb_longDesc
        WHERE ace_sku = '#thisSKU#'
        ORDER BY sequence_number
    </CFQUERY>
    <CFQUERY name="q_rakTitles" datasource="#application.bhs_inventory1#">
        SELECT vc_title_original
        FROM tb_rakutenTitle
        WHERE vc_sku = '#thisSKU#'
    </CFQUERY>
    <CFQUERY name="q_wof" datasource="#application.bhsOrderInfo1#">
        SELECT TOP 1000
                [vc_desc] AS [desc]
                ,[dt_tuesdayOrder] AS [date]
            FROM [bhs_orderInfo1].[dbo].[tb_opaWOF]
            WHERE vc_sku = '#thisSKU#'

        UNION

            SELECT TOP 1000 
                [vc_desc] AS [desc]
                ,[dt_tuesdayOrder] AS [date]
            FROM [bhs_orderInfo1].[dbo].tb_opaWOF_backup
            WHERE vc_sku = '#thisSKU#'

        ORDER BY [dt_tuesdayOrder] DESC
    </CFQUERY> --->


<!--- FOUND, show table-------------------------------------------------------------------------------------------- --->    
<CFELSE><!--- 
    https://grok.com/c/7df470c8-8d59-4046-9578-3a2e6389740b?rid=913e4514-5189-49da-9aa5-d6615092cf63 --->
    <cfquery name="q_rsc" datasource="#application.bhs_inventory1#" timeout="10">
        SELECT 
            SUM(CASE WHEN ch_rsc = 'AL01' THEN si_rscQty ELSE 0 END) AS rscXqty,
            SUM(CASE WHEN ch_rsc = 'FL02' THEN si_rscQty ELSE 0 END) AS rscYqty
        FROM tb_detail4 
        WHERE vc_sku = <cfqueryparam value="#thisSKU#" cfsqltype="cf_sql_varchar">
        AND ch_rsc IN ('AL01', 'FL02')
    </cfquery>
    <cfset rscXqty = q_rsc.rscXqty>
    <cfset rscYqty = q_rsc.rscYqty>

    <cfoutput query="q_detail4">
        <cfscript>

            // if this even needed anymore?
            if(si_rscQty == ''){
                si_rscQty = 0;
                // writeOutput('si_rscQty was empty string');
            }

            if(ch_rsc == 'FL01'){
                rscFqty = si_rscQty;
                // writeOutput('rscFqty' & rscFqty & '<BR>');
            }else if(ch_rsc == 'AL01'){
                rscXqty = si_rscQty;
                // writeOutput('rscXqty' & rscXqty & '<BR>');
            }else if(ch_rsc == 'FL02'){
                rscYqty = si_rscQty;
                // writeOutput('rscYqty' & rscYqty & '<BR>');
            }else{
                // writeDump(ch_rsc);
            }
        </cfscript>
    </cfoutput>
<!--- 
    <CFIF val(rscXqty) + val(rscYqty) EQ 0> --->
    <CFIF                val(rscYqty) EQ 0>
        <SCRIPT>
            $(function(){
                // $('body').css('background-color', 'blue');
                $('.qtys').css('background-color', 'yellow');
                $('.qtys').css('font-weight', 'bold');
            });
        </SCRIPT>
    </CFIF>    
    
    <CFINCLUDE template="/opa/wof2/menu.inc">
    <TABLE BORDER="0" WIDTH="500">
        <TR>
            <!--- image column ------------------------------------------------------------------------------------------- ---><!--- 
██    ██ ███    ██ ██████  ███████ ██████      ██ ███    ███  █████   ██████  ███████ 
██    ██ ████   ██ ██   ██ ██      ██   ██     ██ ████  ████ ██   ██ ██       ██      
██    ██ ██ ██  ██ ██   ██ █████   ██████      ██ ██ ████ ██ ███████ ██   ███ █████   
██    ██ ██  ██ ██ ██   ██ ██      ██   ██     ██ ██  ██  ██ ██   ██ ██    ██ ██      
 ██████  ██   ████ ██████  ███████ ██   ██     ██ ██      ██ ██   ██  ██████  ███████  --->
            <TD VALIGN="top" WIDTH="280">
                <br />
<!--- 
first choice
                    <IMG src="https://cdn-itemimages.aceservices.com/#Left(q_detail4.vc_sku,2)#/#Mid(q_detail4.vc_sku,3,2)#/#Trim(q_detail4.vc_sku)#_A.eps_High.jpg" width="100">
second choice
                    <IMG src="https://cdn-itemimages.aceservices.com/#Left(q_detail4.vc_sku,2)#/#Mid(q_detail4.vc_sku,3,2)#/#Trim(q_detail4.vc_sku)#_LA.eps_High.jpg" width="100">
 --->
                <!--- https://grok.com/c/7df470c8-8d59-4046-9578-3a2e6389740b?rid=7d93e4eb-804b-4f8e-b4c1-de6eec5cfb16 --->
                <cfset sku = Trim(q_detail4.vc_sku)>
                <cfset basePath = "https://cdn-itemimages.aceservices.com/#Left(sku,2)#/#Mid(sku,3,2)#/">
                <cfset primary  = "#basePath##sku#_A.eps_High.jpg">
                <cfset fallback = "#basePath##sku#_LA.eps_High.jpg">
                <cfoutput>
                    <img src="#primary#" 
                        width="100" 
                        alt="Item Image"
                        onerror="this.onerror=null; this.src='#fallback#';">
                </cfoutput>
                <CFOUTPUT>
                    <BR><BR>
                    <B>Open this SKU in <A 
                        href="https://acenet.aceservices.com/item-detail-direct-sku?SKU=#thisSKU#" 
                        target="_blank">acenet</A>
                </CFOUTPUT>
            </TD>

            <!--- detail table  column ------------------------------------------------------------------------------------ --->
            <TD VALIGN="top">
                <CFOUTPUT query="q_detail4" maxrows="1">                                                   
                    <TABLE>
                        <TR><TD style="font-size:23px;" class="skuDEsc">#vc_sku#</TD>
                            <TD style="font-size:17px;" class="skuDEsc">#Replace("#vc_shortDesc#", '""',  "&quot;",  "all")#&nbsp;&nbsp;&nbsp;</TD></TR></TABLE>   
                    <cfflush> 
                    <TABLE class="detail4Table">  <!--- 
                        <TR><TD CLASS="hide"></TD>                                                <TD style="border: 1px" CLASS="hide"></TD>                                              <TD style="border: 1px solid black" CLASS="qtys">rsc-Y</TD>     <TD style="border: 1px solid black" CLASS="qtys">#rscYqty#</TD></TR>   --->  
                        <TR><TD style="border: 1px solid black;">eachCost</TD>                    <TD style="border: 1px solid black">#cleanFormat(sm_eachCost)#</TD>                     <TD style="border: 1px solid black" CLASS="qtys">rsc-Y</TD>     <TD style="border: 1px solid black" CLASS="qtys">#rscYqty#</TD></TR>          
                        <TR><TD style="border: 1px solid black">aceRetail</TD>                    <TD style="border: 1px solid black">#cleanFormat(sm_aceRetail)#</TD>                    <TD style="border: 1px solid black" CLASS="qtys">rsc-X</TD>     <TD style="border: 1px solid black" CLASS="qtys">#rscXqty#</TD></TR>          
                        <TR><TD style="border: 1px solid black">level1</TD>                       <TD style="border: 1px solid black">#cleanFormat(sm_level1)#</TD>                       <TD style="border: 1px solid black">lastPurchaseDate</TD>       <TD style="border: 1px solid black">#ch_lastPurchaseDate#</TD></TR>          
                        <TR><TD style="border: 1px solid black;background-color:##FDF2D3">level2</TD><TD style="border: 1px solid black;background-color:##FDF2D3">#cleanFormat(sm_level2)#</TD><TD style="border: 1px solid black">expectedArrivalDate</TD>    <TD style="border: 1px solid black">#ch_expectedArrivalDate#</TD></TR>          
                        <TR><TD style="border: 1px solid black">ahCom</TD>                        <TD style="border: 1px solid black">#cleanFormat(sm_ahCom)#</TD>                        <TD style="border: 1px solid black">l x w x h</TD>              <TD style="border: 1px solid black" class="rightPad">#dc_length# x #dc_width# x #dc_height#</TD></TR>          
                        <cfscript>thisArticleStatus=listFind("T",ch_articleStatus)?"TEMP UNAVAILABLE":listFind("9,C",ch_articleStatus)?"CANCELED":ch_articleStatus;</cfscript>
                        <cfscript>thisBGcolor       = (listFind("9,C,T", ch_articleStatus)) ? "yellow  " : "white";         </cfscript>
                        <TR><TD style="border: 1px solid black">articleStatus</TD>                <TD style="border: 1px solid black" bgcolor="#thisBGcolor#">#thisArticleStatus#</TD>    <TD style="border: 1px solid black">cubic</TD>                  <TD style="border: 1px solid black">#dc_cubic#</TD></TR> 
                        <TR><TD style="border: 1px solid black">om</TD>                           <TD style="border: 1px solid black">#si_om#</TD>                                        <TD style="border: 1px solid black">weight</TD>                 <TD style="border: 1px solid black">#dc_weight#</TD></TR>            
                        <TR><TD style="border: 1px solid black">retailUnits</TD>                  <TD style="border: 1px solid black">#si_retailUnits#</TD>                               <TD style="border: 1px solid black">velocity</TD>               <TD style="border: 1px solid black">#ch_velocity#</TD></TR>                 
                        <TR><TD style="border: 1px solid black">GTIN</TD>                         <TD style="border: 1px solid black" class="rightPad">#vc_GTIN#</TD>                     <TD style="border: 1px solid black">countryOfOrigin</TD>        <TD style="border: 1px solid black">#ch_countryOfOrigin#</TD></TR>             
                    </TABLE>
                </CFOUTPUT>


                <!--- forms -----------------------------------------------------------------------------------------------  --->
                <SCRIPT>
                    function validateOM(){
                            document.getElementById('id_text_sku').focus();
                            document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';
                            document.getElementById('id_text_qty').style.backgroundColor = 'white';
                            return true;
                    }
                </SCRIPT>
                <CFIF q_detail4.RecordCount GT 0>
                    <CFOUTPUT query="q_detail4" maxrows="1">
                        <DIV style="padding-top:8px">
                        <FORM METHOD="post" ACTION="admin_item_WOF_top.cfm?submittedSKU" style="display: inline">
                            SKU:<INPUT TYPE="text" NAME="text_aceNumber" ID="id_text_sku" MAXLENGTH="7" STYLE="width:75;font-size:10px;font-family:verdana">
                            <INPUT TYPE="Submit" VALUE="look up">
                        </FORM>
                        <DIV style="padding-top:8px">
                        <!--- send asfd, asfd to admin_item_WOF_bottom.cfm to INSERT/UPDATE in tb_opaWOF --->
                        <FORM METHOD="post" ACTION="admin_item_WOF_bottom.cfm" NAME="form_add" TARGET="frame_bottom" ONSUBMIT="return validateOM()" style="display: inline">
                            Qty:<INPUT TYPE="text" NAME="text_qty" ID="id_text_qty" VALUE="#Trim(si_om)#"
                            STYLE="width:40;font-size:10px;font-family:verdana" ONCLICK="this.select()" MAXLENGTH="3">
                            <CFSET this_OMcost = sm_eachCost * si_om>
                            <INPUT TYPE="Hidden" NAME="hidden_this_OMcost_add"  VALUE="#this_OMcost#">
                            <INPUT TYPE="Hidden" NAME="hidden_sku_add"          VALUE="#Trim(vc_sku)#">
                            <INPUT TYPE="Hidden" NAME="hidden_OM_add"           VALUE="#Trim(si_om)#">
                            <INPUT TYPE="Hidden" NAME="hidden_desc_add"         VALUE="#Replace("#vc_shortDesc#", '""',  '&quot;',  "all")#">
                            <INPUT TYPE="Hidden" NAME="hidden_eachCost_add"     VALUE="#Trim(sm_eachCost)#">
                            <!--- ------------------------------------------------------------------
                            5/30/19 4:32A Thursday
                            only had to change from ace retail to level1 here and in table column 
                            header-->no...also when scanned 
                            9/10/23 6:10A Sunday
                            now it's level2-------------------------------------------------------->
                            <INPUT TYPE="Hidden" NAME="hidden_aceRetail_add"    VALUE="#Trim(sm_level2)#">

                            <INPUT TYPE="Submit" VALUE="add" 
                                ONCLICK="document.getElementById('id_text_sku').focus();
                                         document.getElementById('id_text_sku').style.backgroundColor = 'ffffc0';
                                         document.getElementById('id_text_qty').style.backgroundColor = 'white'">
                        </FORM>

                    </CFOUTPUT>
                <CFELSE>
                    <!--- can't add it if it's not in tb_detail4! --->
                </CFIF>  

            </TD>
        </TR>
    </TABLE>
</CFIF>
</BODY>