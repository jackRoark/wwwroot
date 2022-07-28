<!--- ==========================================================================

Template:           admin_SCinventory.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2008   

Description:        sync SC inventory from tb_detail 

Notes:              
                        
=========================================================================== --->

            <FORM ENCTYPE="multipart/form-data" METHOD="post">
                <INPUT TYPE="file" NAME="file_scCurrentInventory" STYLE="width:400"><BR>
                <INPUT TYPE="Submit" NAME="submit_uploadscFile" VALUE="Upload Order Report" ONCLICK="this.value='Thank you, please wait.';"><BR>
            <CFIF IsDefined("FORM.submit_uploadscFile")>
                <CFIF FORM.file_scCurrentInventory NEQ "">
                    <CFSETTING requestTimeOut = "3000">
                    <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
                    
                    <CFSET path_destinationFolder   = "e:\sites\buyHardwareSupplies\testData\">
                    
                    <!--- upload ---------------------------------------------------------->
                    <CFFILE ACTION="UPLOAD" FILEFIELD="file_scCurrentInventory" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">
                    
                    <CFSET fileName_original        = "#CFFILE.serverFile#">
                    <CFSET fileName_new             = "CurrentInventory_today.txt">
                    <CFSET path_destinationFile_old = path_destinationFolder & fileName_original>
                    <CFSET path_destinationFile_new = path_destinationFolder & fileName_new>
                    
                    <CFIF CFFILE.FileWasSaved EQ "YES">
                        <CFSET message = "<B>" & fileName_original & "</B><BR>was saved as<BR><B>" & fileName_new & "</B><BR>on the BHS server successfully.<BR>">
                        <CFSET message2 = ""> 
                    <CFELSE>
                        <CFSET message = "<SPAN STYLE=color:red>Nothing was uploaded! Tell Tony.<BR>">
                        <CFSET message2 = ""> 
                        <CFEXIT>
                    </CFIF>        
                            
                </CFIF>
                <BR>
                <SPAN STYLE="color:green;font-weight:bold">Upload Complete!</SPAN>
            </CFIF></TD>
            </FORM>