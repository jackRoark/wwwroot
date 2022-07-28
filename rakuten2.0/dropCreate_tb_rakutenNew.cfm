<PRE> ==========================================================================

Template:           dropCreate_tb_forEbay2.0.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               ebay 2.0
Date:               4/14/18 9:59A Saturday

Description:        for getting all data together to build json from

Notes:              some columns just gonna pull from tb_forAmz
                    remember to dropCreate_tb_forAMZ.cfm first
                    from: C:\_\currentProjects2015\aws\SQLcode\ebay2.0\omtext2.0_TESTING.sql
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<cfset startTime = getTickCount() />
<CFIF IsDefined("FORM.dropCreateInsert")>
    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_forEbay20', 'U') IS NOT NULL
          DROP TABLE tb_forEbay20; 

        CREATE TABLE tb_forEbay20(

/*from amz*/vc_sku                varchar   (7), /*from amz*/
/*from amz*/vc_skuAlias           varchar  (20),

/*from amz*/dc_ItemDimensionsL    decimal (4,1),--actual, unless correction needed, see "all dimensions.sql"
/*from amz*/dc_ItemDimensionsW    decimal (4,1),
/*from amz*/dc_ItemDimensionsH    decimal (4,1),
/*from amz*/dc_ItemDimensionsM    decimal (8,4),

            si_omsPerTHIScase         smallint     ,    

            vc_title_original     varchar (200),
            vc_title_fixedOver80  varchar (200),
            vc_title_fixedUnder80 varchar (200),
            omtext1               varchar (200),
            omtext2               varchar (200),

            vc_mfg                varchar(20)  ,--real, 
/*from amz*/vc_Brand              varchar(100) ,
/*from amz*/vc_shortDesc          varchar(50),

            vc_UPC12              char     (12), 
/*from amz*/vc_GTIN14             char     (14),
/*from amz*/vc_EAN13              char     (13),

/*from amz*/vc_Manufacturer       varchar  (100),

            vc_categoryID         varchar(10)

        )

        INSERT INTO tb_forEbay20 (vc_sku)

            SELECT DISTINCT tb4.vc_sku
            FROM tb_detail4 tb4, tb_detail6 tb6, tb_detail2 tb2 /*tablesample(50 percent)*/, tb_forAMZ tba
            WHERE tb4.vc_sku = tb6.vc_sku   
            AND   tb6.vc_sku = tb2.vc_AceStockNumber
            AND   tb2.vc_AceStockNumber = tba.vc_sku
            AND  (tb2.si_casePack > 1 OR tb4.si_om > 1)
            AND   tb2.vc_uom  <> ''
            AND (
                    (
                        tb4.si_om > 1 
                        AND
                        CONVERT(DECIMAL(10,4),tb4.dc_weight) < 50
                    )
                    OR
                    (
                        tb4.si_om = 1 
                        AND
                        CONVERT(DECIMAL(10,4),tb4.dc_weight) * tb2.si_casePack/tb4.si_om < 50
                    )                                                   <!--- ^^^ why are you dividing by om if it's 1? --->
                )
            AND (dc_length < 48) AND (dc_width < 48) AND (dc_height < 48)
    </CFQUERY>
</CFIF>
 



<FORM method="post">
    <INPUT type="submit" name="dropCreateInsert" >
</FORM>

<cfoutput>That took #(getTickCount()-startTime)#ms!</cfoutput>
 