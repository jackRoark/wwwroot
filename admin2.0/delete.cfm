

        SELECT  DISTINCT vc_sku
                --for testing:
                --,ch_rsc,vc_shortDesc,ch_commGroup,ch_merchClass,ch_prodGroup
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
        --so this will return, among other things, canceled WITH qty>0
        AND vc_sku NOT IN(
            --see HAVING issue.sql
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

        --should be found in acenet, hence, in cat1
        AND vc_sku IN (
            SELECT vc_sku
            FROM tb_detail6
        )

        --never been processed ('reason' is NOT 'admin2.0 qtys' (doesn't even exist in CN))
        --saying vc_reasonDeleted <> 'admin2.0 qtys' is the same as saying dt_dateUpdatedHOT > dt_dateUpdated        
        AND vc_sku  IN ( --<--------------!!!!!!!!careful here
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    --WHERE vc_reasonDeleted = 'admin2.0 qtys'-- <!--- use vc_sku NOT IN  --->
                    --WHERE dt_dateUpdated > '9/6/15'-- <!--- for when she runs out ---><!--- use vc_sku NOT IN  --->
                    WHERE ch_status = 'n2'--<!--- use vc_sku IN  --->
                    --AND dt_dateUpdated < '11/01/16'
        )
        
        /*~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        
        MEMORY: getting her to do the VIs but the older ones first. remove "AND dt_dateUpdated < '11/01/16'" afterwards, 
        then see about n2. (ignore c2?) then eventually just do anything that's dt_dateUpdatedHOT > dt_dateUpdated unless it's 
        just a price change?
        
        changed it to n2 (all of them, only 1880) because of:
        
        fuck! maybe I shouldn't've updated the ones that were already Hh
        Hh=hazmat
        Hl=live
        Hr=restricted
        Hc=canceled/closeout
        Hs=no ship-to-customer

        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~*/