<!--- ==========================================================================

Template:           ya_editAccountInfo.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               9/6/2004

Description:        

Notes:              update, set new session vars, send back 

============================================================================--->
<!---if form was submitted --->
<CFIF IsDefined("FORM.text_email1")>h1
    
        <CFQUERY Name="q_checkEmail" Datasource="#dsnCart#">
            SELECT pk_customer_id 
            FROM tb_customers
            WHERE vc_username = '#FORM.text_email1#'
        </CFQUERY>   
        
        <!---if username available, or the email that's being used is the same one --->
        <CFIF (q_checkEmail.recordCount IS 0) OR ((q_checkEmail.recordCount IS 1) AND (FORM.text_email1 IS SESSION.email))>h2
            <!---update the session vars--->
            <CFSCRIPT>
                SESSION.email       = FORM.text_email1;
                SESSION.password    = FORM.password_password1;
                SESSION.firstName   = FORM.text_firstName;
                SESSION.lastName    = FORM.text_lastName;
                SESSION.phone       = FORM.text_phone;/*
                SESSION.fax         = FORM.text_fax;*/
            </CFSCRIPT>
            <!--- update info --->
            <CFQUERY Name="q_updateInfo" Datasource="#dsnCart#">
                UPDATE tb_customers
                SET vc_username     = '#SESSION.email#',
                    <!---only update password if it was changed --->
                    <CFIF SESSION.password NEQ "*********">
                        vc_password     = '#SESSION.password#',
                    </CFIF>
                    vc_firstName    = '#SESSION.firstName#',
                    vc_lastName     = '#SESSION.lastName#',
                    vc_phone        = '#SESSION.phone#',
                    vc_fax          = '#SESSION.fax#'
                WHERE pk_customer_id = #SESSION.custID#
            </CFQUERY>
            <!---go back from whence they came--->
            <CFIF URL.referer IS "yourAccount">
                <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
            <CFELSEIF URL.referer IS "change">
                <CFLOCATION URL="template_checkout.cfm?step=checkOut3" ADDTOKEN="No">
            <CFELSE>
                ERROR 
            </CFIF>
         <CFELSE>h3
            <CFSET errorMessage = "The new email you chose is already in our database.  Please choose another one or click &quot;Cancel.&quot;">
        </CFIF>            
<CFELSE>

</CFIF> 


<CFIF errorMessage NEQ "">
    <DIV CLASS="errorMessage">
            <CFOUTPUT>#errorMessage#</CFOUTPUT>
    </DIV>
</CFIF>	
    <FORM NAME="form_editAccountInfo" METHOD="post" ONSUBMIT="return validate_form_editAccountInfo(this)">
    <CFOUTPUT>
    <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="ya_tables">
        <TR>
            <TD colspan=2 CLASS="ya_boxLabel">
                account/contact info</TD>
        </TR>
        <TR>
            <TD CLASS="co_leftColumn" STYLE="padding-top:5">
                email</TD>
            <TD CLASS="co_rightColumn" STYLE="padding-top:5">
                <INPUT TYPE="Text" NAME="text_email1" VALUE="#SESSION.email#" MAXLENGTH="48" CLASS="smallerFormElements" STYLE="width:175"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn" STYLE="padding-top:5">
                re-enter email</TD>
            <TD CLASS="co_rightColumn" STYLE="padding-top:5">
                <INPUT TYPE="Text" NAME="text_email2" VALUE="#SESSION.email#" MAXLENGTH="48" CLASS="smallerFormElements" STYLE="width:175"></TD>
        </tr>
            <TD CLASS="co_leftColumn">
                password</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="password" NAME="password_password1" VALUE="*********" MAXLENGTH="20" CLASS="smallerFormElements" STYLE="width:140">
                (5-20 characters)<BR></TD>
        </tr>
            <TD CLASS="co_leftColumn">
                re-enter password</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="password" NAME="password_password2" VALUE="*********" MAXLENGTH="20" CLASS="smallerFormElements" STYLE="width:140"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn">
                first name</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="Text" NAME="text_firstName" VALUE="#SESSION.firstName#" MAXLENGTH="30" CLASS="smallerFormElements" STYLE="width:90"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn">
                last name</TD>
            <TD CLASS="co_rightColumn">
                <INPUT TYPE="Text" NAME="text_lastName" VALUE="#SESSION.lastName#" MAXLENGTH="30" CLASS="smallerFormElements" STYLE="width:90"></TD>
        </tr>
        <TR>
            <TD CLASS="co_leftColumn">
                phone</TD>
			<TD CLASS="co_rightColumn">
                <input type="Text" name="text_phone" VALUE="#SESSION.phone#" MAXLENGTH="12" CLASS="smallerFormElements" CLASS="smallerFormElements"  STYLE="width:90">
                &nbsp;(xxx-xxx-xxxx)</TD>
        </tr><!--- 
        <TR>
            <TD CLASS="co_leftColumn" STYLE="padding-bottom:5">
                fax</TD>
			<TD CLASS="co_rightColumn" STYLE="padding-bottom:5">
                <input type="Text" name="text_fax" VALUE="#SESSION.fax#" MAXLENGTH="12" CLASS="smallerFormElements"  STYLE="width:90">
                &nbsp;(xxx-xxx-xxxx)</TD>
        </TR> --->
    </TABLE>
    </CFOUTPUT>
    <DIV ALIGN="center">
    <BR><BR>
    <INPUT TYPE="submit" NAME="submit_editAccountInfo" VALUE="Save New Info" CLASS="smallerFormElements"><BR><BR>
    <INPUT TYPE="button" NAME="" VALUE="Cancel" CLASS="smallerFormElements"  ONCLICK="location.href='<CFOUTPUT>#referer#</CFOUTPUT>'"><BR>
    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
    </DIV>
 </FORM>
 <DIV STYLE="padding:50"></DIV>