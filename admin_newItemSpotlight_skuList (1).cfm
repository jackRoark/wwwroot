<!--- ==========================================================================

Template:           checkout4.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               4/30/2004

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<STYLE>BODY,TD{font-size:10px;font-family:tahoma}</STYLE>
new item spotlight sept. 06<BR><BR>
<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\tonyBilbao\FTPnotSepal\Images" NAME="fileList_radioHead">

<CFOUTPUT QUERY="fileList_radioHead">
    <CFSET sku = Left(fileList_radioHead.name,  7)>
     #fileList_radioHead.CurrentRow#) 
    <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessingNW.cfm?FIELDNAMES=TEXT_CHANGEDNUMBER&TEXT_CHANGEDNUMBER=#sku#" TARGET="win_cnNW" ONCLICK="this.style.backgroundColor = 'ffffc0';">#sku#</A>
    &nbsp;&nbsp;&nbsp;
</CFOUTPUT>