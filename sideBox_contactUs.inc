    <!--- ==========================================================================

Template:           sideBox_contactUs.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               9/24/2004 

Description:        

Notes:             also used in footer

                        
=========================================================================== --->
<CFIF IsDefined("textArea_questionsComments")>
    <!---dequote comments--->
    <CFSET dequotedComments = Replace("#FORM.textArea_questionsComments#", '"',  "&quot;",  "all")>
    <CFSET nowDate = DateFormat(Now(), "m/d/yy")>
    <CFSET nowTime = TimeFormat(Now())>
    <CFMAIL 
        TO="BHS HelpDesk<service@BuyHardwareSupplies.com>"
        FROM="BHS Contact US Form<tbilbao@BuyHardwareSupplies.com>"<!--- the email address here is replaced with whatever's in cfadmin (by google apps?) --->
        replyto = "#text_email#"
        SUBJECT="#Left(dequotedComments,30)#">
#(dequotedComments)# #chr(13)##chr(10)# 
#text_email# #chr(13)##chr(10)# 
http://buyhardwaresupplies.com#CGI.SCRIPT_NAME#?#Trim(FORM.hidden_queryString)# #chr(13)##chr(10)# 
<CFIF IsDefined("SESSION.email")>#session.custID# #chr(13)##chr(10)# 
#session.referer#
<CFELSE>
0
</CFIF>
http://www.ip2location.com/#CGI.REMOTE_ADDR#    
    </CFMAIL>      
    <CFSET contact_boxContent = "Thank you! You will receive a reply shortly.">
</CFIF>


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="166" CLASS="leftNav_table" ALIGN="left">
<FORM NAME="form_contactUs" ACTION="<CFOUTPUT>#CGI.SCRIPT_NAME#?#CGI.QUERY_STRING#</CFOUTPUT>" METHOD="post" ONSUBMIT="return validateAndSubmit()">
    <TR>
        <TD CLASS="leftNav_header">
            Contact Us</TD>
    </TR>
    <TR>
        <TD CLASS="leftNav_line">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>	
    </TR>
    	<TD CLASS="contact_commentQuestion"<CFIF IsDefined("URL.t")><CFIF t IS "content_contactUs"> STYLE=padding-right:10</CFIF></CFIF>>
            comment/question
            <TEXTAREA NAME="textArea_questionsComments" CLASS="contact_textArea" STYLE="<CFIF IsDefined("text_email")>color:darkgreen</CFIF><CFIF IsDefined("URL.t")><CFIF t IS "content_contactUs">;width:400;height:200</CFIF></CFIF>" WRAP="soft"><CFOUTPUT>#contact_boxContent#</CFOUTPUT></TEXTAREA></TD>
    </TR>
    <TR>
        <TD CLASS="contact_email">
            email<BR>
            <INPUT TYPE="text" NAME="text_email" CLASS="contact_textBox"<CFIF IsDefined("URL.t")><CFIF t IS "content_contactUs"> STYLE=width:350</CFIF></CFIF>></TD>
    </TR>
    <TR>
        <TD CLASS="contact_email" align="top">
            enter this security code in the box below: <I style="color:blue">7a3b</I><br />
            <INPUT TYPE="text" NAME="text_securityCode" CLASS="contact_textBox" maxlength=50 STYLE=width:50></TD>
    </TR>
    <TR>    
    	<TD CLASS="contact_send">
            <INPUT TYPE="Hidden" NAME="hidden_queryString" VALUE="<CFOUTPUT>#CGI.QUERY_STRING#</CFOUTPUT>">
            <INPUT TYPE="submit" NAME="button_sendNow" VALUE="send" CLASS="smallerFormElements"></TD>
    </TR>
</FORM> 
</TABLE>