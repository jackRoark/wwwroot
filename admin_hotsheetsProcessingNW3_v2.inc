<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW3_v2.inc   
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               Tony 12/07/14 4:46A Sunday  

Description:        enter longDesc  

Notes:               
                                        
                        
=========================================================================== --->




        
<CFOUTPUT><!--- 
    <CFIF firstBullet NEQ ""> --->

    <DIV CLASS="detailUsed" STYLE="font-weight:normal;FONT-SIZE: 10pt;border:1px solid green">
    <B STYLE="color:green">Current description for <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B>
        <BR>
        #firstBullet#
        #remainingBullets#
        <!--- "ok as is" button --->
        <FORM NAME="form3_longDescOK" METHOD="post">
            <INPUT TYPE="Hidden" NAME="hidden_noChangesLongDesc">
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="ok as is">    
        </FORM>
        <BR>
    
        <FORM NAME="form3_longDesc" METHOD="post">
            <B STYLE="color:green">Enter new Description for <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B><br />
            <TEXTAREA NAME="textArea_longDesc" STYLE="width:300;height:220;font:8pt 'MS Sans Serif'"></TEXTAREA><BR>
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="save">
        </FORM>
    </DIV>
</CFOUTPUT>