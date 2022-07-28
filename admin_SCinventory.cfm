<!--- ==========================================================================

Template:           admin_SCinventory.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2008   

Description:        sync SC inventory from tb_detail 

Notes:              bhs_inventory1, tb_detail2, vc_itemNote, dt_updatedItemNote
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">


    <HEAD>
    <TITLE>SCI</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>
    BODY{background-color:cornsilk}
    TD{vertical-align:top;padding:5}
    INPUT{font-family:tahoma;font-size:11px}</STYLE>
    <SCRIPT>
    self.resizeTo(500,800);
    self.moveTo(0,0);
    function openSC(url,windoww){
        window.open(url,windoww,'width=770,height=550,screenX=500,screenY=0,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
    }
    </SCRIPT>
    </HEAD>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
        	<TD CLASS="header">
                Seller Central Inventory (SCI)</TD>
        <TR>
        	<TD>
                This admin is used to get the list of items that are live on amz
                 and compare it with the list of items that 
                are live on bhs, then zero out all the ones on amz that are no longer on 
                bhs.</TD>
    
        <TR>
        	<TD>
                <B>Step 1.) - Request an Inventory Report at Seller Central</B><br>
                Go to the <A HREF="javascript:openSC('https://sellercentral.amazon.com/gp/item-manager/ezdpc/openPickup.html','win_sc')">Inventory Reports</A> section of 
                Seller Central
                and click the "Request Report" button.</TD>
        </TR>    
        <TR>
        	<TD>
                <B>Step 2.) - Download Report</B><BR>
                Wait 5 minutes, then go back to
                <A HREF="javascript:openSC('https://sellercentral.amazon.com/gp/item-manager/ezdpc/openPickup.html','win_sc')">Inventory Reports</A> section of 
                Seller Central and click on the
                "Download" button of the report you requested in Step 1 above.</TD>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
        	<TD>
                <B>Step 3.) - Upload Report to BHS</B><BR>
                a.) Click the Browse button and go to the "SCI" folder, then click on file you downloaded in Step 2 above.<BR>
                <INPUT TYPE="file" NAME="file_scCurrentInventory" STYLE="width:400"><BR>
                b.) Click the button below and wait for green confirmation message.<BR>
                <INPUT TYPE="Submit" NAME="submit_uploadscFile" VALUE="Upload Inventory Report" ONCLICK="this.value='Thank you, please wait.';"><BR>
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
                            
                    <!--- rename ---------------------------------------------------------->
                    <CFFILE ACTION="COPY" SOURCE="#path_destinationFile_old#" DESTINATION="#path_destinationFile_new#" NAMECONFLICT="ERROR">
                    
                </CFIF>
                <BR>
                <SPAN STYLE="color:green;font-weight:bold">Upload Complete!</SPAN>
            </CFIF></TD>
            </FORM>
        </TR>
        <TR>
        	<TD>
                <B>Step 4.) - Run DTS</B><BR>
                a.) <A HREF="?execute">Run DTS</A> to update Seller Central inventory on BHS.<BR>
                <CFIF IsDefined("URL.execute")><!--- 
                    <CFEXECUTE NAME="c:\WINDOWS\system32\cmd.exe" ARGUMENTS="/c DTSRun /~Z0xDDC52F087E959F87F329208771694F541C60F38134FC37003ECFE9E69B1D28D95E40B658A6F92FD0BB8E6ABB81BDC40B7E511C2599221E5D93F45256E51C0EB7F62D811DAC6459752D408733FDB6FC7AFBA07827A8C4E8DAFF054816D0EA3B41940E63390CC25AA809BFA8F1EC632626435EDC7C0E3E09CA1442B9AAF373B18A43D2810364CEF33D239338" TIMEOUT="300" VARIABLE="var_cmdLineResults">
                    </CFEXECUTE>               ---><!--- 
                    <CFEXECUTE NAME="c:\WINDOWS\system32\cmd.exe" ARGUMENTS="/c DTSRun /~Z0xE6FEF6DB9892D70DB57F1DB99D85573787338CD9C8D6A33E3343AF227957F73A04C096D7712D062B01284EFDCBB96F8493B5C03DB54D13CA59AFC37A9E780D56111F18BF133B85596B84FFFAD16BF5909A56E7939E74298BF24A11F81E3CC64A9A854E2F90FFB2124554CB37265FEE35DD19CFA7D27F1210238EABB7618A7B9205ADBCB7293E8CA3906777BA78FCCEFC685A2CE21076BC57E3E6D788A38CD0B9219771D628D11C5BD0F4787BD3552DC4BD4A9184F8F7C0714D9FEF06B779102D2954BBE2414D3506CC7D33FBD383C65DE2974243F82B0B0E7DE86F6BB89A7953E522DF354866D8FDEF771FCBE7C4080C940DA3" TIMEOUT="300" VARIABLE="var_cmdLineResults">
                    </CFEXECUTE> --->
                    <CFEXECUTE NAME="c:\WINDOWS\system32\cmd.exe" ARGUMENTS="/c DTSRun                    /~Z0xA6AE7405058F918E29763AF0A243B3D227D59056D4D33C75BF56B59B1F76B8EEF2DB875C30728D654B5F9BF5D1ADEDCA2473DEEE922F77E2A36D19F757E6E1D6966612C01C370F73C7934EB826484A5E79FA2CE38201FC4CB0B0879B9C183FB86AAC1776B36CC0163FDEACA253A04EE0C716A50EF21EDAD99D0D13B5E197A2341EB6CC4A50D96FC223568C3256C9160D143246A67A523F4EA1F8CC94E11B1BE01571914306BF5D67CF2D62015B2E70EAAF24B18BFA87C767B8B009D4968D661606B0A29302A166C6A544BDA7B59AEF85DAC5B1 " TIMEOUT="300" VARIABLE="var_cmdLineResults">
                    </CFEXECUTE>

                </CFIF>                                                     
                
                b.) Make sure the word "Error" does NOT appear anywhere in this text box:<BR>
                <TEXTAREA STYLE="width:400;height:100;font-familiy:verdana;font-size:11px" READONLY WRAP="off">
                    <CFIF IsDefined("var_cmdLineResults")>
                        <CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
                    </CFIF>
                </TEXTAREA></TD>
        </TR>
        <TR>
        	<TD>
                <B>Step 5.) - Zero-out Items still on Amazon but not in BHS</B><BR>
                <A HREF="javascript:openSC('http://buyhardwaresupplies.com/admin_xmlBuild_Inventory_zero.cfm','win_sc')">Set to zero</A> all the items still on amz that are no longer on bhs live.</TD>
        </TR>
    </TABLE>

