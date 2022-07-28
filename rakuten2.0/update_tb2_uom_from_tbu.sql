/*<!--- ==========================================================================

   Template:    update_tb2_uom_from_tbu.sql
                from: "update tb2 uom from tbu.sql"
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    11/02/19 1:15P Saturday

Description:    update tb_detail2 and tb_canceledNewAdmin after items have been 
                updated in tb_uom, tb_features, tb_longDesc3 
                
      Notes:    originally in [[scrapes]]:
                C:\_\currentProjects2018\z on vm-win10pro\scrapes\update tb2 uom from tbu.sql

                then in [[rakuten2.0]] (emptied):
                C:\_\currentProjects2018\wwwroot on vm-win10pro\rakuten2.0\update_tb2_uom_from_tbu.sql

                but now in [[SQLcode]]:
                C:\_\currentProjects2015\aws\SQLcode\rakuten2.0\update_tb2_uom_from_tbu.sql

                NO, HAS TO BE HERE:
                C:\_\currentProjects2018\wwwroot on vm-win10pro\rakuten2.0\update_tb2_uom_from_tbu.sql
                

                see "update tb2 uom from tbu.sql" in scrapes for 3/3 (longDesc)

				this is an include in tb5a_uomFeaturesLongDesc3.cfm
                for pre-"steps" flow: 0.)

				2:15
=========================================================================== --->*/

--first: tb2 vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv tb_detail2 1/3
UPDATE 
    tb2
SET
    vc_uom            = tbu.vc_uom,
    si_casePack       = tbu.si_casePack,
    dt_updatedAdmin20 = CONVERT(DATETIME,GETDATE() AT TIME ZONE 'UTC' AT TIME ZONE 'Eastern Standard Time')
FROM 
    tb_detail2 tb2
INNER JOIN
    tb_uom tbu
ON 
    tb2.vc_AceStockNumber = tbu.vc_sku
WHERE
    tbu.ch_restrictedNot IS NOT NULL
--then separate insert--------------------------------------
INSERT INTO tb_detail2(
        vc_AceStockNumber,
        vc_uom           ,
        si_casePack      ,
        dt_updatedAdmin20
)
SELECT
    tbu.vc_sku,
    tbu.vc_uom,
    tbu.si_casePack,
    CONVERT(DATETIME,GETDATE() AT TIME ZONE 'UTC' AT TIME ZONE 'Eastern Standard Time')
FROM
    tb_uom tbu
WHERE NOT EXISTS(
    SELECT TOP 1 1
    FROM tb_detail2 tb2
    WHERE tbu.vc_sku = tb2.vc_AceStockNumber
) 
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
--vvvv second: tbcn vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv tb_canceledNew_admin 2/3
-- update start
UPDATE 
    tbcn
SET --SELECT in_aceNumber, tbcn.dt_dateUpdated, tbcn.ch_status, --select start
    dt_dateUpdated = CONVERT(DATETIME,GETDATE() AT TIME ZONE 'UTC' AT TIME ZONE 'Eastern Standard Time'),
    ch_status      = CASE 
                        WHEN tbu.ch_restrictedNot = 'Y' THEN
                            'Hl'
                        ELSE
                            'Hs'
                     END,
    vc_reasonDeleted = 'tbu UPDATE (''pre-"steps" flow'', step 0.)'
FROM 
    tb_canceledNew_admin tbcn
INNER JOIN
    tb_uom tbu
ON 
    tbcn.in_aceNumber = tbu.vc_sku
WHERE
    tbu.ch_restrictedNot = 'Y'
    OR
    tbu.ch_restrictedNot = 'N'
--separate insert--------------------------------------
INSERT INTO tb_canceledNew_admin(
    in_aceNumber, 
    dt_dateUpdated,
    ch_status,
    vc_reasonDeleted
)
SELECT
    tbu.vc_sku,
    CONVERT(DATETIME,GETDATE() AT TIME ZONE 'UTC' AT TIME ZONE 'Eastern Standard Time'),
    CASE 
        WHEN tbu.ch_restrictedNot = 'Y' THEN
            'Hl'
        ELSE
            'Hs'
    END,
    'tbu INSERT (''pre-"steps" flow'', step 0.)'
FROM
    tb_uom tbu
WHERE
    (
    tbu.ch_restrictedNot = 'Y'
    OR
    tbu.ch_restrictedNot = 'N'
    )
AND NOT EXISTS(
    SELECT TOP 1 1
    FROM tb_canceledNew_admin tbcn
    WHERE tbu.vc_sku = tbcn.in_aceNumber
)
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^