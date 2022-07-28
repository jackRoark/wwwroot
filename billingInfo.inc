<!--- ==========================================================================

Template:           billingInfo.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               2/23/2004

Description:        copied over from NP 9/04

Notes:              

============================================================================--->
        <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co_tables">
            <tr>
                <td colspan=2 CLASS="co_boxLabel">
                    billing info</td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn" STYLE="padding-top:5">
                    first name</TD>
                <TD CLASS="co_rightColumn" STYLE="padding-top:5">
                    <INPUT TYPE="Text" NAME="text_b_nameFirst" VALUE="<CFOUTPUT>#SESSION.firstName#</CFOUTPUT>" MESSAGE="First name under billing info is required." REQUIRED="yes" SIZE="15" CLASS="smallerFormElements"  MAXLENGTH="30"></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    last name</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_b_nameLast" VALUE="<CFOUTPUT>#SESSION.lastName#</CFOUTPUT>" MESSAGE="Last name under billing info is required." REQUIRED="yes" SIZE="15" CLASS="smallerFormElements"  MAXLENGTH="30"></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    company</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_b_company" SIZE="24" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    address 1</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_b_address1" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    address 2</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_b_address2" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    city</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_b_city" SIZE="15" CLASS="smallerFormElements"  MAXLENGTH="30"></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    state</TD>
                <TD CLASS="co_rightColumn">
                    <SELECT name="select_b_state" size="1" CLASS="smallerFormElements">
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
                    </SELECT></td>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn" STYLE="padding-bottom:5">
                    zip code</TD>
                <TD CLASS="co_rightColumn" STYLE="padding-bottom:5">
                    <INPUT type="Text" name="text_b_ZIPcode" size="15" maxlength="5" CLASS="smallerFormElements"></td>
            </tr>
        </TABLE>