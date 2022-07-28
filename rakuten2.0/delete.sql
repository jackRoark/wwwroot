/*
<!--- ==========================================================================

   Template:    daily_quantity.sql
                replacing feed_qtyPrice_(((i))).sql 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    10/19/19 5:20P Saturday 

Description:    for updating quatites that are live in tb_rakLiveMinimal, as 
                opposed to quantites for tb_rakConsoleAdd when adding/updating
                products
                
      Notes:    see green box in onenote:steps and onenote:daily_quantity.sql

                I.) dropCreate tb_rakLiveMinimal_tempQTYs (tbtq)
                
                II.) a, b, c from feed_qtyPrice_(((i))).sql
                    a.) still in liveMinimal but not in rakConsoleAdd: zero them out
                            where sku IS NULL (because not in tbrc anymore)
                    b.) zeros/non-zeroes: regular quanity update
                            1.) first udpate tbrc with storedProcedure_quantity
                            2.) then update tbtq with the new qtys
                            NO, just update tbtq directly
                    c.) other zero, didn't even come up in tb5 so wasn't caught above            
                        zero-out if
                        1. not exist in tb4 (wher si_rscQty > 0)
                        2. rsc-F only one and canceled
                        3. rscCount=0---exists in tb_notAvailableOtherRSCs (quantitiesDescrepancies.vbs)
                        4. restricted---exists in tb_uom WHERE ch_restrictedNot=N (uom_CaseQuantity_ProductOverview_Description.vbs)
                        5. check om changes after price updates.sql
                    
=========================================================================== --->
*/

--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- I.)
IF OBJECT_ID('dbo.tb_rakLiveMinimal_tempQTYs ', 'U') IS NOT NULL
    DROP TABLE tb_rakLiveMinimal_tempQTYs 
SELECT 
    tbrc.vc_sku,
    tbrl.base_sku,
    quantity = NULL
-----
INTO tb_rakLiveMinimal_tempQTYs
-----
FROM 
    tb_rakLiveMinimal tbrl
LEFT JOIN 
    tb_rakConsoleAdd tbrc
ON 
    tbrl.base_SKU = tbrc.base_SKU

--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) a.) 
UPDATE
    tb_rakLiveMinimal_tempQTYs
SET
    quantity = 0
WHERE 
    vc_sku IS NULL

--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) b.)
UPDATE
    tbtq
SET 
    tbtq.quantity =     
        
        CASE 

        WHEN tb4.maxRSCqty > 32767 THEN
            32767/(tbrt.si_omsPerTHIScase * tb4.maxOM)

        /*
        WHEN --new order multible is greater than 2
        (
        tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)
        ) > 5 

            THEN --so qty is 1 or more
            (
            tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)
            ) - 5 --minus 2 during christmas, instead of just 1
            --make it 5
            --should have "if rsc count < 5" 
        */
        

        --not canceled, rscCount >=3, need omsPer 2+
        WHEN maxArticleStatus <> '9'  AND  rscCount >= 3  AND  (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) >= 2   THEN
            (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) - 2

        --not canceled, rscCount <=2, need omsPer 5+
        WHEN maxArticleStatus <> '9'  AND  rscCount <= 2  AND  (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) >= 5   THEN
            (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) - 5

        --yes canceled, rscCount >=3, need omsPer 5+,  
        WHEN maxArticleStatus =  '9'  AND  rscCount >= 3  AND  (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) >= 5   THEN
            (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) - 5

        --yes canceled, rscCount <=2, need omsPer 10+
        WHEN maxArticleStatus =  '9'  AND  rscCount <= 2  AND  (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) >= 10  THEN
            (tb4.maxRSCqty/(tbrt.si_omsPerTHIScase * tb4.maxOM)) - 10

        ELSE             
            0
        END

FROM 
    tb_rakLiveMinimal_tempQTYs tbtq 
INNER JOIN --to tie-in si_omsPerTHIScase
    tb_rakutenTitle tbrt
ON
    tbtq.vc_sku = tbrt.vc_sku
------------------------------------    
INNER JOIN
    (
    --see \scrapes\tb_uom.sql, 10/20/19 3:06A Sunday, 10/20/19 2:45P Sunday
    SELECT 
        vc_sku, 
        MAX(si_rscQty) AS maxRSCqty, 
        MAX(si_om)     AS maxOM, 
        MAX(ch_articleStatus) AS maxArticleStatus, 
        COUNT(*)              AS rscCount
    FROM 
        tb_detail4 
    WHERE 
        si_rscQty > 0
    GROUP BY 
        vc_sku
    ) tb4
ON
    tbrt.vc_sku = tb4.vc_sku
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) c.) 1.) not exist in tb4 (where si_rscQty > 0)
UPDATE
    tb_rakLiveMinimal_tempQTYs
SET
    quantity = 0
WHERE 
    quantity IS NULL
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) c.) 2.) rsc-F only one and canceled
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) c.) 3.) rscCount=0---exists in tb_notAvailableOtherRSCs (quantitiesDescrepancies.vbs)
UPDATE
    tb_rakLiveMinimal_tempQTYs 
SET
    quantity = 0
WHERE EXISTS(
    SELECT 1
    FROM tb_notAvailableOtherRSCs tbna
    WHERE
        tb_rakLiveMinimal_tempQTYs.vc_sku = tbna.vc_sku
    AND
        dt_dateUpdated > '10/20/19'
    AND
        b_available = 0
)
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) c.) 4.) restricted---exists in tb_uom WHERE ch_restrictedNot=N (uom_CaseQuantity_ProductOverview_Description.vbs)
UPDATE
    tb_rakLiveMinimal_tempQTYs 
SET
    quantity = 0
WHERE EXISTS(
    SELECT 1
    FROM tb_uom tbu
    WHERE
        tb_rakLiveMinimal_tempQTYs.vc_sku = tbu.vc_sku
    AND
        ch_restrictedNot = 'N'
)
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
-- II.) c.) 5.) check om changes after price updates.sql
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv