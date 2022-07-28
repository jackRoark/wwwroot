<!--- ==========================================================================

Template:       admin_EBAYinventory_generateAddFeed.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 6/21/14 10:41P Saturday

Description:    for uploading new items

Notes:          generate feed, then updload

=========================================================================== --->

<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">

<CFQUERY NAME="q_feedItems" DATASOURCE="#application.bhs_inventory1#"<!---  maxrows="10" --->>        
    SELECT *
    FROM tb_feed_ebay_columns
    WHERE [*Category] IS NOT NULL
</CFQUERY>
    
    
<CFSAVECONTENT VARIABLE="thisGeneratedContent">
    <CFOUTPUT>#Replace(q_feedItems.columnList,",","#chr(9)#","all")##chr(13)##chr(10)#</CFOUTPUT> 
    <CFOUTPUT>#q_feedItems.[*ACTION(SITEID=US|COUNTRY=US|CURRENCY=USD|VERSION=745)]#</CFOUTPUT>
</CFSAVECONTENT>

<CFDUMP VAR="#thisGeneratedContent#">

<CFEXIT>
<CFSET date = DateFormat(Now(),"yymmdd")>
<CFSET time = TimeFormat(Now(), "hhmmss")>
<CFSET records = "#q_feedItems.RecordCount#">        
<CFSET writeToFileName = "E:\sites\buyHardwareSupplies\marketing\ebay\add\ebay_add__" & date & "_" & time & "_" & records & ".txt">
<CFFILE ACTION="WRITE" FILE="#writeToFileName#" OUTPUT="#thisGeneratedContent#" ADDNEWLINE="yes">


<SPAN STYLE="font-family:tahoma;font-size:11px">
The following file was created:<BR><BR>
<CFOUTPUT>
    <B>Filename</B>: <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="ebay_end__#date#_#time#_#records#.csv" STYLE="border:0px;font-family:tahoma;font-size:11px;padding:0px;width:180;color:green"><SPAN STYLE="font-size:10px">(click to copy)</SPAN><BR><BR>
    <B>Qty</B>: #records#<BR><BR>    
    <B>Contenet</B>:<PRE>#thisGeneratedContent#</PRE>
    (End of file.)
</CFOUTPUT>
</SPAN>