<!--- ==========================================================================

Template:           admin_emailTemplates.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               6/15/2006  

Description:        generate email content 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">


<SCRIPT>
function copyToClipBoard(thisObject){
    thisObject.innerText = thisObject.value;
    thisValue = thisObject.createTextRange();
    thisValue.execCommand("Copy");
    thisObject.style.backgroundColor = 'FFFFCC';
}
</SCRIPT>
<STYLE>
BODY{margin:5 5 5 5}
INPUT,TEXTAREA,BODY{font-family:verdana; font-size:10px}
.headers{font-family:tahoma; font-size:10px;font-weight:bold}
</STYLE>

<CFOUTPUT>

<A HREF="admin_helpDesk.html" CLASS="linksInDiv" TARGET="_blank">open helpDesk</A> <B>#URL.title#</B><BR>
<SPAN STYLE="color:red">#instructions#</SPAN>
<FORM METHOD="post">
Requester: <INPUT TYPE="Text" NAME="text_toEmail" VALUE="#emailContent_toEmail#" STYLE="width:300" ONCLICK="copyToClipBoard(this)" READONLY><BR>
Subject: <INPUT TYPE="Text" NAME="text_toEmail" VALUE="#emailContent_subject#" STYLE="width:333" ONCLICK="copyToClipBoard(this)" READONLY><BR>
<SPAN STYLE="font-size:9px;color:gray">Use arrows to move cursor to edit</SPAN>
<TEXTAREA NAME="textArea_content" STYLE="width:400;height:200;border:1px solid gray" ONKEYDOWN="this.style.backgroundColor = 'FFFFFF'" ONCLICK="copyToClipBoard(this)">#emailContent_body##signature#</TEXTAREA>

</FORM>#thisUser#
</CFOUTPUT>


