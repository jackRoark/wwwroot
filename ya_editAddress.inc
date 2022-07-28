<!--- ==========================================================================

Template:           ya_editAddress.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               BuyHardwareSupplies.com
Date:               9/6/2004

Description:        

Notes:              update or insert, set new session vars?(--no, because going back to where they get pulled), send back 
                        
=========================================================================== --->
<CFIF editAdd IS "add">
        <CFSET this_boxHeader = "new address">
        <CFSET this_buttonValue = "Save New Address">
        <CFSET this_hiddenValue = "hidden_addNewAddress">
        <CFSCRIPT>
            this_nameLast   = "";
            this_nameFirst  = "";
            this_country    = "";
            this_address1   = "";
            this_address2   = "";
            this_city       = "";
            this_state      = "";
            this_ZIPcode    = "";
        </CFSCRIPT>
<CFELSEIF editAdd IS "edit">
        <CFSET this_boxHeader = "edit existing address">
        <CFSET this_buttonValue = "Save Changes">
        <CFSET this_hiddenValue = "hidden_editExistingAddress">
        <CFQUERY Name="q_getExistingAddress" Datasource="#dsnCart#">
            SELECT * 
            FROM tb_address
            WHERE pk_address_id = #URL.addressID#
        </CFQUERY>
        <CFOUTPUT QUERY="q_getExistingAddress">
            <CFSCRIPT>
                this_nameLast   = vc_name_last;
                this_nameFirst  = vc_name_first;
                this_country    = vc_country;
                this_address1   = vc_address1;
                this_address2   = vc_address2;
                this_city       = vc_city;
                this_state      = vc_state;
                this_ZIPcode    = vc_zip;
            </CFSCRIPT>
            <SCRIPT>
                function populateState(){
                    for(i=0;i<document.form_editAddAddress.select_state.options.length;i++){
                       if(document.form_editAddAddress.select_state.options[i].value == "<CFOUTPUT>#this_state#</CFOUTPUT>"){
                           document.form_editAddAddress.select_state.options[i].selected = true;
                       }
                    } 
                }    
            </SCRIPT>
        </CFOUTPUT>
<CFELSEIF editAdd IS "delete">
        <!---only need to delete from tb_address and not also tb_custIDaddresses because when displaying, we're only pulling from tb_address--->
        <CFQUERY Name="q_deleteAddress" Datasource="#dsnCart#">
            DELETE FROM tb_address
            WHERE pk_address_id = <CFQUERYPARAM VALUE="#URL.addressID#" CFSQLTYPE="CF_SQL_BIGINT" MAXLENGTH="5">
            <!---only allow delete of their own shit--->
            AND pk_address_id IN    (
                                    SELECT in_address_id
                                    FROM tb_custIDaddresses
                                    WHERE in_customer_ID = #SESSION.custID#
                                    )
            <!--- now make sure the address IDs in tb_customer have existing corresponding addresses in tb_address (in case they don't hit save) --->
        </CFQUERY>
        <!---go back from whence they came--->
        <CFIF URL.referer IS "yourAccount">
            <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
        <CFELSEIF URL.referer IS "change">
            <CFLOCATION URL="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment" ADDTOKEN="No">
        <CFELSE>
            ERROR 
        </CFIF>
<CFELSE>
    <CFIF debug>ERROR 1</CFIF>
</CFIF>

<CFIF IsDefined("FORM.hidden_addNewAddress")>
        <CFQUERY Name="q_insertAddress" Datasource="#dsnCart#">
            INSERT tb_address(
                vc_name_last,
                vc_name_first,
                vc_country,
                vc_address1,
                vc_address2,
                vc_city,
                vc_state,
                vc_zip
                )
            VALUES(
                '#FORM.text_nameLast#',
                '#FORM.text_nameFirst#',
                '#FORM.text_company#',
                '#FORM.text_address1#',
                '#FORM.text_address2#',
                '#FORM.text_city#',
                '#FORM.select_state#',
                '#FORM.text_ZIPcode#'
                )
            
            <!---now add this new address ID to the custID/addresses table--->
            INSERT tb_custIDaddresses
                (in_customer_id, 
                in_address_id)
            VALUES
                (#SESSION.custID#, 
                @@identity)
        </CFQUERY>
        <!--- update shippingState and shippingSpeed   --->
        <CFSET SESSION.s_state = "#FORM.select_state#">
        <CFIF FORM.select_state IS "AK" OR FORM.select_state IS "HI">
            <CFSET SESSION.shippingSpeed    = "expedited">
        </CFIF>
            
        <!---go back from whence they came--->
            <CFIF URL.referer IS "yourAccount">
                <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
            <CFELSEIF URL.referer IS "change">
                <CFLOCATION URL="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment" ADDTOKEN="No">
            <CFELSE>
                ERROR 
            </CFIF>
<CFELSEIF IsDefined("FORM.hidden_editExistingAddress")>
        <CFQUERY Name="q_updateAddress" Datasource="#dsnCart#">
            UPDATE tb_address
            SET vc_name_last    = '#FORM.text_nameLast#',
                vc_name_first   = '#FORM.text_nameFirst#',
                vc_country      = '#FORM.text_company#',
                vc_address1     = '#FORM.text_address1#',
                vc_address2     = '#FORM.text_address2#',
                vc_city         = '#FORM.text_city#',
                vc_state        = '#FORM.select_state#',
                vc_zip          = '#FORM.text_ZIPcode#'

            WHERE pk_address_id = #URL.addressID#
        </CFQUERY>
        <!--- update shippingState and shippingSpeed   --->
        <CFSET SESSION.s_state = "#FORM.select_state#">
        <CFIF FORM.select_state IS "AK" OR FORM.select_state IS "HI">
            <CFSET SESSION.shippingSpeed    = "expedited">
        </CFIF>
        <!---go back from whence they came--->
            <CFIF URL.referer IS "yourAccount">
                <CFLOCATION URL="template_yourAccount.cfm" ADDTOKEN="No">
            <CFELSEIF URL.referer IS "change">
                <CFLOCATION URL="template_yourAccount.cfm?page=yourAccountHome&change=addressPayment" ADDTOKEN="No">
            <CFELSE>
                ERROR 
            </CFIF>
<CFELSE>
    <CFIF debug>ERROR 2</CFIF>
</CFIF>


<CFOUTPUT>
<FORM NAME="form_editAddAddress" METHOD="post" ONSUBMIT="return validate_form_editAddAddress(this)">
<TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="ya_tables">
    <tr>
        <TD colspan=2 CLASS="ya_boxLabel">
            #this_boxHeader#</TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-top:5">
            first name</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-top:5">
            <INPUT TYPE="Text" NAME="text_nameFirst" VALUE="#this_nameFirst#" CLASS="smallerFormElements"  MAXLENGTH="30"></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            last name</TD>
        <TD CLASS="co_rightColumn">
            <INPUT TYPE="Text" NAME="text_nameLast" VALUE="#this_nameLast#" CLASS="smallerFormElements"  MAXLENGTH="30"></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            company</TD>
        <TD CLASS="co_rightColumn">
            <INPUT TYPE="Text" NAME="text_company" VALUE="#this_country#" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            address 1</TD>
        <TD CLASS="co_rightColumn">
            <INPUT TYPE="Text" NAME="text_address1" VALUE="#this_address1#" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            address 2</TD>
        <TD CLASS="co_rightColumn">
            <INPUT TYPE="Text" NAME="text_address2" VALUE="#this_address2#" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            city</TD>
        <TD CLASS="co_rightColumn">
            <INPUT TYPE="Text" NAME="text_city" VALUE="#this_city#" CLASS="smallerFormElements"  MAXLENGTH="30"></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn">
            state</TD>
        <TD CLASS="co_rightColumn">
            <SELECT name="select_state" size="1" CLASS="smallerFormElements">
                <option value="AL">AL</option>
                <option value="AK">AK</option>                       <option value="AZ">AZ</option>
                <option value="AR">AR</option>                       <option value="CA">CA</option>
                <option value="CO">CO</option>                       <option value="CT">CT</option>
                <option value="DC">DC</option>                       <option value="DE">DE</option>
                <option value="FL">FL</option>                       <option value="GA">GA</option>
                <option value="HI">HI</option>                       <option value="ID">ID</option>
                <option value="IL">IL</option>                       <option value="IN">IN</option>
                <option value="IA">IA</option>                       <option value="KS">KS</option>
                <option value="KY">KY</option>                       <option value="LA">LA</option>
                <option value="ME">ME</option>                       <option value="MD">MD</option>
                <option value="MA">MA</option>                       <option value="MI">MI</option>
                <option value="MN">MN</option>                       <option value="MS">MS</option>
                <option value="MO">MO</option>                       <option value="MT">MT</option>
                <option value="NE">NE</option>                       <option value="NV">NV</option>
                <option value="NH">NH</option>                       <option value="NJ">NJ</option>
                <option value="NM">NM</option>                       <option value="NY">NY</option>
                <option value="NC">NC</option>                       <option value="ND">ND</option>
                <option value="OH">OH</option>                       <option value="OK">OK</option>
                <option value="OR">OR</option>                       <option value="PA">PA</option>
                <option value="RI">RI</option>                       <option value="SC">SC</option>
                <option value="SD">SD</option>                       <option value="TN">TN</option>
                <option value="TX">TX</option>                       <option value="UT">UT</option>
                <option value="VT">VT</option>                       <option value="VA">VA</option>
                <option value="WA">WA</option>                       <option value="WV">WV</option>
                <option value="WI">WI</option>                       <option value="WY">WY</option>
            </SELECT></TD>
    </tr>
    <TR>
        <TD CLASS="co_leftColumn" STYLE="padding-bottom:5">
            zip code</TD>
        <TD CLASS="co_rightColumn" STYLE="padding-bottom:5">
            <INPUT type="Text" name="text_ZIPcode" VALUE="#this_ZIPcode#" size="15" maxlength="5" CLASS="smallerFormElements"></TD>
    </tr>
</TABLE>


    <DIV ALIGN="center">
    <BR><BR>
    <INPUT TYPE="Hidden" NAME="#this_hiddenValue#">
    <INPUT TYPE="submit" NAME="submit_generic" VALUE="#this_buttonValue#" CLASS="smallerFormElements"><BR><BR>
    <INPUT TYPE="button" NAME="button_generic" VALUE="Cancel" CLASS="smallerFormElements"  ONCLICK="location.href='<CFOUTPUT>#referer#</CFOUTPUT>'"><BR>
    <DIV STYLE="padding-top:10"><IMG NAME="nameImage" SRC="images/blank.gif" WIDTH="194" HEIGHT="18" BORDER="0"></DIV>
</DIV>
</FORM>
</CFOUTPUT>
<!---I can't get get window.onload to work--->
<SCRIPT>
    <CFIF editAdd IS "edit">
       populateState()
    <CFELSE>
        document.form_editAddAddress.text_nameFirst.focus() 
    </CFIF>
</SCRIPT>
<DIV STYLE="padding:50"></DIV>