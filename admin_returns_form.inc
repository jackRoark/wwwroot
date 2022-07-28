<!--- ==========================================================================

Template:           admin_returns_form.inc  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/4/2008 

Description:        

Notes:              
                        
=========================================================================== --->
<FORM NAME="form_detailUPSableLongDesc" METHOD="post">
<TABLE BGCOLOR="ivory">
    <TR>
        <TD>
            <CFOUTPUT><TABLE>
                <TR>
                    <TD>sku</TD>
                    <TD><INPUT TYPE="Text" NAME="text_STK_NUM" VALUE="#this_text_STK_NUM#"></TD>
                </TR>
                <TR>
                    <TD>units</TD>
                    <TD><INPUT TYPE="Text" NAME="text_DOM_QTY" VALUE="#this_text_DOM_QTY#"></TD>
                </TR>
                
                
                
                
                <TR>
                    <TD>shortDesc</TD>
                    <TD><INPUT TYPE="Text" NAME="text_description" VALUE="#this_text_description#" STYLE="width:217" MAXLENGTH="50"></TD>
                </TR>
                <TR>
                    <TD>each cost hc</TD>
                    <TD STYLE="color:red"><INPUT TYPE="Text" NAME="text_EACH_COST" VALUE="#this_text_EACH_COST#" MAXLENGTH="10"></TD>
                </TR>
                <TR>
                    <TD>order number</TD>
                    <TD STYLE="color:red"><INPUT TYPE="Text" NAME="text_oon" VALUE="#this_text_oon#"></TD>
                </TR>
                
                                
                
                <TR>
                    <TD>condition</TD>
                    <TD><INPUT TYPE="Text" NAME="text_condition" VALUE="#this_text_condition#"></TD>
                </TR>
                <TR>
                    <TD>mfg ##</TD>
                    <TD><INPUT TYPE="Text" NAME="text_MFR_NUM" VALUE="#Trim(this_text_MFR_NUM)#"></TD>
                </TR>
                <TR>
                    <TD>UPC</TD>
                    <TD><INPUT TYPE="Text" NAME="text_UPC" VALUE="#Trim(this_text_UPC)#" MAXLENGTH="12"></TD>
                </TR>
                
                <TR>
                    <TD>location</TD>
                    <TD>
                        <INPUT TYPE="radio" NAME="radio_location" VALUE="c1">Cambridge&nbsp;
                        <INPUT TYPE="radio" NAME="radio_location" VALUE="b1">Boston&nbsp;
                        <INPUT TYPE="radio" NAME="radio_location" VALUE="m1">Miami&nbsp;
                        <INPUT TYPE="radio" NAME="radio_location" VALUE="o1" >Opa Locka
                        <INPUT TYPE="hidden" NAME="hidden_id" VALUE="#this_hidden_id#">
                        <INPUT TYPE="hidden" NAME="hidden_sku" VALUE="#this_text_STK_NUM#">
                        <INPUT TYPE="hidden" NAME="hidden_oon" VALUE="#this_text_oon#">
                        
                        <INPUT TYPE="hidden" NAME="hidden_radioImage" VALUE="#radio_image#">
                        <INPUT TYPE="hidden" NAME="hidden_radioMFG" VALUE="#radio_mfg#">
                        <INPUT TYPE="hidden" NAME="hidden_radioUPC" VALUE="#radio_upc#"></TD>
                </TR>
                
                
            </TABLE></CFOUTPUT></TD>
    </TR>
</TABLE>
