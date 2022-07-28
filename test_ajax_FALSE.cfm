<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<html>
<body>
<script type="text/javascript">
             
function udpateQty(thisObject) 
{ 
    // Create an instance of the HTTP Request Object 
    var xmlHttp = new XMLHttpRequest(); 
 
    var this_qtyNew      = document.getElementById(thisObject.id).value; 
    var this_orderLineID = document.getElementById(thisObject.id).value; 
    var this_url         = "admin_item_WOF_ajaxQueries.cfm?lineID=" + this_orderLineID + "&qtyNew=" + this_qtyNew;

    // Specify HTTP POST so that parameters can be passed in request body 
    xmlHttp.open("GET", this_url, false); 
 
    // Send the parameters in CSV format 
    xmlHttp.send(); 
 
    var elementToUseResult = document.getElementById(thisObject.id);  
    // Use result of calculation from server 
    elementToUseResult.value = xmlHttp.responseText; 
    elementToUseResult.style.border = '2px solid green';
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
