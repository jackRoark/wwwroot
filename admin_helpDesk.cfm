<!--- ==========================================================================

Template:           admin_helpDesk.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               12/3/2008

Description:        set window size and position for helpdesk

Notes:              from admin_helpDesk.html

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<SCRIPT>
    self.resizeTo(733,1180);
    self.moveTo(555,-8);
  //location.href = 'http://162.255.137.100/index.php/display/<CFOUTPUT>#URL.ticketID#</CFOUTPUT>';
    location.href = 'http://localhost/cerb4/index.php/display/<CFOUTPUT>#URL.ticketID#</CFOUTPUT>';
</SCRIPT>