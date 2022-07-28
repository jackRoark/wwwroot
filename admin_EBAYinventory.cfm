<!--- ==========================================================================

Template:           admin_EBAYinventory.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               2/5/2009    

Description:        sync SC inventory from tb_detail 
                    get live inventory from ebay, enter in table, compare to 
                    tb_detail, delete any not in tb_detail from ebay 

Notes:              from admin_SCinventory.cfm 
                    
                    download ebay inventory
                    insert into database
                    create csv file
                    upload to ebay 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">


    <HEAD>
    <TITLE>EI</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>
    BODY{background-color:ededed}
    TD{vertical-align:top;padding:5}
    INPUT{font-family:tahoma;font-size:11px}
    .smaller{font-size:10px}
    </STYLE>
    <SCRIPT>
    self.resizeTo(500,1001);
    self.moveTo(0,0);
    function openSC(url,windoww){
        win_right = window.open(url,windoww,'width=770,height=852,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,Scrollbars=yes');
        win_right.focus();
        
    }
    function copyToClipBoard(thisObject){
        thisObject.innerText = thisObject.value;
        thisValue = thisObject.createTextRange();
        thisValue.execCommand("Copy");
        thisObject.style.backgroundColor = 'FFFFCC';
        alert("The text: '" + thisObject.value + "' was copied!")
    }
    </SCRIPT>
    </HEAD>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
        	<TD CLASS="header">
                Ebay Inventory & End (EI)</TD>
        <TR>
        	<TD>
                This admin is used to get the list of items that are live on ebay 
                 and compare it with the list of items that 
                are live on bhs, then zero out all the ones on ebay that are no longer on 
                bhs.</TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 1.) Log in to eBay</B><br>
            a.) Log in to <A HREF="javascript:openSC('http://k2b-bulk.ebay.com/ws/eBayISAPI.dll?SMDownloadRequest','win_sc')">eBay</A><BR>
            b.) User ID:  <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="buy-hardware-supplies" STYLE="border:0px;font-family:tahoma;font-size:10px;padding:0px;width:110"><SPAN CLASS="smaller">(click to copy)</SPAN><BR>
            c.) Password:  <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="ebay_bhs" STYLE="border:0px;font-family:tahoma;font-size:10px;padding:0px;width:50"><SPAN CLASS="smaller">(click to copy)</SPAN><BR>
            d.) Check the box for "Keep me signed in for today"<BR>
            e.) Click the "Sign in" button.</TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 2.) - Create a Download Request</B><br>
            a.) Listings and records: Select "<SPAN STYLE="color:red">Active</SPAN>"<BR>
            b.) Date Range: Select "All active listings"<BR>
            c.) Email address: <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="gmbilbao@gmail.com" STYLE="border:0px;font-family:tahoma;font-size:10px;padding:0px;width:110"><SPAN CLASS="smaller">(click to copy)</SPAN><BR>
            d.) Click the "Save" button.<BR>
            e.) Close the window.<BR></TD>
    </TR>
        <TR>
        	<TD>
                <B>Step 3.) - When email is received...</B><BR>
                a.) Go to Gmail inbox, check the box next to the email from "downloadcenter" with subject: 
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"Active Listings Download Request Completed", then click the
                "Archive" button and<BR>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;close and close gmail.<BR>
                b.) Go to <A HREF="javascript:openSC('http://k2b-bulk.ebay.com/ws/eBayISAPI.dll?SMDownloadPickup','win_sc')">View Completed Downloads</A> on ebay. (Log in again if needed.)<BR>
                c.) Click on "Download" for the item at the top of the list. (Make sure it's the one that<BR>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;says "Active" in the "Type of Records" column.)<BR> 
                d.) Save the file in your <SPAN STYLE="color:red">EI</SPAN> folder.<BR>
                e.) Close the eBay window.<BR></TD>
        </TR>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
        	<TD>
                <B>Step 4.) - Upload file to BHS</B><BR>
                a.) Click the Browse button and go to your "<SPAN STYLE="color:red">EI</SPAN>" folder, then click on the file you downloaded in Step 3 above. (Make sure it has today's date.)<BR>
                <INPUT TYPE="file" NAME="file_ebayActive" STYLE="width:400"><BR>
                b.) Click the button below and wait for green confirmation message.<BR>
                <INPUT TYPE="Submit" NAME="submit_uploadEbayFile" VALUE="Upload Active Records to Server" ONCLICK="this.value='Danke, bitte warten.';"><BR>
            <CFIF IsDefined("FORM.submit_uploadEbayFile")>
                <CFIF FORM.file_ebayActive NEQ "">
                    <CFSETTING requestTimeOut = "3000">
                    <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
                    
                    <CFSET path_destinationFolder   = "E:\sites\buyHardwareSupplies\testData\ebay\active\">
                    
                    <!--- upload ---------------------------------------------------------->
                    <CFFILE ACTION="UPLOAD" FILEFIELD="file_ebayActive" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">
                    
                    <CFSET fileName_original        = "#CFFILE.serverFile#">
                    <CFSET fileName_new             = "today_active.csv">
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
                <B>Step 5.) - Run DTS</B><BR>
                a.) <A HREF="?execute">Run DTS</A> to update Ebay inventory on server.<BR>
                <CFIF IsDefined("URL.execute")>
                    <!--- prefix arguments with "/c  "! (see http://www.forta.com/blog/index.cfm/2006/7/31/Using-CFEXECUTE-To-Execute-Command-Line-Utilities) --->
                    <CFEXECUTE NAME='c:\WINDOWS\system32\cmd.exe'
                        ARGUMENTS='/c DTSRun /S "(local)" /N "dts_ebay_active3" /G "{CE841C52-2571-4E13-826E-DA380292EAE9}" /E' TIMEOUT='300'
                        VARIABLE='var_cmdLineResults'>
                    </CFEXECUTE>
                </CFIF>                                                     
                b.)<BR>
                c.) Look for "DTSRun:  Package execution complete." at the end of this text box:<BR>
                <TEXTAREA STYLE="width:400;height:100;font-familiy:verdana;font-size:11px" READONLY WRAP="off">
                    <CFIF IsDefined("var_cmdLineResults")>
                        <CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
                    </CFIF>
                </TEXTAREA></TD>
        </TR>
        <TR>
        	<TD>
                <B>Step 6.) - Generate end file on server.</B><BR>
                a.) <SPAN STYLE="cursor:hand;color:blue;text-decoration:underline" ONCLICK='document.getElementById("id_iframe_generateEndFeed").src = "admin_EBAYinventory_generateEndFeed.cfm"'>Generate</SPAN> the file and wait for results:
                <IFRAME SRC="blank.htm" ID="id_iframe_generateEndFeed" FRAMEBORDER="1" HEIGHT="100" WIDTH="400" SCROLLING="Auto" TITLE="File that was generated to be uploaded to ebay." VSPACE="5"></IFRAME><BR>
                b.) Make sure you see "(End of file.)" at the bottom.<BR>
                c.) <SPAN STYLE="color:red">Proceed only if the green Filename ends in a number greater than 0.</SPAN></TD>
        </TR>
        <FORM NAME="form_lasdf">
        <TR>
        	<TD>
                <B>Step 7.) - Download file from server.</B><BR>
                a.) Copy the green Filename from Step 6 results and paste it here:<BR>
                <INPUT TYPE="Text" VALUE="" ID="id_text_filename" NAME="text_asdf" STYLE="width:200"><BR>
                and also IM it to Tony.
        </FORM>
                <SCRIPT>
                function sourceTheIframe(){
                    var thePath = "admin_EBAYinventory_download.cfm?this_fileName=";
                    var theString = document.form_lasdf.text_asdf.value;
                    var theWholeThing = thePath + theString;
                    document.getElementById("id_iframe_download").src = theWholeThing;
                }</SCRIPT>
                b.) <SPAN STYLE="cursor:hand;color:blue;text-decoration:underline" ONCLICK="sourceTheIframe()">Save</SPAN> the file in your <SPAN STYLE="color:red">EI</SPAN> folder.
                <IFRAME SRC="blank.htm" ID="id_iframe_download" FRAMEBORDER="0" HEIGHT="1" WIDTH="1"></IFRAME></TD>
        </TR>
        <TR>
        	<TD>
                <B>Step 8.) - Upload file to ebay.</B><BR>
                a.) Go to <A HREF="javascript:openSC('http://bulksell.ebay.com/ws/eBayISAPI.dll?FileExchangeUploadForm','win_sc')">Upload New Listings, Updates and Inventory</A> on ebay. (Log in again if needed.)<BR>
                b.) Email address: <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="gmbilbao@gmail.com" STYLE="border:0px;font-family:tahoma;font-size:10px;padding:0px;width:110"><SPAN CLASS="smaller">(click to copy)</SPAN><BR>
                c.) File Location: Click the Browse button and find the file you downloaded in Step 7 above. Double-click on it so it appears in the box.<BR>
                d.) Click the Upload button.<BR>
                e.) Close the window.<BR></TD>
        </TR>
        <TR>
        	<TD>
                <B>Step 9.) - When BOTH emails are received, check results on ebay.</B><BR>
                a.) Go to Gmail inbox, check the boxes next to the following two emails:<BR>
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;from "fileexchange", subject: "eBay File Exchange Upload Successful"<BR>
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;from "fileexchange", subject: "eBay File Exchange Processing Successful"<BR>
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;then click the "Archive" button and close gmail.<BR>

                b.) Go to <A HREF="javascript:openSC('http://bulksell.ebay.com/ws/eBayISAPI.dll?FileExchangeUploadResults','win_sc')">View Upload Results</A> on ebay. (Log in again if needed.)<BR>
                c.) Click on the second "Download" link which is under the "Load Results Report**" column.
                d.) Click the "Open" button (not the "Save" button)<BR>
                e.) Confirm all items say "Success" in the "Status" column. (IM Tony any lines that say <BR>
                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"Failure.)<BR>
                d.) Close Ebay and Excel, then <A HREF="javascript:self.close()">close this window</A>.<BR>
                </TD>
        </TR>
    </TABLE>

