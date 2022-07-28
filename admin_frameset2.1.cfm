<!--- ==========================================================================

Template:           admin_frameset2.1.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rak, etc
Date:               4/07/19 11:09A Sunday

Description:        frameset of orders list and admin 

Notes:              from admin_frameset2.0..cfm
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<SCRIPT>
self.resizeTo(640,1180);
self.moveTo(-5,-8);
</SCRIPT>
<!-- frames --><!---
<FRAMESET  COLS="165,*" >
    <FRAME NAME="frame_list" SRC="admin_ordersList.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="Auto" FRAMEBORDER="0">
    <FRAME NAME="frame_main" SRC="admin_ordersList.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="Auto" FRAMEBORDER="0">
        <FRAMESET ROWS="200",*>
            <FRAME SRC="admin_orders.cfm" NAME="frame_main" SCROLLING="Auto" MARGINWIDTH="0" MARGINHEIGHT="0" FRAMEBORDER="0">
                <FRAME SRC="t:\buyhardwaresupplies" NAME="frame_local" SCROLLING="Auto" MARGINWIDTH="0" MARGINHEIGHT="0" FRAMEBORDER="0">
                <FRAME SRC="admin_orders.cfm" NAME="frame_ftp" SCROLLING="Auto" MARGINWIDTH="0" MARGINHEIGHT="0" FRAMEBORDER="0">
        </FRAMESET>
</FRAMESET>--->


<TITLE>Order Admin</TITLE>

<FRAMESET  COLS="95,*">
    <FRAME NAME="frame_list" SRC="admin_ordersList2.1.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
    <FRAMESET  ROWS="800,*">
        <FRAME NAME="frame_admin" SRC="admin_orders2.1.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
        <FRAME NAME="frame_local" SRC="blank.htm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
    </FRAMESET>
</FRAMESET>
