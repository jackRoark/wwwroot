<!--- ==========================================================================

Template:           topNav.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               9/17/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<link rel="shortcut icon" href="favicon.ico">

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="center"><TR><TD BGCOLOR="White">

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
    	<TD ROWSPAN="2" STYLE="padding-left:10;padding-bottom:5">
            <A HREF="hardware_supplies.cfm"><IMG SRC="images/logo_buyHardwareSuppliesCom_amz.gif" ALT="" WIDTH="152" HEIGHT="60" BORDER="0"></A></TD>
    	<TD>
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="10" ALT="" BORDER="0"><BR>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" ALIGN="right">
            <!---when form submitted from http://www.buyhardwaresupplies.com/?t=5&itemNumber=10149 (no filenamne), gave error, so added CGI.SCRIPT_NAME--->
            <FORM ACTION="<CFOUTPUT>#CGI.SCRIPT_NAME#</CFOUTPUT>" METHOD="post">
                <TR>
                	<TD CLASS="yourAccount">
                        <A HREF="template_yourAccount.cfm?setPlanet" CLASS="yourAccountCart">your account</A>

                        <CFIF IsDefined("SESSION.isLoggedIn")>
                            <CFIF SESSION.isloggedin>
                                (<A HREF="hardware_supplies.cfm?logout" CLASS="yourAccountCart" style="color:red">log out</A>)
                            </CFIF>                            
                        </CFIF>




                        &nbsp;&nbsp;|&nbsp;&nbsp;</TD>
                	<TD CLASS="yourAccount">
                        <A HREF="template_checkout.cfm?step=cart&setPlanet"><IMG SRC="images/cart.gif" WIDTH="14" HEIGHT="11" ALT="" BORDER="0"></A></TD>
                	<TD CLASS="yourAccount">
                        &nbsp;<A HREF="template_checkout.cfm?step=cart&setPlanet" CLASS="yourAccountCart">view cart</A>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;
                        <SPAN STYLE="color:navy">search:</SPAN>&nbsp;</TD>
                    <TD VALIGN="top">
                        <INPUT TYPE="text" NAME="text_searchTerms" VALUE="" CLASS="textBox_search" MAXLENGTH="100"></TD>
                    <TD CLASS="cell_button_search">
                        <INPUT TYPE="submit" VALUE="Go" CLASS="button_search"></TD>
                    <TD>
                        <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0"></TD>	
                </TR>
                </FORM>
            </TABLE><BR>
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="28" ALT="" BORDER="0"></TD>
    </TR>
    <TR>
    	<TD>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="1">
                <TR>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="607" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                </TR>
                <TR>
                	<TD BGCOLOR="Black" WIDTH="1">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="20" ALT="" BORDER="0"></TD>
                	<TD CLASS="topNav_blue">
                        &nbsp;&nbsp;&nbsp;&nbsp;
                        <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu1',event)" CLASS="link_topNav">Paint & Cleaning Supplies</A>&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
                        <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu2',event)" CLASS="link_topNav">Tools</A>&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
                        <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu3',event)" CLASS="link_topNav">Electrical</A>&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
                        <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu4',event)" CLASS="link_topNav">Plumbing</A>&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
                        <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu5',event)" CLASS="link_topNav">Hardware & Building Materials</A></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="20" ALT="" BORDER="0"></TD>
                </TR>
            </TABLE></TD>
    </TR>
    <TR>
    	<TD COLSPAN="2">
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="1">
                <TR>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="20" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="749" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                </TR>
                <TR>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="20" ALT="" BORDER="0"></TD>
                	<TD CLASS="topNav_yellow"1>
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="topNav_yellow">
                          <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu6',event)" CLASS="link_topNav">Housewares & Appliances</A>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;&nbsp;
                          <A HREF="javascript:void(0)"  onMouseOver="HM_f_PopUp('HM_Menu7',event)" CLASS="link_topNav">Outdoor Equipment & Supplies</A>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;&nbsp;
                          <A HREF="hardware_supplies.cfm?t=2&commGrp_id=80"  onMouseOver="HM_f_PopUp('HM_Menu8',event)" CLASS="link_topNav">Sporting Goods & Pets</A>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;&nbsp;
                          <A HREF="hardware_supplies.cfm?t=2&commGrp_id=84" CLASS="link_topNav">Automotive</A>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;&nbsp;
                          <A HREF="hardware_supplies.cfm?t=2&commGrp_id=90" CLASS="link_topNav">Office Supplies</A></TD>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="20" ALT="" BORDER="0"></TD>
                </TR>
            </TABLE>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="771">
                <TR>
                	<TD BGCOLOR="Black">
                        <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>
                </TR>
            </TABLE></TD>
    </TR>
</TABLE>
