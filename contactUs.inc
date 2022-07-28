<!--- ==========================================================================

Template:           contactUs.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               45/13/2004 

Description:        

Notes:              from rpcPackaging 
                        
=========================================================================== --->

<CFPARAM NAME="step" DEFAULT="1">



<!---(step=1) first time, show form--->
<CFIF step IS "1">
        <SCRIPT>
        var RE_EXP_PATTERN_EMAIL = "^[A-Za-z0-9\\-_]{1,}(\\.[A-Za-z0-9\\-]{1,})*@[A-Za-z0-9\\-_]{1,}(\\.[A-Za-z0-9\\-]{1,})*$";
        function validateGeneric(pattern, str){
            var regExp
            regExp = new RegExp(pattern);
            return regExp.test(str);
        }
        function validateEmail(str){
            return validateGeneric(RE_EXP_PATTERN_EMAIL, str);
        }
        function validateAndSubmit(thisFormObject,thisFormButtonObject){
            if (document.form_contactUs.textArea_questionsComments.value == ""){
                alert("Please enter your comment or question.");
            }else if(document.form_contactUs.text_nameFirst.value == ""){
                alert("Please enter your first name.");                     
            }else if(document.form_contactUs.text_nameLast.value == ""){
                alert("Please enter your last name.");                              
            }else if(document.form_contactUs.text_email.value == ""){
                alert("Please enter your email address.");                      
            }else if(!validateEmail(document.form_contactUs.text_email.value)){
                alert("Please verify your email address.");
            }else{
                document.form_contactUs.action = 'template_subNav.cfm?page=contactUs&step=3';
                pleaseWaitSubmit1(thisFormObject,thisFormButtonObject);
            }
        }
        </SCRIPT>
        <FORM NAME="form_contactUs" METHOD="post">
        <TABLE CELLPADDING="3" CELLSPACING="0" BORDER="0">
            <TR>
            	<TD CLASS="formLabels">first name</TD>
            	<TD><INPUT TYPE="text" NAME="text_nameFirst" CLASS="formElements"></TD>
            </TR>
            <TR>
            	<TD CLASS="formLabels">last name</TD>
            	<TD><INPUT TYPE="text" NAME="text_nameLast" CLASS="formElements"></TD>
            </TR>
            <TR>
            	<TD CLASS="formLabels">company name</TD>
            	<TD><INPUT TYPE="text" NAME="text_companyName" CLASS="formElements"<CFIF NOT IsDefined("NN4")> STYLE="width:200"</CFIF>></TD>
            </TR>
            <TR>
            	<TD CLASS="formLabels" NOWRAP>email </TD>
            	<TD><INPUT TYPE="text" NAME="text_email" VALUE="" CLASS="formElements"<CFIF NOT IsDefined("NN4")> STYLE="width:200"</CFIF>></TD>
            </TR>
            <TR>
            	<TD CLASS="formLabels" NOWRAP>phone </TD>
            	<TD><INPUT TYPE="text" NAME="text_phone" CLASS="formElements"<CFIF NOT IsDefined("NN4")> STYLE="width:100"</CFIF>></TD>
            </TR>
            <TR>
            	<TD CLASS="formLabels" VALIGN="top">questions/<BR>comments</TD>
            	<TD CLASS="formElements">
                    <TEXTAREA COLS="<CFIF IsDefined("NN4")>40<CFELSE>58</CFIF>" ROWS="5" NAME="textArea_questionsComments" CLASS="formElements" WRAP="soft"></TEXTAREA></TD>
            </TR>
            <TR>    
            	<TD COLSPAN="2" ALIGN="center" HEIGHT="100">
                    <INPUT TYPE="button" NAME="button_sendNow" VALUE="send now" CLASS="formElements" ONCLICK="validateAndSubmit(this, this.form)"><BR>
                    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV></TD>
            </TR>
        </TABLE>
        <INPUT TYPE="hidden" VALUE="yes" NAME="hidden_submitted">
        </FORM> 
        <!---
        <DIV ID="divPleaseWait" style="position: absolute; visibility:hidden;color:red;height:200;width:200;background-color:yellow">Please wait...</DIV>--->
        
<!---(step=2) form is submitted, show "please wait"---><!---
<CFELSEIF step IS "2">
        please wait
        <SCRIPT>
        alert("step2");
            document.form_contactUs.action = 'template.cfm?t=c&s=1&step=3';
            document.form_contactUs.submit();
        </SCRIPT>--->
    
    
    
    
    
<!---(step=3) form went through, show "thank you"--->
<CFELSE>

    
<!---dequote comments--->
<CFSET dequotedComments = Replace("#textArea_questionsComments#", '"',  "&quot;",  "all")>
<CFMAIL 
    TO="tony <tony@tonybilbao.com>"
    FROM="BHS Contact Us Form <tony@networkpackaging.com>"
    SUBJECT="A message from '#text_nameFirst# #text_nameLast#'"
    BCC="tony@networkpackaging.com"<!--- 
    SERVER="smtp.networkpackaging.com" --->
    TYPE="HTML">
<SPAN STYLE="font-family:verdana;font-size:11px">
    The following was submitted at the Contact Us form at networkpackaging.com:<BR><BR>
    <B>#text_nameFirst# #text_nameLast# </B>said:<BR>
    #dequotedComments#<BR><BR>
    #text_nameFirst# #text_nameLast#<BR>
    <CFIF text_companyName NEQ "">
        #text_companyName#<BR>
    </CFIF>
    #text_email#<BR>
    #text_phone#<BR>
    <BR>
    <A HREF="mailto:#text_email#?subject=In reply to your submission at networkpackaging.com.&body=&##013&##013&##013&##013&##013#text_nameFirst# #text_nameLast# said: #dequotedComments#"><B>Click here to reply to #text_nameFirst# #text_nameLast#</B></A>
     </SPAN>            
</CFMAIL>
        <SPAN CLASS="content">Thank you for your question/comment, <CFOUTPUT>#text_nameFirst# #text_nameLast#</CFOUTPUT>.
                <BR>
                <BR>
                You will receive a reply from us shortly.</SPAN>
                <BR><BR><BR><BR><BR><BR><BR>
                <BR><BR><BR><BR><BR><BR><BR>
                <BR><BR><BR><BR><BR><BR><BR>
</CFIF>