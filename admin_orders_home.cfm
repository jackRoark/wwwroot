<!--- ==========================================================================

Template:           admin_orders_home.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               3/14/2007

Description:        home page for admin to show anounc

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<STYLE>BODY,TD{font-family:verdana;font-size:11px;color:black}BODY{margin:5 5 5 5}</STYLE>
<!--- <BODY BACKGROUND="http://blog.columbusalive.com/RiotAct/fingerbang.gif"> --->
<script language="JavaScript">
function MyReload()
{
window.location.reload();
}
</script>
<BODY xonLoad="MyReload()">
<TABLE CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
	<TR><TD VALIGN="middle"><SPAN STYLE="font-family:verdana;font-size:16px"><B>Orders Admin</B>&nbsp;</SPAN><SPAN STYLE="font-size:10px"></TD>
    <TD ALIGN="right" VALIGN="middle">Today is <CFOUTPUT>#DateFormat(Now(),'dddd')#, #DateFormat(now(),"mm/dd/yy")#</CFOUTPUT></TD></TR>
</TABLE>
<CFIF DateFormat(Now(),"mm/dd/yy") LTE "04/25/09">
<DIV ALIGN="center" STYLE="FONT-SIZE:12px;color:navy;padding:10">You can now <B>Tab</B> from the notes box to the save button in the admin. --Tony 4/7</DIV>

</CFIF><DIV ALIGN="center"><A HREF="<!--- http://www.buyhardwaresupplies.com/ --->admin_orders.cfm?thisInvoiceNumber=50001149">Now get to work!:</A></DIV>
<HR NOSHADE SIZE="1">
<IFRAME src="http://162.255.137.100/sharedFiles/TheBoard.html" HEIGHT="500" WIDTH="450">
</BODY>