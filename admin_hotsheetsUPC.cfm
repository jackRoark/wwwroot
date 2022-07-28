<!--- ==========================================================================

Template:           admin_hotsheetsPrices.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/23/2004 

Description:        updating asdf only for now 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFPARAM NAME="URL.hotsheetFile" DEFAULT="09053E28.HSD" TYPE="string">
<CFSET thisFileName = URL.hotsheetFile>

<CFIF Find("192.168.1.51", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath = "T:\buyHardwareSupplies\acenet\hotsheets\" & thisFileName>
<CFELSE>
    <CFSET thisFullPath = "E:\sites\buyHardwareSupplies\acenet\hotsheets\" & thisFileName>
</CFIF>

<CFFILE ACTION="READ"
     FILE="#thisFullPath#"
     VARIABLE="entireFile">

<STYLE>BODY,TD{font-family:tahoma,arial;font-size:11px}TD{white-space: nowrap}</STYLE> 
<CFSET currentRow = 1>

<TABLE>
    <TR>
        <TD>currentRow</TD>
        
        <TD>recordID</TD>
        <TD>storeNumber</TD>
        <TD>aceNumber</A></TD>
        <TD>space</TD>
        
        
        <TD>upc</TD>
        <TD>upcChangeCode</TD>
        <TD>upc14</TD>
        <TD>spaces</TD>
   	</TR>                    
    <CFLOOP LIST="#entireFile#" INDEX="currentLine" DELIMITERS="#chr(13)##chr(10)#">        
        <CFIF Left(currentLine,4) IS "EHT2">
            <CFSCRIPT>
                //page 18 ----------------------------------------------------------
                recordID                = Mid(currentLine,1,4);                     //01
                storeNumber             = Mid(currentLine,5,5);                     //02
                aceNumber               = Mid(currentLine,10,8);                    //03
                space                   = Mid(currentLine,18,3);                    //04
                
                upc                     = Mid(currentLine,21,12);                    //05
                upcChangeCode           = Mid(currentLine,33,1);                   //06
                upc14                   = Mid(currentLine,34,14);              //07
                spaces                  = Mid(currentLine,48,180);              //08 
                     
            </CFSCRIPT>
            <CFOUTPUT>
                <!---first update cost and retails no matter what **********--->
                <TR<CFIF NOT currentRow MOD 4> BGCOLOR="eeeeee"</CFIF> ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                    <TD>#currentRow#</TD>
                    
                    <TD>#recordID#</TD>
                    <TD>#storeNumber#</TD>
                    <TD><A HREF="admin_item.cfm?aceNumber=#(aceNumber)#" TARGET="_blank">#aceNumber#</A></TD>
                    <TD>#space#</TD>
                    
                    
                    <TD BGCOLOR="wheat">#upc#</TD>
                    <TD>#upcChangeCode#</TD>
                    <TD BGCOLOR="aliceblue">#upc14#</TD>
                    <TD>#spaces#</TD>
               	</TR>                    
            </CFOUTPUT>
        </CFIF>
    
        <CFSET currentRow = currentRow + 1>    
    </CFLOOP>
</TABLE>