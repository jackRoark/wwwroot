<!--- ==========================================================================

Template:           admin_orders2_frameset.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2006 

Description:        frameset of orders list and admin for employees

Notes:              from admin_frameset.cfm  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<SCRIPT>
self.resizeTo(490,1005);
self.moveTo(0,-5);
</SCRIPT>

<TITLE>Orders Admin</TITLE>
<FRAMESET COLS="75,*">
    <FRAME NAME="frame_list" SRC="admin_ordersList2.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
    <FRAME NAME="frame_admin" SRC="admin_orders2.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
</FRAMESET>
