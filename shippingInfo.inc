<!--- ==========================================================================

Template:           shippingInfo.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               2/23/2004

Description:        

Notes:              

============================================================================--->
        <TABLE BORDER="0" CELLPADDING="2" CELLSPACING="0" ALIGN="center" CLASS="co_tables">
            <tr>
                <td colspan=2 CLASS="co_boxLabel">
                    shipping info</TD>
            </TR>
            <TR>
                <TD CLASS="co_leftColumn">
                    <!--- ACTION PASSED HERE----------------------------------- ---><!---
                    <input type="checkbox" NAME="s_action" value="shipIsDifferent" onClick="checkState()">--->
                    <INPUT TYPE="checkbox" NAME="checkbox_useBilling" value="shippingIsSame" onClick="copyBillToShip()"></TD>
                <TD CLASS="co_rightColumn">
                    Use billing address.</TD>
            </TR>
            <TR>
                <TD CLASS="co_leftColumn">
                    first name</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_s_nameFirst" VALUE="" SIZE="15" CLASS="smallerFormElements"  MAXLENGTH="30"></TD>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    last name</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_s_nameLast" VALUE="" REQUIRED="yes" SIZE="15" CLASS="smallerFormElements"  MAXLENGTH="30"></TD>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    company</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_s_company" VALUE="" SIZE="24" CLASS="smallerFormElements" STYLE="width:175"  MAXLENGTH="30"></TD>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    address 1</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_s_address1" VALUE="" SIZE="25" CLASS="smallerFormElements" STYLE="width:175" MAXLENGTH="30"></TD>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    address 2</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_s_address2" VALUE="" SIZE="25" CLASS="smallerFormElements" STYLE="width:175" MAXLENGTH="30"></TD>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    city</TD>
                <TD CLASS="co_rightColumn">
                    <INPUT TYPE="Text" NAME="text_s_city" VALUE="" SIZE="15" CLASS="smallerFormElements" MAXLENGTH="30"></TD>
            </tr>
            <TR>
                <TD CLASS="co_leftColumn">
                    state</TD>
                <TD CLASS="co_rightColumn">
                    <SELECT NAME="select_s_state" size="1" onChange="checkState()" CLASS="smallerFormElements">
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
                    <INPUT type="Text" NAME="text_s_ZIPcode" message="Please enter your shipping ZIP code in this format: 99999." 
                    validate="zipcode" required="Yes" size="15" maxlength="5" CLASS="smallerFormElements"></TD>
            </tr>
        </TABLE>