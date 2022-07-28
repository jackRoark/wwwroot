<!--- ==========================================================================

Template:           admin_itemNote.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/28/2011 

Description:        for mam to update item notes and displaying when she's 
                    doing NW

Notes:              for now, using: 
                    C:\_\currentProjects2015\aws\SQLcode\rakuten2.0\updateItemNote.sql

                    see api_productGet.cfm, api_operationsGet.cfm for form and 
                    api_productGet.cfm for keeping current sku in box

                    see also: updateItemNote.sql
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>


    <HEAD>
    <TITLE>Item Note</TITLE>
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
                Item Note (itemNote)</TD>
        <TR>
            <TD>
                This admin is used to look up, update, or insert Item Notes.</TD>
        </TR>
        <TR>
            <TD>
                <B>lorem ipsum</B><BR></TD>
        </TR>
    </TABLE>

<CFPARAM NAME="FORM.inputName_sku" TYPE="string" DEFAULT="5005869" MAXLENGTH="55">


<FORM method="post">
    <CFOUTPUT>
        <INPUT type="text" name="inputName_sku" value="#FORM.inputName_sku#" ONCLICK="this.select()" STYLE="WIDTH:100">
        <INPUT type="submit" name="engage" value="#thisTemplate#">
        <A HREF="#thisTemplate#">#thisTemplate#</A>
    </CFOUTPUT>
</FORM>

<CFIF IsDefined("FORM.engage")>
    <CFQUERY NAME="q_itemNote" DATASOURCE="#application.bhs_inventory1#">
        SELECT vc_AceStockNumber, vc_itemNote, dt_updatedItemNote
        FROM tb_detail2
        WHERE vc_AceStockNumber = '#FORM.inputName_sku#'
    </CFQUERY>
    <CFOUTPUT query="q_itemNote">
        sku: #vc_AceStockNumber#<BR>
        date: <TEXTAREA>#vc_itemNote#</TEXTAREA><BR>
        dt_updatedItemNote: #vc_AceStockNumber#<BR>
    </CFOUTPUT>
<CFELSE>
    nothing submitted yet
</CFIF>







    