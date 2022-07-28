<!--- ==========================================================================

Template:           checkout4.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               4/30/2004

Description:

Notes:              apparently I wrote this to update a bunch of hotsheets, then
                    then to update a bunch of UPCs

					see also admin_hotsheetsResults_UPConly.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc"><!---
<cfdirectory action="LIST" directory="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\done" name="fileList_hotsheetsFolder" SORT="datelastmodified DESC"> --->
<cfdirectory action="LIST" directory="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs" name="fileList_hotsheetsFolder" SORT="name DESC">


<STYLE>
    BODY, TD{font-family:tahoma;font-size:11px}TD{white-space: nowrap}
</STYLE>
<BODY>
<TABLE>
<CFSET counter = 0>
<CFOUTPUT QUERY="fileList_hotsheetsFolder">
        <TR>
            <TD><A  <!--- permanent --->
                    HREF="<!--- javascript:void(0) --->admin_hotsheetsResults.cfm?hotsheetFile=#fileList_hotsheetsFolder.name#" TARGET="frame_update"
                    <!--- upc only ---><!---
                    HREF="<!--- javascript:void(0) --->admin_hotsheetsResults_UPConly.cfm?hotsheetFile=#fileList_hotsheetsFolder.name#" TARGET="frame_update"  --->
                    STYLE="text-decoration:none" TITLE="only update window">#Mid(fileList_hotsheetsFolder.name,6,3)#</A></TD>
            <TD>
                <A
                    HREF="javascript:void(0)<!--- admin_hotsheetsResults.cfm?hotsheetFile=#fileList_hotsheetsFolder.name# --->" TARGET="frame_update"
                    ONCLICK="javascript:void(0)<!--- parent.frame_table.location.href='admin_hotsheetsDisplay.cfm?hotsheetFile=#fileList_hotsheetsFolder.name#' --->" TITLE="both update and table windows--NOT ON">
                    #fileList_hotsheetsFolder.name#</A></TD>
            <CFSET sizeK = fileList_hotsheetsFolder.size / 1000>
            <TD STYLE="color:darkgreen" ALIGN="right">#NumberFormat(Round(sizeK),0)#k</TD>
            <TD>#DateFormat(fileList_hotsheetsFolder.dateLastModified,"mm/dd/yy")#</TD>
            <TD><A HREF="admin_hotsheetsDisplay.cfm?hotsheetFile=#fileList_hotsheetsFolder.name#" TARGET="frame_table" TITLE="only display table window">display</A></TD>
        </TR>
    <CFSET counter = counter + 1>

</CFOUTPUT>
</TABLE>
<CFOUTPUT>#counter#</CFOUTPUT>
</BODY>