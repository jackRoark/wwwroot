<!--- ==========================================================================

Template:           admin_hotsheetsFTP.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               1/28/2008

Description:        gets hotsheets from ace via FTP and renames and processes
					them

Notes:              1.) download from acenet and put here:
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\file0001.mbx
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\file0002.mbx
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\file0001.mbx
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\file0002.mbx
					2.) copy (and rename) to here:
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSTs\HST_[dateAndTime]_file0001.mbx
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\HSD_[dateAndTime]_file0002.mbx
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\INVD_[dateAndTime]_file0001.mbx  (did I mean to prefix with INVT instead of INVD?)-->no, there's one of each
					3.) process only the HSDs with:
							admin_hotsheetsResults.cfm
					4.) move to here:
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\done\HSD_[dateAndTime]_file0002.mbx
						and log here:
							E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\logs\log__HSD_[dateAndTime]_file0002.html

					5.) see also E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\commands\howItWorks.txt

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET now_date = DateFormat(Now(),"yymmdd")>
<CFSET now_time = TimeFormat(Now(), "HHMMSS")><!---
<CFSET path_log             = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\pickupLog_HS.txt"> --->
<CFSET path_hs_T_original   = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\file0001.mbx">
<CFSET path_hs_D_original   = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\file0002.mbx">
<CFSET path_hs_T_copy       = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSTs\" & "HST_" & now_date & "_" & now_time & "_" & "file0001.mbx">
<CFSET path_hs_D_copy       = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\" & "HSD_" & now_date & "_" & now_time & "_" & "file0002.mbx">
<CFSET path_inv_D_original  = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\file0001.mbx">
<CFSET path_inv_T_original  = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\file0002.mbx">
<CFSET path_inv_D_copy      = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\" & "INVD_" & now_date & "_" & now_time & "_" & "file0001.mbx">
<CFSET path_inv_T_copy      = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\INV\" & "INVT_" & now_date & "_" & now_time & "_" & "file0002.mbx">

<HEAD>
	<TITLE>HOT</TITLE>
	<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
	<STYLE>
		BODY{background-color:seashell}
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
			Hotsheets FTP (HOT) <SPAN class="smallLink"><A HREF='admin_hotsheetsFTP.cfm'>reload this window</A></SPAN></TD>
	<TR>
		<TD>
			This admin is used to get today's hotsheets from acenet to update data on items.</TD>
															

	<TR>
		<TD>
			<B>Step 1.) - Download Hotsheets</B><BR>
			<SPAN STYLE="color:gray"> a.) <A HREF="?execute"><!--- <A HREF="javascript:alert('tony will do this step until further notice')"> --->Run FTP command</A> to download hotsheets from acenet.<BR>
			</SPAN><CFIF IsDefined("URL.execute")>
				<CFEXECUTE NAME="c:\WINDOWS\system32\cmd.exe" ARGUMENTS="/c E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\commands\FTPPROD_BOTH.cmd 2>&1" TIMEOUT="600" VARIABLE="var_cmdLineResults">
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
				<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\" NAME="fileList_file0002" SORT="datelastmodified ASC" TYPE="file">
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
				<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\" NAME="fileList_HSDs" SORT="<!---datelastmodified--->Name DESC" TYPE="file">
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
			b.) Confirm that a table appears below (may take several minutes to load):<BR>
			<IFRAME
				SRC="admin_hotsheetsResults.cfm<CFIF IsDefined("URL.hotsheetFile")>?hotsheetFile=<CFOUTPUT>#URL.hotsheetFile#</CFOUTPUT></CFIF>"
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
				<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\" NAME="fileList_toBeArchived" SORT="datelastmodified DESC" TYPE="file">
				<CFOUTPUT QUERY="fileList_toBeArchived">
					<A HREF="?archive&fileToBeArchived=#name#">#name#, #NumberFormat(Round(size / 1000),0)#k</A><BR>
				</CFOUTPUT>
			</DIV>
			</DIV>
			<CFIF IsDefined("URL.archive")>
				<CFSET path_hs_this = "E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\" & URL.fileToBeArchived>
				<CFFILE ACTION="MOVE" SOURCE="#path_hs_this#" DESTINATION="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\done\" NAMECONFLICT="ERROR">
				<CFLOCATION URL="http://buyhardwaresupplies.com/admin_hotsheetsFTP.cfm" ADDTOKEN="No">
			</CFIF>


			b.) Confirm file was archived:<BR>on the list is green and has today's today date (yymmdd):<BR>
			<DIV ALIGN="center" STYLE="padding:15">
			<DIV ALIGN="left" STYLE="padding:0">
				Archived Files<BR>
				<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\buyHardwareSupplies\acenet\hotsheets\aceFTP\fromAceFTP\HS\HSDs\done\" NAME="fileList_archived" SORT="datelastmodified DESC" TYPE="file">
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