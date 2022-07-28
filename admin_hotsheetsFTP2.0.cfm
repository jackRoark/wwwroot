<!--- ==========================================================================

Template:           admin_hotsheetsFTP2.0.cfm
					admin_hotsheetsFTP.cfm (original)
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               1/28/2008
					2/11/17 9:59A Saturday

Description:        gets hotsheets from ace via FTP and renames and processes
					them

					Z:\hotsheets\received\HS\AIEHFILE            
					Z:\hotsheets\received\HS\EHTS_EVND_EHT2_ERTL 
					Z:\hotsheets\received\INV\EHTS_EVND_EHT2_ERTL\done
					Z:\hotsheets\received\INV\EINV
					Z:\hotsheets\received\INV\INVTFILE

Notes:              1.) download from acenet and put here:
							Z:\hotsheets\received\HS\file0001.mbx  (AIEHFILE           -formerly HST )
							Z:\hotsheets\received\HS\file0002.mbx  (EHTS_EVND_EHT2_ERTL-formerly HSD )
							Z:\hotsheets\received\INV\file0003.mbx (EINV               -formerly INVD)
							Z:\hotsheets\received\INV\file0004.mbx (INVTFILE           -formerly INVT)
					2.) copy (and rename) to here:
							Z:\hotsheets\received\HS\AIEHFILE\AIEHFILE_[dateAndTime]_file0001.mbx
							Z:\hotsheets\received\HS\Z:\hotsheets\received\INV\INVTFILE\EHTS_EVND_EHT2_ERTL_[dateAndTime]_file0002.mbx
							Z:\hotsheets\received\INV\EINV\EINV_[dateAndTime]_file0001.mbx  
							Z:\hotsheets\received\INV\INVTFILE\INVTFILE_[dateAndTime]_file0002.mbx
					3.) process only the EHTS_EVND_EHT2_ERTLs with:
							admin_hotsheetsResults2.0.cfm
					4.) move to here:
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\EHTS_EVND_EHT2_ERTL\done\HSD_[dateAndTime]_file0002.mbx
						and log here:
							Z:\hotsheets\received\HS\EHTS_EVND_EHT2_ERTL\logs\log__EHTS_EVND_EHT2_ERTL_[dateAndTime]_file0002.html

					5.) see also E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\commands\howItWorks.txt
								 C:\_\currentProjects2017\hotsheets\howItWorks_sFTP.txt

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(), "HHMMSS")><!---
<CFSET path_log             = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\pickupLog_HS.txt"> --->


<CFSET dir_hotsheets = "C:\Z\hotsheets\received">
<CFSET path_hs_T_original   = dir_hotsheets & "\HS\file0001.mbx"																					 >
<CFSET path_hs_D_original   = dir_hotsheets & "\HS\file0002.mbx"																					 >
<CFSET path_hs_T_copy       = dir_hotsheets & "\HS\AIEHFILE\"            & "AIEHFILE_"             & now_date & "_" & now_time & "_" & "file0001.mbx">
<CFSET path_hs_D_copy       = dir_hotsheets & "\HS\EHTS_EVND_EHT2_ERTL\" & "EHTS_EVND_EHT2_ERTL__" & now_date & "_" & now_time & "_" & "file0002.mbx">
<CFSET path_inv_D_original  = dir_hotsheets & "\INV\file0003.mbx"        									                                         >
<CFSET path_inv_T_original  = dir_hotsheets & "\INV\file0004.mbx"        									                                         >
<CFSET path_inv_D_copy      = dir_hotsheets & "\INV\EINV\"               & "EINV_"                 & now_date & "_" & now_time & "_" & "file0003.mbx">
<CFSET path_inv_T_copy      = dir_hotsheets & "\INV\INVTFILE\"           & "INVTFILE_"             & now_date & "_" & now_time & "_" & "file0004.mbx">

<HEAD>
	<TITLE>HOT</TITLE>
	<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
	<STYLE>
		BODY{background-color:white }
		TD{vertical-align:top;padding:5}
		INPUT,.smallLink{font-family:tahoma;font-size:11px;font-weight:normal}</STYLE>
	<SCRIPT>
		self.resizeTo(500,900);
		self.moveTo(0,0);
		function openSC(url,windoww){
			window.open(url,windoww,'width=770,height=550,screenX=500,screenY=0,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
		}
	</SCRIPT>
</HEAD>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
	<TR>
		<TD CLASS="header">
			Hotsheets sFTP (HOT) <SPAN class="smallLink"><A HREF='admin_hotsheetsFTP2.0.cfm'>reload this window</A></SPAN></TD>
	<TR>
		<TD>
			This admin is used to get today's hotsheets from acenet to update data on items.</TD>
															

	<TR>
		<TD>
			<B>Step 1.) - Download Hotsheets</B><BR>
			a.) <A HREF="?execute">Run FTP command</A> to download hotsheets from acenet.<BR>
			<CFIF IsDefined("URL.execute")>
				<CFEXECUTE <!--- 
					NAME="c:\WINDOWS\system32\cmd.exe"  --->
					NAME="C:\Z\hotsheets\commands\Ace_Pickup_Files_with_psftp.cmd" <!--- 
					ARGUMENTS="/c Z:\hotsheets\commands\Ace_Pickup_Files_with_psftp.cmd"  --->
					TIMEOUT="600" 
					VARIABLE="var_cmdLineResults"
				>
				</CFEXECUTE><!---
				<TEXTAREA STYLE="width:400;height:100;"><CFDUMP VAR="#var_cmdLineResults#"></TEXTAREA> --->
			</CFIF>


			<!---
			<SPAN STYLE="color:gray">
			b.) Look for "   " at the end of this text box:</SPAN><BR>
			<TEXTAREA STYLE="width:400;height:100;font-familiy:verdana;font-size:11px" READONLY WRAP="off">
				<CFIF IsDefined("var_cmdLineResults")>
					<CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
				</CFIF>
			</TEXTAREA><BR><BR>
			<SPAN STYLE="color:gray">c.) Look for today's date, then "asdf":</SPAN><BR>
			<TEXTAREA STYLE="width:400;height:100;font-familiy:verdana;font-size:11px" READONLY WRAP="off">
				<CFIF IsDefined("var_cmdLineResults")>
					<CFFILE ACTION="READ" FILE="#path_log#" VARIABLE="var_entireFile">
					<CFOUTPUT>#var_entireFile#</CFOUTPUT>
				</CFIF>
			</TEXTAREA><BR> ---><BR>
			b.) Make sure first two files are green and have today's today date (yy/mm/dd):<BR>
			<DIV ALIGN="center" STYLE="padding:15">
			<DIV ALIGN="left" STYLE="padding:0">
				<CFDIRECTORY ACTION="LIST" DIRECTORY="#dir_hotsheets#\HS\" NAME="fileList_file0002" SORT="datelastmodified ASC" TYPE="file">
				<CFOUTPUT QUERY="fileList_file0002" MAXROWS="5">
					<CFIF FindNoCase(now_date, DateFormat(dateLastModified,"yymmdd"),1)>
						<CFIF NumberFormat(Round(size / 1000),0) GT 1000>
							<SPAN style=color:red;font-weight:bold>The file is too large!  Tell Tony before proceeding!</SPAN><br />
						</CFIF>
						<SPAN STYLE="color:green">#name#, #DateFormat(dateLastModified,"yy/mm/dd")#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
					<CFELSE>
						<SPAN STYLE="color:red">#name#, #DateFormat(dateLastModified,"yy/mm/dd")#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
					</CFIF>
				</CFOUTPUT>
			</DIV>
			</DIV></TD>
	</TR>
	<TR>
		<TD>
			<B>Step 2.) - Copy & Rename Files</B><BR>
			a.) Automatically <A HREF="?copyRename">copy and rename</A> the files on the server.<BR>
			b.) Confirm first file on the list is green and has today's today date (yymmdd):<BR>
			<DIV ALIGN="center" STYLE="padding:15">
			<DIV ALIGN="left" STYLE="padding:0">
				<CFIF IsDefined("URL.copyRename")>
					<CFFILE ACTION="COPY" SOURCE="#path_hs_T_original#" DESTINATION="#path_hs_T_copy#" NAMECONFLICT="ERROR">
					<CFFILE ACTION="COPY" SOURCE="#path_hs_D_original#" DESTINATION="#path_hs_D_copy#" NAMECONFLICT="ERROR">
					<CFFILE ACTION="COPY" SOURCE="#path_inv_D_original#" DESTINATION="#path_inv_D_copy#" NAMECONFLICT="ERROR">
					<CFFILE ACTION="COPY" SOURCE="#path_inv_T_original#" DESTINATION="#path_inv_T_copy#" NAMECONFLICT="ERROR">
				</CFIF>
				<CFDIRECTORY ACTION="LIST" DIRECTORY="#dir_hotsheets#\HS\EHTS_EVND_EHT2_ERTL\" NAME="fileList_HSDs" SORT="<!---datelastmodified--->Name DESC" TYPE="file">
				<CFOUTPUT QUERY="fileList_HSDs">
					<CFIF FindNoCase(now_date,  name ,  1)>
						<SPAN STYLE="color:green">#name#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
					<CFELSE>
						<SPAN STYLE="color:red">#name#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
					</CFIF>
				</CFOUTPUT>
			</DIV>
			</DIV></TD>
	</TR>
	<TR>
		<TD>
			<B>Step 3.) - Process the Hotsheet</B><BR>
			a.) Process the file by clicking on it:<BR>
			<DIV ALIGN="center" STYLE="padding:15">
			<DIV ALIGN="left" STYLE="padding:0">
				<CFOUTPUT QUERY="fileList_HSDs">
					<A HREF="?hotsheetFile=#name#">#name#, #NumberFormat(Round(size / 1000),0)#k</A><BR>
				</CFOUTPUT>
			</DIV>
			</DIV><BR>
			b.) Wait for a table to appear below (may take several minutes to load). The<BR>
			last line will say "done".<BR>
			<IFRAME
				SRC="admin_hotsheetsResults2.0.cfm<CFIF IsDefined("URL.hotsheetFile")>?hotsheetFile=<CFOUTPUT>#URL.hotsheetFile#</CFOUTPUT></CFIF>"
				NAME="ID_iframe"
				ID="ID_iframe"
				STYLE="width:400;height:100;">((<BR><BR>&nbsp;))
			</IFRAME><BR><!---
			c.) Confirm that the first file on the list below is the one you click on above:<BR>        --->
			</TD>
	</TR>
	<TR>
		<TD>
			<B>Step 4.) - Archive the Hotsheet</B><BR>
			a.) Archive the file by clicking on it:<BR>
			<DIV ALIGN="center" STYLE="padding:15">
			<DIV ALIGN="left" STYLE="padding:0">
				<CFDIRECTORY ACTION="LIST" DIRECTORY="#dir_hotsheets#\HS\EHTS_EVND_EHT2_ERTL\" NAME="fileList_toBeArchived" SORT="datelastmodified DESC" TYPE="file">
				<CFOUTPUT QUERY="fileList_toBeArchived">
					<A HREF="?archive&fileToBeArchived=#name#">#name#, #NumberFormat(Round(size / 1000),0)#k</A><BR>
				</CFOUTPUT>
			</DIV>
			</DIV>
			<CFIF IsDefined("URL.archive")>
				<CFSET path_hs_this = "#dir_hotsheets#\HS\EHTS_EVND_EHT2_ERTL\" & URL.fileToBeArchived>
				<CFFILE ACTION="MOVE" SOURCE="#path_hs_this#" DESTINATION="#dir_hotsheets#\HS\EHTS_EVND_EHT2_ERTL\done\" NAMECONFLICT="ERROR">
				<CFLOCATION URL="admin_hotsheetsFTP2.0.cfm" ADDTOKEN="No">
			</CFIF>


			b.) Confirm file was archived. It should be green and have today's date (yymmdd):<BR>
			<DIV ALIGN="center" STYLE="padding:15">
			<DIV ALIGN="left" STYLE="padding:0">
				Archived Files<BR>
				<CFDIRECTORY ACTION="LIST" DIRECTORY="#dir_hotsheets#\HS\EHTS_EVND_EHT2_ERTL\done\" NAME="fileList_archived" SORT="datelastmodified DESC" TYPE="file">
				<CFOUTPUT QUERY="fileList_archived" MAXROWS="15">
					<CFIF FindNoCase(now_date,  name ,  1)>
						<SPAN STYLE="color:green">#name#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
					<CFELSE>
						<SPAN STYLE="color:red">#name#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
					</CFIF>
				</CFOUTPUT>

			</DIV>
			</DIV></TD>
	</TR>
</TABLE>