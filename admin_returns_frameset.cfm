<!--- ==========================================================================

Template:           admin_returns.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyhardwaresupplies.com
Date:               11/4/2008 

Description:        for processing returns

Notes:              admin on top, adminItem, search Orders on bottom 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<SCRIPT>
self.resizeTo(565,1010);
self.moveTo(0,-8);
</SCRIPT>



<TITLE>Returns Admin</TITLE>

<!-- frames -->
<FRAMESET  ROWS="325,*">
    <FRAME NAME="frame_admin" SRC="admin_returns_insertItem.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="1">
    <FRAME NAME="frame_adminItem_searchOrders" SRC="admin_returns_searchOrders.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
</FRAMESET>
