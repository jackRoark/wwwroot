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

    
<CFIF IsDefined("FORM.select_vendors")>
    <CFSET list_nameNumber = FORM.select_vendors>
    <CFSET thisVendorNumber = ListGetAt(list_nameNumber,1)>
    <CFSET thisVendorName   = ListGetAt(list_nameNumber,2)>
    <CFQUERY name="q_updateVendor" datasource="#application.bhs_inventory1#">
        UPDATE tb_detail
        SET vendor_no = '#thisVendorNumber#'
        WHERE stk_num = '#FORM.hidden_aceNumber#'        
    </CFQUERY>
    <SCRIPT LANGUAGE="JavaScript">
        opener.document.form2.text_vendorName.value = '<CFOUTPUT>#Trim(thisVendorName)#</CFOUTPUT>';
        opener.document.form2.text_vendorNumber.value = '<CFOUTPUT>#Trim(thisVendorNumber)#</CFOUTPUT>';
        opener.document.getElementById("id_vendorName").style.color = 'black';
        opener.document.getElementById("id_vendorName2").style.color = 'black';
        opener.document.getElementById("id_vendorName3").style.color = 'black';
        opener.document.vendorName = false;
        opener.document.vendorNumber = true;
        self.close();
        //return false;
    </SCRIPT>    
    <CFDUMP VAR="#list_nameNumber#"><BR>
    <CFDUMP VAR="#thisVendorNumber#"><BR>
    <CFDUMP VAR="#thisVendorName#"><BR>
    <CFDUMP VAR="#FORM#"><BR>
<CFELSEIF IsDefined("URL.addVendor")>
    <FORM NAME="form_vendors" METHOD="post">
        <INPUT type="submit" value="insert vendor">
        <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="<CFOUTPUT>#NumberFormat(URL.sku,"_____")#</CFOUTPUT>"><!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
    </FORM> 
<CFELSE>    
    <SPAN ID="id_wait" STYLE="font-size:10px;color:red">loading...</SPAN>
    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#">
        SELECT *
        FROM tb_vendorNumNam<!---
        WHERE vendorNumber = '#NumberFormat(q_detail.vendor_no,"_____")#' ---><!---(padded with spaces on the left for a 5-character value, because of ch datatype and spaces)--->
        ORDER BY vendorNumber
    </CFQUERY>
    <FORM NAME="form_vendors" METHOD="post">
        <SELECT NAME="select_vendors">
            <CFOUTPUT QUERY="q_vendor">
                <OPTION VALUE="#vendorNumber#,#Trim(vendorName)#">#vendorNumber# - #vendorName#</OPTION>
            </CFOUTPUT>
        </SELECT><BR>
        <INPUT type="submit" value="insert vendor"><BR><BR>
        <CFOUTPUT>
            <A HREF="/?addVendor&sku=#URL.sku#">add new vendor</A>
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#URL.sku#">
        </CFOUTPUT>
    </FORM> 
    
</CFIF>

    </BODY>