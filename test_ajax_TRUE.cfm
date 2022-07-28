<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<html>
<body>
<script type="text/javascript">
             
function udpateQty(thisObject){ 
    var requestObjectInstance = new XMLHttpRequest(); 
 
    var this_qtyNew        = document.getElementById(thisObject.id).value; 
    var this_orderLineID   = document.getElementById(thisObject.id).value; 
    var this_url           = "admin_item_WOF_ajaxQueries.cfm?lineID=" + this_orderLineID + "&qtyNew=" + this_qtyNew;
    var elementToUseResult = document.getElementById(thisObject.id); 
    
    requestObjectInstance.onreadystatechange=function(){
        if(requestObjectInstance.readyState==4 && requestObjectInstance.status==200){
            elementToUseResult.value = requestObjectInstance.responseText; 
            elementToUseResult.style.border = '2px solid green';
        }else{
            elementToUseResult.style.border = '2px solid blue';
        }
    }

    requestObjectInstance.open("GET", this_url, true); 
    requestObjectInstance.send(); 
}
             
</script>
<HR>
wof<br />
        <FORM>
            <TD>
                <INPUT TYPE="Text" NAME="text_qtyNew" ID="id_text_qtyNew" VALUE="10" CLASS="textBox_small" STYLE="width:100;height:100" 
                onBlur="udpateQty(this);" ONCLICK="this.select();this.style.border='2px solid red'">
                <INPUT TYPE="Hidden" NAME="hidden_qtyNew" ID="id_hidden_lineID" VALUE="20">
                <INPUT TYPE="Hidden" NAME="hidden_position" VALUE="#CurrentRow#">
                <INPUT TYPE="text" STYLE="display:none">
            </TD></FORM>
</body>
</html>
