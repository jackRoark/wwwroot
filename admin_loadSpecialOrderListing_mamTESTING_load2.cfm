<!--- ==========================================================================

Template:           admin_loadStatement.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               11/15/2004

Description:

Notes:              PastCurr
                    chr(9) is tab
                    chr(10) is line feed
                    chr(13) is carriage return

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFSETTING requestTimeOut = "3000">

<CFSET thisFullPath2  = "E:\sites\buyHardwareSupplies\acenet\specialOrderListing">
<CFDIRECTORY ACTION="LIST" directory="#thisFullPath2#" name="list_files" SORT="asc">

<TITLE>SOL-load2</TITLE>
<STYLE>
    BODY, TD{font-family:tahoma;font-size:11px}
</STYLE>
<BODY>

<CFOUTPUT QUERY="list_files">
    <A HREF="admin_loadSpecialOrderListing_mamTESTING.cfm?latestFileName=#list_files.name#" target=blank>#list_files.name#</A> - #list_files.dateLastModified#<BR>
</CFOUTPUT>