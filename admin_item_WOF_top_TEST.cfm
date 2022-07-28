<!--- ==========================================================================

Template:           admin_item_WOF_top.cfm
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               buyHardwareSupplies.com
Date:

Description:

Notes:

=========================================================================== --->


<TITLE>WOF</TITLE>
<LINK REL="StyleSheet" HREF="styleSheet.css" type="text/css">
<STYLE>
    BODY,TD{font-family:tahoma,arial;font-size:11px;padding-left:5}
    TD{white-space: nowrap}
    .t5_details_header{color:navy}
    INPUT{font-family:tahoma,arial;font-size:11px;}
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
</HEAD>
</SCRIPT>
<!--- <CFIF IsDefined("URL.selectSKU")>
    <BODY ONLOAD="document.getElementById('id_text_sku').select();">
<CFELSE> --->
    <BODY ONLOAD="document.getElementById('id_text_qty').select();document.getElementById('id_text_qty').style.backgroundColor = 'ffffc0';"><!---
</CFIF> ---><!---
<BODY ONLOAD="document.getElementById('text_sku').select();"> --->

<CFQUERY name="q_detail" datasource="dsn_sqlOnRds">
    SELECT *
    FROM tb_detail
WHERE stk_num = '12354'
</CFQUERY>
</BODY>