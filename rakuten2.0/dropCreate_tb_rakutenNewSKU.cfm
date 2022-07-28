<PRE> ==========================================================================

Template:           dropCreate_tb_rakutenNewSKU.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rakuten 2.0
Date:               8/31/18 10:25A Friday

Description:        for first feed, which doesn't go live yet

Notes:              some columns just gonna pull from tb_forAmz
                    remember to dropCreate_tb_forAMZ.cfm first
                    from: C:\_\currentProjects2015\aws\SQLcode\ebay2.0\omtext2.0_TESTING.sql
                    from: dropCreate_tb_forEbay2.0.cfm using
                    "what to list, LT 50 lb, LT 48 in.sql"

                    DEPRECATED see dropCreate_tb_rakConsoleAdd.cfm 
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<cfset startTime = getTickCount() />
<CFIF IsDefined("FORM.dropCreate_tb_rakutenNewSKU")>
    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_rakutenNewSKU', 'U') IS NOT NULL
          DROP TABLE tb_rakutenNewSKU; 

        CREATE TABLE tb_rakutenNewSKU(

            [vc_sku]            varchar(8),

            [seller-id]         char   (7),
            [gtin]              varchar(14),
            [isbn]              char   (1),
            [mfg-name]          varchar(50),
            [mfg-part-number]   varchar(14),
            [asin]              char   (1),
            [seller-sku]        char   (10), --vc_skuAlias
            [title]             varchar(100),
            [description]       varchar(8000),
            [main-image]        varchar(1000),
            [additional-images] varchar(8000),
            [weight]            decimal (8,2),
            [features]          char   (1),
            [listing-price]     smallmoney,
            [msrp]              smallmoney,
            [category-id]       varchar(50),
            [keywords]          char   (1),
            [product-set-id]    char   (1)      
        )

        INSERT INTO tb_rakutenNewSKU (vc_sku)

        -- from  "what to list, LT 50 lb, LT 48 in.sql"
        SELECT  DISTINCT vc_sku
        
        FROM tb_detail4
        WHERE vc_sku NOT IN (

            SELECT vc_sku
            FROM tb_detail4

            --select lines that fall under classes not used (1of2) 
            --(when the prodgroup is specified)
            INNER JOIN  
            (
            SELECT ch_classID,ch_productGroupID
            FROM tb_classesNotUsed
            WHERE ch_productGroupID IS NOT NULL
            ) AS notUsed
            ON  notUsed.ch_classID        = tb_detail4.ch_merchClass
            AND notUsed.ch_productGroupID = tb_detail4.ch_prodGroup
        )
           
        --select lines of classes not used (2of2) 
        --(when the prodgroup is NOT specified--entire class is not used)
        AND ch_merchClass NOT IN (
            SELECT ch_classID
            FROM tb_classesNotUsed
            WHERE ch_productGroupID IS NULL --ORDER BY ch_classID
        )

        -- displays--> this is resolved by requiring sku exist in cat1
        --AND vc_shortDesc NOT LIKE 'NS%' --yeah, but what about 1630342 NSP PLANK2MAN 28' 500 LB 

        --delete rscs w/zero, or rather, get where rscQty is say, > that OM * 2
        --AND si_rscQty >= (si_om * 2)
        --go ahead and get the zeros, but not if they're closeouts or canceled
        --AND ch_articleStatus <> '9' AND ch_articleStatus <> 'C' 
        --what I meant to say is don't process items that have been canceled if they're already at zero:
        --so this will return (or let through, rather), among other things, canceled WITH qty>0
        AND vc_sku NOT IN(
            --see "HAVING issue.sql"
                SELECT vc_sku
                FROM tb_detail4
                WHERE vc_sku IN (
                    SELECT vc_sku
                    FROM tb_detail4
                    GROUP BY vc_sku
                    HAVING MAX(si_rscQty) = 0
                )
                AND (ch_articleStatus = '9' OR ch_articleStatus = 'C')
        )

        --similarly, don't get items canceled in tb6 and already 0 in tb4
        AND vc_sku NOT IN(
            --see HAVING issue.sql
            SELECT vc_sku
            FROM tb_detail6
                WHERE vc_sku IN (
                    SELECT vc_sku
                    FROM tb_detail4
                    GROUP BY vc_sku
                    HAVING MAX(si_rscQty) = 0
                )
            AND vc_status = 'CANCELLED'
        )

        --should be found in acenet, hence, in cat1 (but not be restricted)
        AND vc_sku IN (
            SELECT vc_sku
            FROM tb_detail6   
            WHERE ch_onRstrctMyStr <> 'Y'
        )

        AND vc_sku NOT IN ( --<--------------!!!!!!!!careful here
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    WHERE ch_status = 'br'
                       OR ch_status = 'Hh'
                       OR ch_status = 'Hr'
                       OR ch_status = 'Hs'
                       OR ch_status = 'ld'
                       OR ch_status = 'ud'

                        -- left over:
                        --     c2
                        --     cd
                        --     cw
                        --     hence
                        --     Hl
                        --     l2
                        --     ll
                        --     n2
                        --     nn
                        --     nw
                        --     v2              
                        --     Hc                       
        )
        AND (dc_length < 48) AND (dc_width < 48) AND (dc_height < 48)
        AND dc_weight < 60

    </CFQUERY>
</CFIF>
 



<FORM method="post">
    <INPUT type="submit" name="dropCreate_tb_rakutenNewSKU" >
</FORM>

<cfoutput>That took #(getTickCount()-startTime)#ms!</cfoutput>
 