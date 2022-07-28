<!--- ==========================================================================

Template:           admin2.0_uploadCat1,2.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               Tony 12/06/16 5:15P Tuesday

Description:        mam's admin for uploading cat1 & cat2

Notes:              DEPRECATED before it even got started because upload from 
                    mam's was taking long and also got disconnected. AND 
                    because the files are already in the cloud so take them 
                    down at server with google drive (mam's)

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<HEAD>
    <TITLE>Upload Cats</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>TD{vertical-align:top;padding:5}
        INPUT{font-family:tahoma;font-size:11px}</STYLE>
    <SCRIPT>
        self.resizeTo(500,800);
        self.moveTo(0,0);
        function openAcenet(url,windoww){
            window.open(url,windoww,'width=770,height=550,screenX=500,screenY=0,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes');
        }
    </SCRIPT>
</HEAD>
<CFIF IsDefined("FORM.submit_uploadSOL")>

    <CFIF FORM.file_sol NEQ "">
        <CFSETTING requestTimeOut = "3000">
        <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm"><!---
        <CFINCLUDE TEMPLATE="admin_udf_createInvoiceNumber.inc"> --->

        <CFSET path_destinationFolder   = "Z:\cat1,2\">

        <!--- upload ---------------------------------------------------------->
        <CFFILE ACTION="UPLOAD" FILEFIELD="file_sol" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">

        <CFSET fileName_original        = "#CFFILE.serverFile#">
        <CFSET fileName_new             = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "HHmmss") & "_" & fileName_original>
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
        <cfparam name="message3" type="string" default="message3: ">
        <cfparam name="message4" type="string" default="message4: ">

        <!--- rename ---------------------------------------------------------->
        <CFFILE ACTION="RENAME" SOURCE="#path_destinationFile_old#" DESTINATION="#path_destinationFile_new#">
        <!--- read and insert/update ------------------------------------------>
        <CFFILE ACTION="READ" FILE="#path_destinationFile_new#" VARIABLE="file_todaysSOL">
    <CFELSE>
        <CFSET message = "<SPAN STYLE=color:red>No file was submitted!</SPAN> Tell Tony.">
    </CFIF>
        <CFOUTPUT>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" STYLE="position:absolute;top:10;left:10">
                <TR>
                    <TD NOWRAP STYLE="font-size:12px">
                        <B>Step 5.) </B><br>Click on results below and IM to Tony:  </TD>
                </TR>
                <TR>
                    <TD ONCLICK="copyToClipBoard(id_textToCopy);this.style.backgroundColor='FFFFCC'" STYLE="font-size:12px">
                        #DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "hh:mm tt")#<BR><BR>
                        #message#<BR>
                        #message2#</TD>
                </TR>
                <TR>
                    <TD><BR>
                        <A HREF=?>click here to start over</A></TD>
                </TR>
            </TABLE>
        </CFOUTPUT>
<CFELSE>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
        <TR>
            <TD CLASS="header">
                Upload Cats</TD>
        <TR>
            <FORM ENCTYPE="multipart/form-data" METHOD="post">
            <TD>
                <B>Step 4.)</B><BR><!--- 
                a.) Copy this: c:\temp\ <BR> --->
                a.) Click the "Choose File" button below, <BR>
                then double-click on:
                <OL>
                    <LI>1st Time: Favorites\Google Drive\BHS\Category 2\<span style=color:blue>WFServlet.csv</span>
                    <LI>2nd Time: Favorites\Google Drive\BHS\Category 1\10-46.xlsx
                    <LI>3nd Time: Favorites\Google Drive\BHS\Category 1\50-94.xlsx
                </OL>
                <INPUT TYPE="file" NAME="file_sol" STYLE="width:400"><BR><BR><BR>
                b.) Click the button below and wait for results.<BR>
                <INPUT TYPE="Submit" NAME="submit_uploadSOL" VALUE="Upload now." ONCLICK="this.value='Please wait, gracias.';">
                <BR><BR>
                c.)</TD>
            </TD>
            </FORM>
        </TR>

        <TR>
            <TD>Confirm all 3 files on the list are green and start with today's date (yymmdd_):
            <BR><BR>

            <CFSET now_date = DateFormat(Now(),"yymmdd")>
            <CFDIRECTORY ACTION="LIST" DIRECTORY="Z:\cat1,2\" NAME="fileList_HSDs" SORT="<!---datelastmodified--->Name DESC" TYPE="file">
            <CFOUTPUT QUERY="fileList_HSDs">
                <CFIF FindNoCase(now_date,  name ,  1)>
                    <SPAN STYLE="color:green">#name#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
                <CFELSE>
                    <SPAN STYLE="color:red">#name#, #NumberFormat(Round(size / 1000),0)#k</SPAN><BR>
                </CFIF>
            </CFOUTPUT></TD>
        </TR>
    </TABLE>
</CFIF>

