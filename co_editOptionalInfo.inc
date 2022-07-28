<!--- ==========================================================================

Template:           co_editOptionalInfo.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com 
Date:               9/11/2004 

Description:        edit po#, special instructions/comments

Notes:              editing optional info is only done from checkout3, so this
                    include is desplayed with template_checkout.cfm only as 
                    oppsoed to all the ya_* includes
                    
                    no validation needed as nothing is required 
                        
=========================================================================== --->

<CFIF IsDefined("FORM.text_poNumber")>
    <CFSCRIPT>
        SESSION.ponumber            = Trim(FORM.text_poNumber);
        SESSION.specialInstructions = Trim(FORM.textarea_specialInstructions);
    </CFSCRIPT>
    <CFLOCATION URL="template_checkout.cfm?step=checkOut3" ADDTOKEN="No">
<CFELSE>
    <FORM NAME="form_editOptionalInfo" ACTION="" METHOD="post">
        <CFINCLUDE TEMPLATE="optionalInfo.inc">
        <DIV ALIGN="center" STYLE="padding-top:30">
            <INPUT TYPE="submit" NAME="submit_generic" VALUE="Save Info" CLASS="smallerFormElements" ONCLICK="pleaseWaitSubmit1(this, this.form)"><BR><BR>
            <INPUT TYPE="button" NAME="button_generic" VALUE="Cancel" CLASS="smallerFormElements"  ONCLICK="location.href='template_checkout.cfm?step=checkOut3'"><BR>
            <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
        </DIV>
    </FORM>
</CFIF>
<DIV ALIGN="center" STYLE="padding:100"></DIV>