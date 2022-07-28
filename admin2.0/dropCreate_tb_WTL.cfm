<!--- ==========================================================================

Template:           dropCreate_tb_WTL.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               ebay/rak
Date:               1/12/19 11:08A Saturday

Description:        see "what to list, LT 50 lb, LT 48 in.sql"

Notes:                              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>tb_WTL</TITLE>
<STYLE>BODY{
    font-family: Lato, sans-serif;
    font-size: 16px;
    line-height: 1.56;
}</STYLE>
<CFIF IsDefined("URL.go")>
    might take as long as 100 seconds ...<BR>
    start: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
    <CFFLUSH>

    <CFSETTING requestTimeOut = "3000">   

    <CFQUERY NAME="dropCreate_WTL" DATASOURCE="#application.bhs_inventory1#">
IF OBJECT_ID('tb_temp_whatToList', 'U') IS NOT NULL
    DROP TABLE tb_temp_whatToList; 
 
--vvvvvvvv vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv   
--this was slower

-- CREATE TABLE tb_temp_whatToList (
--     vc_sku varchar(7)
-- )
    
-- INSERT INTO tb_temp_whatToList (vc_sku)--00:00:31
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

SELECT DISTINCT vc_sku

--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
--this is faster

INTO tb_temp_whatToList--00:00:21
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

FROM tb_detail4
WHERE vc_sku NOT IN (

    SELECT vc_sku
    FROM tb_detail4

    --select lines that fall under classes not used (1of2) 
    --(when the prodgroup is specified)
    INNER JOIN  
    (
    SELECT ch_classID,ch_productGroupID
    FROM  tb_classesNotUsed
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



--should be found in acenet, hence, in cat1 (but not be restricted)
AND vc_sku IN (
    SELECT vc_sku
    FROM tb_detail6   
    WHERE ch_onRstrctMyStr <> 'Y'
)

AND vc_sku NOT IN ( --<--------------!!!!!!!!careful here
            SELECT in_aceNumber
            FROM tb_canceledNew_admin
            WHERE 
                  ch_status = 'br' --these should be taken care of by classesNotUsed, actually 
            -- OR ch_status = 'Hh' not anymore! these can ship now
               OR ch_status = 'Hr'
               OR ch_status = 'Hs'
            -- OR ch_status = 'ld' we'll be checking these again--they need refreshing
            -- OR ch_status = 'ud' we'll be checking these again--they need refreshing
            -- OR ch_status = 'cd' we'll be checking these again--they need refreshing

                -- left over:
                --     Hl
                --     Hc                       
                --     c2
                --     cd move to top
                --     cw    
                --     hence
                --     l2
                --     ll
                --     n2
                --     nn
                --     nw
                --     v2              
)
AND (dc_length < 48) AND (dc_width < 48) AND (dc_height < 48)
AND dc_weight < 60--00:00:21
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv make these like next section?
-- from above (canceled and already zero)
/*
DELETE  tbwtl --SELECT tbwtl.vc_sku --9 sec
FROM 
    tb_temp_whatToList tbwtl
INNER JOIN
    tb_detail4 tb4a
ON
    tbwtl.vc_sku = tb4a.vc_sku
WHERE 
    EXISTS(
        SELECT vc_sku
        FROM tb_detail4 tb4b
        WHERE tb4a.vc_sku = tb4b.vc_sku
        GROUP BY vc_sku
        HAVING MAX(si_rscQty) = 0 --ORDER BY vc_sku
    )
AND
    (tb4a.ch_articleStatus = '9' OR tb4a.ch_articleStatus = 'C')


--similarly, don't get items canceled in tb6 and already 0 in tb4
DELETE  tbwtl --SELECT tbwtl.vc_sku --9 sec
FROM 
    tb_temp_whatToList tbwtl
INNER JOIN
    tb_detail6 tb6a
ON
    tbwtl.vc_sku = tb6a.vc_sku
WHERE 
    EXISTS(
        SELECT vc_sku
        FROM tb_detail4 tb4a
        WHERE tb6a.vc_sku = tb4a.vc_sku
        GROUP BY vc_sku
        HAVING MAX(si_rscQty) = 0 
    )
AND 
    tb6a.vc_status = 'CANCELLED'
*/
--two above only take 9 sec each when SELECT but too long when DELETE, so below inserting into
--a temp to be able to DELETE without using EXISTS
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
IF OBJECT_ID('tb_temp_whatNOTtoList', 'U') IS NOT NULL
    DROP TABLE tb_temp_whatNOTtoList; 
SELECT vc_sku
INTO 
    tb_temp_whatNOTtoList
FROM 
    tb_detail4 tb4a
WHERE 
    EXISTS(
        SELECT vc_sku
        FROM tb_detail4 tb4b
        WHERE tb4a.vc_sku = tb4b.vc_sku
        GROUP BY vc_sku
        HAVING MAX(si_rscQty) = 0 --ORDER BY vc_sku
    )
AND
    (tb4a.ch_articleStatus = '9' OR tb4a.ch_articleStatus = 'C')

--similarly, don't get items canceled in tb6 and already 0 in tb4
INSERT INTO tb_temp_whatNOTtoList
SELECT vc_sku
FROM tb_detail6 tb6a
WHERE 
    EXISTS(
        SELECT vc_sku
        FROM tb_detail4 tb4a
        WHERE tb6a.vc_sku = tb4a.vc_sku
        GROUP BY vc_sku
        HAVING MAX(si_rscQty) = 0 
    )
AND 
    tb6a.vc_status = 'CANCELLED'

--now that
DELETE  tbwtl  --SELECT tbwtl.vc_sku
FROM 
    tb_temp_whatToList tbwtl
INNER JOIN
    tb_temp_whatNOTtoList tbwNtl
ON
    tbwNtl.vc_sku = tbwtl.vc_sku
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

--vendors that don't likey 1
        DELETE  tbwtl 
        FROM 
            tb_longDesc2 tbl
        INNER JOIN
            tb_temp_whatToList tbwtl
        ON
            tbl.vc_sku = tbwtl.vc_sku
        WHERE 
            vc_bulletText LIKE '%vendor internet%'
        /*
        Vendor Internet Sales Policy: Sale of this product on third party online 
        marketplaces (e.g., Amazon, Ebay, Wayfair, Walmart.com) is prohibited
        */

--vendors that don't likey 2
        DELETE  tbwtl 
        FROM 
            tb_detail6 tb6
        INNER JOIN
            tb_temp_whatToList tbwtl
        ON
            tb6.vc_sku = tbwtl.vc_sku
        WHERE 
            vc_vendorName = 'GRILLGRATE LLC'
        OR 
            vc_vendorNumber = '54009'
        OR
            vc_vendorName = 'PHILLIPS FEED SERVICE INC'--Taste of the Wild Prey
        OR 
            vc_vendorNumber = '48778'
        OR 
            vc_vendorName = 'AMMEX CORP'
        OR 
            vc_vendorNumber = 'AMMEX CORP''s vendor number'

--breakable or sm_omCost < 0.06
        DELETE  tbwtl 
        FROM 
            tb_detail6 tb6
        INNER JOIN
            tb_temp_whatToList tbwtl
        ON
            tb6.vc_sku = tbwtl.vc_sku
        WHERE 
            vc_vendorName = 'OHIO STONEWARE LLC'
        OR 
            vc_vendorNumber = '42503'
        OR 
            vc_vendorName = 'Venta Airwasher Inc'
        OR 
            vc_vendorNumber = '11693'
        OR 
            vc_vendorName LIKE '%leatherman%'
        OR 
            vc_vendorNumber = '9421'
        OR 
            sm_omCost < 0.06

--no cubic > 8.000
        DELETE
            tbwl --SELECT *
        FROM 
            tb_detail4 tb4
        INNER JOIN
            tb_temp_whatToList tbwl
        ON 
            tb4.vc_sku = tbwl.vc_sku
        WHERE 
            CAST(dc_length * dc_width * dc_height/12/12/12 AS real) > 8.0000


--stupid skus (now in itemNote)
        
        -- moved to itemNote updateItemNote.sql ------------------------------------------------
        -- vc_sku IN (
        --     '9348103', -- "SKELETON DOG ASSORTMENT"
        --     '9302746', -- "CMN MILKCHOC ALMD BAR" ace-branded
        --     '6405492', -- OS3 and only rsc-P has it
        --     '8201147', -- 'WEBER SMOKER 18" BLK' OS2   
        --     '2560324', -- CM HAND TOOL BOX 20" fucked desc
        --     '7193030', -- 'PREFORMED POND 125 GAL' LTL
        --     '5005875', -- LW PRFL DOWNSPT EXT 24" wrong image/desc
        --     '5005874',  -- LW PRFL DOWNSPOUT EXT KT wrong image/desc
        --     '8472680', --assorted colors, can't pick

        --     -- from onenote:"acenet data errors fuckups" (wasn't gonna go throuh each one so I
        --     --regex copy-paste)             
        --     '2406775',             '9303405',             '9303421',
        --     '1008481',             '3565843',             '1596352',             '2474302',
        --     '1606805',             '5238514',             '5361035',             '9298480',
        --     '5437256',             '7502941',             '5638978',             '8362485',
        --     '7315112',             '7315112',             '6109037',             '6283709',
        --     '5956453',             '8337487',             '4806303',             '5203823',
        --     '9296070',             '9320771',             '5911219',             '6794317',
        --     '1206994',             '9005112',             '4207213',             '4232005',
        --     '5107800',             '5409628',             '5409636',             '5409651',
        --     '4806303',             '2837771',             '2834653',             '2837755',
        --     '2835486',             '2837847',             '2837862',             '2837748',
        --     '2837888',             '5369285',             '6204127',             '10045',
        --     '10524',             '58056',             '18739',             '46186',             '71096',
        --     '10495',             '10496',             '46320',             '46533'

        -- )

        DELETE
            tbwtl
        FROM 
            tb_temp_whatToList tbwtl -- pick one, do both
            -- tb_rakConsoleAdd   tbwtl -- pick one, do both
        INNER JOIN --to tie in si_omsPerTHIScase
            tb_detail2 tb2
        ON
            tbwtl.vc_sku = tb2.vc_AceStockNumber
        AND 
            (
            LEFT(tb2.vc_itemNote,4) = 'fix:' 
            OR
            LEFT(tb2.vc_itemNote,5) = 'kill:'
            )

--rsc-F only one with qty and item is canceled
        DELETE 
        FROM tb_temp_whatToList WHERE 
        vc_sku IN (
            SELECT 
                vc_sku
            FROM
                tb_detail4 tb4_a
            WHERE EXISTS (
                --only one row left that has qty > 0 ----------------------
                SELECT 
                    vc_sku
                FROM
                    tb_detail4 tb4_b
                WHERE   
                    tb4_a.vc_sku = tb4_b.vc_sku--to join with outer query
                AND
                    si_rscQty > 0
                GROUP BY
                    vc_sku, vc_shortDesc
                HAVING 
                    COUNT(*) = 1
                -----------------------------------------------------------
            )
            --and that only row with qty>0 is FL
            AND
                ch_rsc = 'FL01'
            AND
                si_rscQty > 0
            --optional
            AND (
                ch_articleStatus = 'C'
                OR
                ch_articleStatus = '9'
                )
        )




    </CFQUERY>

    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_temp_whatToList
    </CFQUERY>
    end: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
    <CFFLUSH>
    <TEXTAREA 
        style="font-family: verdana;font-size:16px;overflow:hidden;border:3px solid purple;background-color:yellow"
        rows="1" cols="40" 
        onclick="this.select()" 
        readonly>
 total rows in tb_WTL are: <CFOUTPUT>#q_success.numberOfRows#</CFOUTPUT>  (12.5)
    </TEXTAREA><BR>
    2. IM Tony yellow message above<BR>
    <A HREF="<CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT>"><SPAN style=font-size:8px;color:gray>(start over)</SPAN></A>

<CFELSE>
    1. click here: <A HREF="?go" style="color:black"><B>Process tb_WTL</B></A>
</CFIF>


<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SCRIPT>
    $("a").click(function() {
        $("a").html("please wait :-)");
        $("a").css('color', 'red');
    });
</SCRIPT>   

