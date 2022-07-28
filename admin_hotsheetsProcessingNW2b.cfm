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
<STYLE>
    BODY,TD,INPUT{font-family:tahoma;font-size:11px}

</STYLE>

<script language="JavaScript"><!--
function setForm() {
    UPC_all = document.form_upcMoreThanOne.inputField1.value;
        //alert("*" + UPC_all +"*");
    UPC_all_trimmed = Trim(UPC_all);
        //alert("*" + UPC_all_trimmed +"*");
    UPC_first = UPC_all_trimmed.slice(5,17);
        //alert("*" + UPC_first +"*");
    opener.document.form2.text_upc.value = UPC_first;
    //opener.document.outputForm1.outputField2.value = document.inputForm1.inputField2.value;
    self.close();
    return false;
}
//--></script>

<BODY ONLOAD="document.form_upcMoreThanOne.inputField1.focus()">

<form name="form_upcMoreThanOne" onSubmit="return setForm();">
<input name="inputField1" type="text" value="" STYLE="width:550"> <input type="submit" value="insert UPC">
</form> 
</BODY>