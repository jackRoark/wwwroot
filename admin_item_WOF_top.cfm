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


<CFINCLUDE TEMPLATE="udf_fixPrice_minUnits.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_listLeft.inc">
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
    .hide{border:0px}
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
    <DIV style="font-weight:bold;font-size:15px">
        <cfif thisSKU NEQ '8888888'>
            <CFOUTPUT>"#thisSKU#"</CFOUTPUT>
        </cfif>
        NOT FOUND in current database.
        (<A HREF="admin_item_WOF_top.cfm" style="font-weight:bold;">go back</A>)  
        <BR>
        <BR>
        <A href="https://acenet.aceservices.com/item-detail-direct-sku?SKU=<CFOUTPUT>#thisSKU#</CFOUTPUT>" target="_blank" style="font-weight:bold;font-size:15px">check <CFOUTPUT>#thisSKU#</CFOUTPUT>on acenet</A>

        <A HREF="https://acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22<CFOUTPUT>#thisSKU#</CFOUTPUT>%22%7D" 
        target="_blank">acenet</A>


                <CFSCRIPT>/* 
                    this_sku  = "8888888"; */
                    thisOnclick = "window.open(this.href, 'newwindow', 'left=10, top=20, width=400, height=300'); return false;";

                    this_desc = "<A HREF=https://acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22" & 
                                q_detail4.vc_sku & 
                                "%22%7D target=_blank &
                                thisOnclick>acenet</A>";

                    thisHREF = "https://acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22" & 
                                q_detail4.vc_sku & 
                                "%22%7D";

                    this_desc = "<A HREF=" & 
                                thisHREF &
                                thisOnclick;

                </CFSCRIPT>

+                   <A 
                        href="https://acenet.aceservices.com/item-detail-direct-sku?SKU=<CFOUTPUT>#thisSKU#</CFOUTPUT>" 
                        target="_blank" 
                        style="font-weight:bold;font-size:15px">go see what <CFOUTPUT>acenet</CFOUTPUT> says about #thisSKU#</A>
     </DIV>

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
    </CFQUERY>


<!--- FOUND, show table-------------------------------------------------------------------------------------------- --->    
<CFELSE>
    <cfscript>
        rscXqty= 0;
        rscYqty= 0;
    </cfscript>
    <CFQUERY name="q_rscX" datasource="#application.bhs_inventory1#">
        SELECT si_rscQty from tb_detail4 WHERE ch_rsc = 'AL01' AND vc_sku = '#thisSKU#'
    </CFQUERY>
    <CFIF q_rscX.si_rscQty NEQ ''>
        <CFSET rscXqty = q_rscX.si_rscQty>
    </CFIF>    
    <CFQUERY name="q_rscY" datasource="#application.bhs_inventory1#">
        SELECT si_rscQty from tb_detail4 WHERE ch_rsc = 'FL02' AND vc_sku = '#thisSKU#'
    </CFQUERY>
    <CFIF q_rscY.si_rscQty NEQ ''>
        <CFSET q_rscY = q_rscY.si_rscQty>
    </CFIF>    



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

    <CFIF rscXqty + rscYqty EQ 0>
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
                <CFOUTPUT>
                    <IMG src="https://images.aceservices.com/#Left(q_detail4.vc_sku,2)#/#Mid(q_detail4.vc_sku,3,2)#/#Trim(q_detail4.vc_sku)#_A.eps_High.jpg" width="100"><BR><BR>

                    <CFSCRIPT>

                        thisHREF = "https://acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22" & 
                                    q_detail4.vc_sku & 
                                    "%22%7D";

                        thisOnclick = "window.open(this.href, 'newwindow', 'left=10, top=20, width=400, height=300'); return false;";

                        thisAtag = "<A HREF=https://acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22" & 
                                    q_detail4.vc_sku & 
                                    "%22%7D target=_blank &
                                    thisOnclick>acenet</A>";

                        // this_desc2 = "<A HREF=" & 
                        //             thisHREF &
                        //             thisOnclick;

                        thisLink = 2;

                    </CFSCRIPT><!--- 
+                   <A 
                        href="https://acenet.aceservices.com/item-detail-direct-sku?SKU=<CFOUTPUT>#thisSKU#</CFOUTPUT>" 
                        target="_blank" 
                        style="font-weight:bold;font-size:15px">go see what <CFOUTPUT>acenet</CFOUTPUT> says about #thisSKU#</A> --->
                    <B>Open this SKU in #thisAtag#.</B>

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
                        <TR><TD style="border: 1px solid black">articleStatus</TD>                <TD style="border: 1px solid black">#ch_articleStatus#</TD>                             <TD style="border: 1px solid black">cubic</TD>                  <TD style="border: 1px solid black">#dc_cubic#</TD></TR> 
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