<!--- ==========================================================================

Template:           checkOut2.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               2/13/2004

Description:        

Notes:              if user logged in, skip this and extract info in checkout3 
                        
                    only new users see this, coming only from checkout1.5
                    
                    
=========================================================================== --->

<SCRIPT>
    function populateState(theState){
        for(i=0;i<document.form_checkOut2.select_s_state.options.length;i++){
           if(document.form_checkOut2.select_s_state.options[i].value == theState){
               document.form_checkOut2.select_s_state.options[i].selected = true;
           }
        } 
        for(i=0;i<document.form_checkOut2.select_b_state.options.length;i++){
           if(document.form_checkOut2.select_b_state.options[i].value == theState){
               document.form_checkOut2.select_b_state.options[i].selected = true;
           }
        } 
    }    
</SCRIPT>
<FORM NAME="form_checkOut2" ACTION="<CFOUTPUT>#thisFile#</CFOUTPUT>?step=checkOut3" METHOD="POST" ONSUBMIT="return validate_form_checkOut2(this)">
    <TABLE WIDTH="1" BORDER="0" ALIGN="center">
        <TR>
        	<TD VALIGN="top">
                <CFINCLUDE TEMPLATE="billingInfo.inc"><BR>
                <IMG SRC="images/blank.gif" BORDER="0" WIDTH="1" HEIGHT="10"><BR></TD>
        	<TD>
                <IMG SRC="images/blank.gif" BORDER="0" WIDTH="25" HEIGHT="1"></TD>
        	<TD VALIGN="top">
                <CFINCLUDE TEMPLATE="shippingInfo.inc"><BR>
                    <IMG SRC="images/blank.gif" BORDER="0" WIDTH="1" HEIGHT="10"><BR>
                   </TD>
        </TR>
        <TR>
        	<TD COLSPAN="3" ALIGN="center">
                <CFINCLUDE TEMPLATE="paymentInfo.inc">
                   </TD>
        </TR>
    </TABLE>
    <DIV ALIGN="center">
        <BR><BR><BR>
        
        <!---get appName here since it's js and userAgent in checkOut3 since it's CF ---> <!--- no longer used 
        <SCRIPT>document.write("<INPUT TYPE=\"Hidden\" NAME=\"hidden_appName\" VALUE=\"" + navigator.appName + "\">")</SCRIPT>--->
        
        <INPUT TYPE="submit" NAME="submit_toLoginCustomTagFromCheckout2" VALUE="Continue" CLASS="buttons" STYLE="width:150"><BR>
        <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
    </DIV>
</FORM>

<SCRIPT>
       populateState("<CFOUTPUT>#SESSION.s_state#</CFOUTPUT>");
</SCRIPT>

<CFIF debug>
<A HREF="javascript:fillFormForTesting()">.</A><BR><BR></CFIF>


<A HREF="javascript:fillFormForTesting()">.</A>