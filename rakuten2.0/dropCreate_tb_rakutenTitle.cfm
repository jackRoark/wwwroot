<PRE> ==========================================================================

Template:           dropCreate_tb_rakutenTitle.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rakuten 2.0
Date:               9/03/18 2:17P Monday

Description:        intermediary table for creating title, to not have to fuck 
                    with the ebay table

Notes:              
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<cfset startTime = getTickCount() />
<CFIF IsDefined("FORM.dropCreate_tb_rakutenTitle")>


    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_rakutenTitle', 'U') IS NOT NULL
          DROP TABLE tb_rakutenTitle; 

        CREATE TABLE tb_rakutenTitle(

            [vc_sku]              varchar(8),

            vc_title_original     varchar (200),
            vc_title_fixedOver80  varchar (200),<!--- 
            vc_title_fixedUnder80 varchar (200), --->
            omtext1               varchar (200),
            omtext2               varchar (200),

            vc_mfg                varchar(20),
            si_omsPerTHIScase     smallint
        )

        INSERT INTO tb_rakutenTitle (vc_sku)
        SELECT vc_sku        
        FROM tb_rakConsoleAdd
    </CFQUERY>


</CFIF>
 


<FORM method="post">
    <INPUT type="submit" name="dropCreate_tb_rakutenTitle">
</FORM>

<cfoutput>That took #(getTickCount()-startTime)#ms!</cfoutput>









