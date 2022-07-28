<!--- ==========================================================================

Template:           admin_frameset.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/28/2004 

Description:        frameset of orders list and admin 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<SCRIPT>
self.resizeTo(565,1180);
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
<!-- frames --><!---
<FRAMESET  COLS="50%,*">--->
    <FRAMESET  COLS="95,*">
        <FRAME NAME="frame_list" SRC="admin_ordersList.cfm?filter=openOnly&expeditedOnly=yes" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
        <FRAMESET  ROWS="600,*">
            <FRAME NAME="frame_admin" SRC="admin_orders_home.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0"><!--- 
            <FRAMESET  ROWS="95%,*"> --->
                <FRAME NAME="frame_local" SRC="<!---T:\buyHardwareSupplies\marketing\amazon--->" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0"><!--- 
                <FRAME NAME="frame_ftp" SRC="<!---ftp://profit11:7432tt@66.236.176.163:7432/inetpub/wwwroot/buyHardwareSupplies/marketing/amazon/--->" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
            </FRAMESET> --->
        </FRAMESET>
    </FRAMESET><!---
    <FRAME NAME="frame_rightHalf" SRC="http://ww1.acehardware-acenet.com/default1.asp" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
</FRAMESET>--->