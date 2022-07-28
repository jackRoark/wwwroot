<!--- ==========================================================================

Template:           admin_syncLateOrders.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2008   

Description:        sync SC late orders with tb_sellerCentralOrders 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">


    <HEAD>
    <TITLE>LO</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>
    BODY{background-color:#D5F9D9}
    TD{vertical-align:top;padding:5}
    INPUT{font-family:tahoma;font-size:11px}</STYLE>
    <SCRIPT>
    self.resizeTo(500,800);
    self.moveTo(0,0);
    function openSC(url,windoww){
        window.open(url,windoww,'width=770,height=650,screenX=500,screenY=0,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,scrollbars=yes');
    }
    </SCRIPT>
    </HEAD>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
        	<TD CLASS="header">
                Late Orders (LO)</TD>
        <TR>
        	<TD>
                This admin is used to get the list of amz orders that haven't shipped yet. (They may or may not be considered late.)</TD>
    
        <TR>
        	<TD>
                <B>Step 1.) - Request an "Unshipped Orders" Order Report at Seller Central</B><br>
                Go to the <A HREF="javascript:openSC('https://sellercentral.amazon.com/gp/transactions/actionableOrderPickup.html','win_sc')">Order Reports</A> section of 
                Seller Central and click the "Request Report" button.</TD>
        </TR>    
        <TR>
        	<TD>
                <B>Step 2.) - Download Report</B><BR>
                Wait 5 minutes, then go back to the
                <A HREF="javascript:openSC('https://sellercentral.amazon.com/gp/transactions/actionableOrderPickup.html','win_sc')">Order Reports</A> section of 
                Seller Central and click on the "Download" button of the report you requested in Step 1 above. Save it in your "LO" folder. (If it still says "Not Ready", 
                you may need to click the "Refresh" button until the "Download" button appears.)</TD>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
        	<TD>
                <B>Step 3.) - Upload Report to BHS</B><BR>
                a.) Click the Browse button and go to the "LO" folder, then click on file you downloaded in Step 2 above. (You may need to sort by "Date Modified"
                 to find the most recent one.)<BR>
                <INPUT TYPE="file" NAME="file_lateOrders" STYLE="width:400"><BR>
                b.) Click the button below and wait for green confirmation message.<BR>
                <INPUT TYPE="Submit" NAME="submit_uploadLateOrders" VALUE="Upload Order Report" ONCLICK="this.value='Danke, bitte warten.';"><BR>
            <CFIF IsDefined("FORM.submit_uploadLateOrders")>
                <CFIF FORM.file_lateOrders NEQ "">
                    <CFSETTING requestTimeOut = "3000">
                    <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
                    
                    <CFSET path_destinationFolder   = "E:\sites\buyHardwareSupplies\marketing\amazon\lateOrders\">
                    
                    <!--- upload ---------------------------------------------------------->
                    <CFFILE ACTION="UPLOAD" FILEFIELD="file_lateOrders" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">
                    
                    <CFSET fileName_original        = "#CFFILE.serverFile#">
                    <CFSET fileName_new             = "LateOrders_today.txt">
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
                <B>Step 4.) - Update</B><BR>
                a.) Click <A HREF="javascript:void(0);" ONCLICK="document.getElementById('iframe_update').src='admin_updateLOinfo.cfm';alert('After clicking OK, wait about 3 min. for purple box to change.');">Update</A> to update Late Orders on BHS in the frame below.<BR>                                            
                
                b.) IM the results to Tony, Rosa & Duffy</B> (Click inside the box to copy then paste.)
        </TR>
        <TR>
        	<TD>
                <IFRAME ID="iframe_update" SRC="blank.htm" TITLE="The Famous Recipe" WIDTH="300" HEIGHT="150" FRAMEBORDER="0" HSPACE="0" SCROLLING="No" VSPACE="0" MARGINWIDTH="0" MARGINHEIGHT="0"></IFRAME>
        </TR>
    </TABLE>

