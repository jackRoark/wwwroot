<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW3.inc   
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/17/2006  

Description:        enter longDesc  

Notes:               
                                        
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSET bullets          = getBullets("#FORM.hidden_aceNumber#")>
<CFSET firstBullet      = bullets.firstBullet>
<CFSET remainingBullets = bullets.remainingBullets>
                
<CFOUTPUT>
    <CFIF firstBullet NEQ "">
    <BR><BR>
    <B STYLE="color:green">Current description:</B>
            <DIV CLASS="detailUsed" STYLE="font-weight:normal;FONT-SIZE: 10pt;border:1px solid green">
            <BR>
            #firstBullet#
            #remainingBullets#
            <FORM NAME="form3_longDescOK" METHOD="post">
                <INPUT TYPE="Hidden" NAME="hidden_noChangesLongDesc">
                <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#FORM.hidden_aceNumber#">
                <INPUT TYPE="Submit" VALUE="ok as is">    
            </FORM>
            </DIV>
    </CFIF>
    <BR>
<HR>
<B STYLE="color:green">New Description for <CFOUTPUT>#FORM.hidden_aceNumber#</CFOUTPUT>:</B>
    <FORM NAME="form3_longDesc" METHOD="post">
        <TEXTAREA NAME="textArea_longDesc" STYLE="width:300;height:220;font:8pt 'MS Sans Serif'"></TEXTAREA><BR>
        <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#FORM.hidden_aceNumber#">
Do not include lines at the bottom that are for internal use only: 
<UL>
	<LI>REASON ADDED...</LI>
	<LI>REASON CLOSED OUT...</LI>
	<LI>NO REPLACEMENT STOCK NUMBER AVAILABLE...</LI>
	<LI>Discovery...</LI>
	<LI>etc.</LI>
</UL>
        <INPUT TYPE="Submit" VALUE="save">
    </FORM>
</CFOUTPUT>