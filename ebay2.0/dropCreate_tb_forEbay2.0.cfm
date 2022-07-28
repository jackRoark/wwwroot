<PRE> ==========================================================================

Template:           dropCreate_tb_forEbay2.0.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               ebay 2.0
Date:               4/14/18 9:59A Saturday

Description:        for getting all data together to build json from

Notes:              some columns just gonna pull from tb_forAmz
                    remember to dropCreate_tb_forAMZ.cfm first
                    from: C:\_\currentProjects2015\aws\SQLcode\ebay2.0\omtext2.0_TESTING.sql
                    from: dropCreate_tb_rakConsoleAdd.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<cfset startTime = getTickCount() />
<CFIF IsDefined("FORM.dropCreateInsert")>
    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_forEbay20', 'U') IS NOT NULL
          DROP TABLE tb_forEbay20; 


CREATE TABLE [dbo].[tb_forEbay20](

    [vc_sku] [varchar](7) NULL,
    [vc_skuAlias] [varchar](20) NULL,

    [dc_ItemDimensionsL] [decimal](4, 1) NULL,
    [dc_ItemDimensionsW] [decimal](4, 1) NULL,
    [dc_ItemDimensionsH] [decimal](4, 1) NULL,
    [dc_ItemDimensionsM] [decimal](8, 4) NULL,

    [si_omsPerTHIScase] [smallint] NULL,

    [vc_title_original] [varchar](200) NULL,
    [vc_title_fixedOver80] [varchar](200) NULL,
    [vc_title_fixedUnder80] [varchar](200) NULL,
    [omtext1] [varchar](200) NULL,
    [omtext2] [varchar](200) NULL,

    [vc_mfg] [varchar](20) NULL,
    [vc_Brand] [varchar](100) NULL,
    [vc_shortDesc] [varchar](50) NULL,

    [vc_UPC12] [char](12) NULL,
    [vc_GTIN14] [char](14) NULL,
    [vc_EAN13] [char](13) NULL,

    [vc_Manufacturer] [varchar](100) NULL,
    [vc_categoryID] [varchar](10) NULL,
    
    [vc_statusCode] [varchar](31) NULL,
    [dt_statusCode_spaceTime] [datetime] NULL,
    [vc_offer_statusCode] [varchar](20) NULL,
    [dt_offer_spaceTime] [datetime] NULL,
    [vc_offer_offerID] [varchar](20) NULL,
    [vc_publish_statusCode] [varchar](20) NULL,
    [dt_publish_spaceTime] [datetime] NULL,
    [vc_publish_listingID] [varchar](20) NULL,
    [sm_cqdRetail] [smallmoney] NULL,
    [vc_bulkPQ_statusCode] [varchar](20) NULL,
    [dt_bulkPQ_spaceTime] [datetime] NULL,
    [vc_categoryIDviaUPC] [varchar](20) NULL,
    [si_categoryCount] [smallint] NULL
)


        INSERT INTO tb_forEbay20 (vc_sku)

        SELECT  DISTINCT vc_sku
        FROM tb_temp_whatTOList

        --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
        --delete to stay under minimum

        --cost, cubic
        DELETE
        FROM tb_forEbay20 WHERE
         vc_sku  IN (
            SELECT vc_sku
            FROM tb_detail4
            WHERE si_om * sm_eachCost > 200
               OR si_om * sm_eachCost > 200
               OR dc_cubic            > 8
        )

        -- tb_classesNotUsed_ebay
        DELETE
        FROM tb_forEbay20 WHERE
         vc_sku  IN (
            SELECT vc_sku
            FROM tb_detail4
            INNER JOIN  
            (
                SELECT ch_classID,ch_productGroupID
                FROM tb_classesNotUsed_ebay
                WHERE ch_productGroupID IS NOT NULL
            ) AS notUsed
            ON  notUsed.ch_classID        = tb_detail4.ch_merchClass
            AND notUsed.ch_productGroupID = tb_detail4.ch_prodGroup
        )

        --what's currently zero
        DELETE  tbe --SELECT tbe.vc_sku --2 sec/4 sec
        FROM 
            tb_forEbay20 tbe
        INNER JOIN
            tb_detail4 tb4a
        ON
            tbe.vc_sku = tb4a.vc_sku
        WHERE 
            EXISTS(
                SELECT vc_sku
                FROM tb_detail4 tb4b
                WHERE tb4a.vc_sku = tb4b.vc_sku
                GROUP BY vc_sku
                HAVING MAX(si_rscQty) = 0 
            )

        --delete xmas shit

        
        --^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^      
    </CFQUERY>
</CFIF>
 



<FORM method="post">
    <INPUT type="submit" name="dropCreateInsert" >
</FORM>

<cfoutput>That took #(getTickCount()-startTime)#ms!</cfoutput>
 