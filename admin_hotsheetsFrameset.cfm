<!--- ==========================================================================

Template:           
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/28/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE>Hotsheets admin</TITLE>
<FRAMESET  ROWS="50%,*">
    <FRAMESET  COLS="400,*,500">
        <FRAME NAME="frame_list" SRC="admin_hotsheetsList.cfm" MARGINWIDTH="5" MARGINHEIGHT="5" SCROLLING="auto" FRAMEBORDER="0">
        <FRAME NAME="frame_update" SRC="admin_hotsheetsResults.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
        <FRAME NAME="frame_item" SRC="admin_item.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0"><!--- 
        <FRAME NAME="frame_itemOLD" SRC="admin_item.cfm?useOLD" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0"> --->
    </FRAMESET>
    <FRAME NAME="frame_table" SRC="admin_hotsheetsDisplay.cfm" MARGINWIDTH="0" MARGINHEIGHT="0" SCROLLING="auto" FRAMEBORDER="0">
</FRAMESET>
