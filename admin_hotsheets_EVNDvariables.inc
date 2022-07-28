<!--- ==========================================================================

Template:           admin_hotsheets_EVNDvariables.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/12/2009  

Description:        the hotsheet variables gotten in the loops of 
                    admin_hotsheetsResults.cfm and admin_hotsheetsDisplay.cfm 

Notes:              from admin_hotsheets_EHTSvariables.inc
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSCRIPT>
    RecordID        = Mid(currentLine,1,4);     //01
    StoreNumber     = Mid(currentLine,5,5);     //02
    AceStockNumber  = Mid(currentLine,11,7);    //04
    vendorNumber    = Mid(currentLine,20,5);    //06
    vendorName      = Mid(currentLine,30,30);   //08
</CFSCRIPT>