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
.
                <cfflush> 
<CFPARAM NAME="thisSKU" DEFAULT="30272">
<CFPARAM NAME="message" DEFAULT="">
<CFPARAM NAME="message2" DEFAULT="">


<CFIF IsDefined("FORM.text_aceNumber")>
    <CFSET thisSKU = FORM.text_aceNumber>
<CFELSEIF IsDefined("URL.lookup")>
    <CFSET thisSKU = URL.lookup>
<CFELSE>
    <CFSET thisSKU = 1000000>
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
</CFIF><!--- 
MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  
MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  
MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -  MAIN SKU LOOKUP  -   ---><!--- 
<CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
    SELECT TOP 1 *
    FROM tb_detail
    WHERE stk_num = '#thisSKU#'
</CFQUERY> --->
<!--- tb_detail4 details --->
<CFQUERY name="q_detail4" datasource="#application.bhs_inventory1#">
    SELECT TOP 3 
        *
    FROM tb_detail4
    WHERE vc_sku = '#thisSKU#'
    AND (
        ch_rsc = 'FL01' OR
        ch_rsc = 'AL01' OR
        ch_rsc = 'FL02')
</CFQUERY>

<!--- if this even needed anymore? --->
<cfoutput query="q_detail4">
    <cfscript>
        if(si_rscQty == ''){
            si_rscQty = 0;
            writeOutput('si_rscQty was empty string');
        }

        if(ch_rsc == 'FL01'){
            rscFqty = si_rscQty;
            writeOutput('rscFqty' & rscFqty & '<BR>');
        }else if(ch_rsc == 'AL01'){
            rscXqty = si_rscQty;
            writeOutput('rscXqty' & rscXqty & '<BR>');
        }else if(ch_rsc == 'FL02'){
            rscYqty = si_rscQty;
            writeOutput('rscYqty' & rscYqty & '<BR>');
        }else{
            writeDump(ch_rsc);
        }
    </cfscript>
</cfoutput>

<CFIF rscFqty + rscXqty + rscyqty EQ 0>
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
        <TD VALIGN="top" WIDTH="280"><!--- 
            image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__
            image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__
            image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__image table _)_)_)__
             --->
            <br />
            <CFOUTPUT>
                <IMG src="https://images.aceservices.com/#Left(q_detail4.vc_sku,2)#/#Mid(q_detail4.vc_sku,3,2)#/#Trim(q_detail4.vc_sku)#_A.eps_High.jpg" width="100"><BR><BR><!--- 
                <IMG SRC="http://assets.zuhof.com/#Trim(q_detail4.vc_sku)#a.jpg" BORDER="0" WIDTH="100" HEIGHT=""><BR> --->
            </CFOUTPUT>
            <B>Open <A HREF="javascript:openAcenet('https://acenet.aceservices.com','win_acenet')">Acenet</A> on the right.</B></TD>
        <TD VALIGN="top"><!--- 
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
            NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++NEW DETAILS TABLE INSERTED HERE +++++++++
             --->
             <CFOUTPUT>                                                   
                <TABLE>
                    <TR><TD style="font-size:23px;" class="skuDEsc">#q_detail4.vc_sku#</TD>
                        <TD style="font-size:17px;" class="skuDEsc">#Replace("#q_detail4.vc_shortDesc#", '""',  "&quot;",  "all")#&nbsp;&nbsp;&nbsp;</TD></TR></TABLE>
                <TABLE class="detail4Table">  
                    <TR><TD CLASS="hide"></TD>                                  <TD style="border: 1px" CLASS="hide"></TD>                                  <TD style="border: 1px solid black" CLASS="qtys">rsc-Y</TD>     <TD style="border: 1px solid black" CLASS="qtys">#rscYqty#</TD></TR>    
                    <TR><TD style="border: 1px solid black">eachCost</TD>       <TD style="border: 1px solid black">#cleanFormat(q_detail4.sm_eachCost)#</TD>         <TD style="border: 1px solid black" CLASS="qtys">rsc-F</TD>     <TD style="border: 1px solid black" CLASS="qtys">#rscFqty#</TD></TR>          
                    <TR><TD style="border: 1px solid black">aceRetail</TD>      <TD style="border: 1px solid black">#cleanFormat(q_detail4.sm_aceRetail)#</TD>        <TD style="border: 1px solid black" CLASS="qtys">rsc-X</TD>     <TD style="border: 1px solid black" CLASS="qtys">#rscXqty#</TD></TR>          
                    <TR><TD style="border: 1px solid black">level1</TD>         <TD style="border: 1px solid black">#cleanFormat(q_detail4.sm_level1)#</TD>           <TD style="border: 1px solid black">lastPurchaseDate</TD>       <TD style="border: 1px solid black">#q_detail4.ch_lastPurchaseDate#</TD></TR>          
                    <TR><TD style="border: 1px solid black">level2</TD>         <TD style="border: 1px solid black">#cleanFormat(q_detail4.sm_level2)#</TD>           <TD style="border: 1px solid black">expectedArrivalDate</TD>    <TD style="border: 1px solid black">#q_detail4.ch_expectedArrivalDate#</TD></TR>          
                    <TR><TD style="border: 1px solid black">ahCom</TD>          <TD style="border: 1px solid black">#cleanFormat(q_detail4.sm_ahCom)#</TD>            <TD style="border: 1px solid black">l x w x h</TD>              <TD style="border: 1px solid black" class="rightPad">#q_detail4.dc_length# x #q_detail4.dc_width# x #q_detail4.dc_height#</TD></TR>          
                    <TR><TD style="border: 1px solid black">articleStatus</TD>  <TD style="border: 1px solid black">#q_detail4.ch_articleStatus#</TD>                 <TD style="border: 1px solid black">cubic</TD>                  <TD style="border: 1px solid black">#q_detail4.dc_cubic#</TD></TR> 
                    <TR><TD style="border: 1px solid black">om</TD>             <TD style="border: 1px solid black">#q_detail4.si_om#</TD>                            <TD style="border: 1px solid black">weight</TD>                 <TD style="border: 1px solid black">#q_detail4.dc_weight#</TD></TR>            
                    <TR><TD style="border: 1px solid black">retailUnits</TD>    <TD style="border: 1px solid black">#q_detail4.si_retailUnits#</TD>                   <TD style="border: 1px solid black">velocity</TD>               <TD style="border: 1px solid black">#q_detail4.ch_velocity#</TD></TR>                 
                    <TR><TD style="border: 1px solid black">GTIN</TD>           <TD style="border: 1px solid black" class="rightPad">#q_detail4.vc_GTIN#</TD>         <TD style="border: 1px solid black">countryOfOrigin</TD>        <TD style="border: 1px solid black">#q_detail4.ch_countryOfOrigin#</TD></TR>             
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
                <DIV style="font-weight:bold;font-size:15px"><CFOUTPUT>"#thisSKU#"</CFOUTPUT> NOT FOUND<!---  IN CURRENT DATABASE!; 
                     goto acenet for replacement.   ---><BR>(<A HREF="admin_item_WOF_top.cfm" style="font-weight:bold;">go back</A>)<!---  
                     <BR>
                     <span  style="font-weight:normal;color:white">please remove/update bin tag</span> --->
                 </DIV>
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
                <CFOUTPUT query="q_detail4" maxrows="1">
                    <DIV style="padding-top:8px">
                    <FORM METHOD="post" ACTION="admin_item_WOF_top_LOCAL.cfm?submittedSKU" style="display: inline">
                        SKU:<INPUT TYPE="text" NAME="text_aceNumber" ID="id_text_sku" MAXLENGTH="7" STYLE="width:75;font-size:10px;font-family:verdana">
                        <INPUT TYPE="Submit" VALUE="look up">
                    </FORM>
                    <DIV style="padding-top:8px">
                    <FORM METHOD="post" ACTION="admin_item_WOF_bottom.cfm" NAME="form_add" TARGET="frame_bottom" ONSUBMIT="return validateOM()" style="display: inline">
                        Qty:<INPUT TYPE="text" NAME="text_qty" ID="id_text_qty" VALUE="#Trim(si_om)#"
                        STYLE="width:40;font-size:10px;font-family:verdana" ONCLICK="this.select()" MAXLENGTH="3">
                        <CFSET this_OMcost = sm_eachCost * si_om>
                        <INPUT TYPE="Hidden" NAME="hidden_this_OMcost_add"  VALUE="#this_OMcost#">
                        <INPUT TYPE="Hidden" NAME="hidden_sku_add"          VALUE="#Trim(vc_sku)#">
                        <INPUT TYPE="Hidden" NAME="hidden_OM_add"           VALUE="#Trim(si_om)#">
                        <INPUT TYPE="Hidden" NAME="hidden_desc_add"         VALUE="#Replace("#vc_shortDesc#", '""',  '&quot;',  "all")#">
                        <INPUT TYPE="Hidden" NAME="hidden_eachCost_add"     VALUE="#Trim(sm_eachCost)#"><!--- 
                        5/30/19 4:32A Thursday
                        only had to change from ace retail to level1 here and in table column 
                        header --- no...also when scanned --->
                        <INPUT TYPE="Hidden" NAME="hidden_aceRetail_add"    VALUE="#Trim(sm_level1)#">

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
</BODY>