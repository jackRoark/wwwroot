<!--- ==========================================================================

Template:           admin_hotsheets_EHT2variables.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/12/2009  

Description:        the hotsheet variables gotten in the loops of 
                    admin_hotsheetsResults.cfm and admin_hotsheetsDisplay.cfm 

Notes:              from admin_hotsheets_EHTSvariables.inc
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSCRIPT>
    RecordID                = Mid(currentLine,1,4);                     //01
    StoreNumber             = Mid(currentLine,5,5);                     //02
    AceStockNumber          = Mid(currentLine,10,7);                    //03
    /*spaces*/                                                          //04
    
    upc                     = Mid(currentLine,21,12);                   //05
    changeCode              = Mid(currentLine,33,1);                    //06
    ean                     = Mid(currentLine,34,14);                   //07
</CFSCRIPT>