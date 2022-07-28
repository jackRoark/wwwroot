<PRE> ==========================================================================

Template:           dropCreate_tb_forEbay2.0_desc.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               ebay 2.0
Date:               7/26/18 2:29P Thursday

Description:        store full descriptions that are built in description.cfm

Notes:              DEPRECATED see description.cfm                                                                   
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<cfset startTime = getTickCount() />
<CFIF IsDefined("FORM.dropCreateInsert")>
    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_forEbay20_desc', 'U') IS NOT NULL
          DROP TABLE tb_forEbay20_desc; 

        CREATE TABLE tb_forEbay20_desc(
            vc_sku  varchar (8),
            vc_desc varchar (max)
        )

        INSERT INTO tb_forEbay20_desc (vc_sku)
        SELECT DISTINCT vc_sku
        FROM tb_forEbay20

    </CFQUERY>
</CFIF>




<FORM method="post">
    <INPUT type="submit" name="dropCreateInsert" value="dropCreateInsert tb_forEbay20_desc">
</FORM>

<cfoutput>That took #(getTickCount()-startTime)#ms!</cfoutput>
