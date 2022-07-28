<!--- ==========================================================================

Template:           sideBox_welcomeLoggedIn.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               9/24/2004 

Description:        

Notes:             

                        
=========================================================================== --->


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="166" CLASS="leftNav_table" ALIGN="left">
    <TR>
        <TD CLASS="leftNav_header">
            Welcome!</TD>
    </TR>
    <TR>
        <TD CLASS="leftNav_line">
            <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>	
    </TR>
    	<TD CLASS="welcome">
            <SPAN CLASS="welcomeName">Welcome, <CFOUTPUT>#SESSION.firstName#</CFOUTPUT>!</SPAN><BR>
            You are logged in.<BR>
            (<A HREF="hardware_supplies.cfm?logout" CLASS="logout">log out</A>)</TD>
    </TR>
</TABLE>