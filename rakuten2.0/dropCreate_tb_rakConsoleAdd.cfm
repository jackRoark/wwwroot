<PRE> ==========================================================================

Template:           dropCreate_tb_rakConsoleAdd.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rakuten 2.1
Date:               9/13/18 4:29A Thursday

Description:        abandoning ftp and doing console

Notes:              ...because can't use html in desc in ftp feed  
                    6/01/19 7:24A Saturday
                    now it for API
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<cfset startTime = getTickCount() />
<CFIF IsDefined("FORM.dropCreate_tb_rakConsoleAdd")>
    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_rakConsoleAdd', 'U') IS NOT NULL
          DROP TABLE tb_rakConsoleAdd; 

        CREATE TABLE tb_rakConsoleAdd(

            vc_sku                       varchar(8),
            
            sku                          char   (10), --vc_skuAlias
            base_SKU                     char   (10), --vc_skuAlias
            name                         varchar(255),
            description_1                varchar(max),
            price                        smallmoney,
            rakuten_product_category_id  varchar(10),
            brand                        varchar(100),
            gtin_value                   varchar(14),
            manufacturer                 varchar(50),
            manufacturer_part_number     varchar(50),
            quantity                     smallint,
            weight                       decimal (8,2),
            vc_HTMLtitle                 varchar(max),
            vc_HTMLromance               varchar(max),
            vc_HTMLfeatures              varchar(max),
            vc_HTMLsoldAs                varchar(max),
            vc_HTMLbullets               varchar(max)
        )

        INSERT INTO tb_rakConsoleAdd (vc_sku)

        -- from  "what to list, LT 50 lb, LT 48 in.sql"
        SELECT  DISTINCT vc_sku
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- --temp ebay

--     FROM tb_forEbay20
--     WHERE vc_categoryIDviaUPC = 'countIs0'
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^


        --normally        
        FROM tb_temp_whatTOList
/*
        --vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
        --what's already there (for adding new only?)
        DELETE safetyIsOn
        FROM tb_temp_whatToList WHERE 
        vc_sku IN (
            SELECT vc_sku
            FROM tb_rakConsoleAdd_181118
        )

        --so what's new?
        SELECT vc_sku
        FROM tb_temp_whatToList tbwtl
        WHERE NOT EXISTS(
            SELECT top 1 *
            FROM tb_rakConsoleAdd_181118  tbr
            WHERE tbwtl.vc_sku = tbr.vc_sku
        )

        --delete what rak doesn't like (see...)
        --^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
*/


    </CFQUERY>
    <cfoutput><B>That took #(getTickCount()-startTime)#ms!</B></cfoutput>
</CFIF>
 



<FORM method="post">
    <INPUT type="submit" name="dropCreate_tb_rakConsoleAdd" >
</FORM>

 