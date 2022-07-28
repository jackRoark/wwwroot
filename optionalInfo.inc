 <!--- ==========================================================================

Template:           optionalInfo.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               5/14/2004 

Description:        

Notes:              

============================================================================--->
<TABLE BORDER="0" CELLPADDING="3" CELLSPACING="0" ALIGN="center" CLASS="co_tables">
    <tr>
        <td colspan=2 CLASS="co_boxLabel">
            optional info</td>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-top:5">
            P.O. #</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-top:5">
            <INPUT type="Text" name="text_poNumber" VALUE="<CFOUTPUT>#SESSION.ponumber#</CFOUTPUT>" CLASS="formElements__text_poNumber" MAXLENGTH="20"></td>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-bottom:6" VALIGN="top">
            special instructions/<BR>comments</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-bottom:6">
            <TEXTAREA NAME="textArea_specialInstructions" CLASS="formElements__textArea_specialInstructions" WRAP="soft" ONKEYUP="countCharacters(this.form)"><CFOUTPUT>#SESSION.specialInstructions#</CFOUTPUT></TEXTAREA></TD>
    </TR>
</TABLE>