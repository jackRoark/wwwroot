<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW2b.cfm   
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/19/2006 

Description:        for entering UPC when there's more than one 

Notes:              
                                        
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

    
    
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="trimWhitespace.js"></SCRIPT>
<STYLE>BODY,TD,INPUT,SELECT{font-family:tahoma;font-size:11px}</STYLE>
<BODY ONLOAD=document.getElementById("id_wait").style.display='none'>

    

    <SPAN ID="id_wait" STYLE="font-size:10px;color:red">loading...</SPAN>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_vendorNumNam
        WHERE vendorNumber IN(
            SELECT vendor_no
            FROM tb_detail
            WHERE stk_num = '#URL.sku#'
        )
    </CFQUERY>
    
    You can only change the vendor name by changing the vendor number at <SPAN CLASS="detailUsed">Vndr#</SPAN>. If you already changed
    <SPAN CLASS="detailUsed">Vndr#</SPAN> and the vendor name is still incorrect, tell Tony.
    
    
    </BODY>