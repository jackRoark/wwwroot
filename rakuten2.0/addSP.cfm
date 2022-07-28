<!--- ==========================================================================

   Template:    addSP.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak 2.0
       Date:     

Description:    delete low priority from admin2.0 and add some really old ones
                while making sure they're all live already
                
      Notes:    from delete and add to admin2.0.sql
                    
                DEPRECATED since scrape
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFIF IsDefined("FORM.engage")>
    <CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
        ------------------------------------------------------------------------------------
        --delete V2s with defective reason except 100 oldest ones
        DELETE  tb5
        FROM 
            tb_detail5_admin tb5
        INNER JOIN
            tb_canceledNew_admin tbc
        ON tb5.vc_sku = tbc.in_aceNumber
        WHERE 
            tbc.ch_status = 'v2' AND
            tbc.vc_lastHOTstatus_reason = 'defectiveGoodsChangeFlag IS Y (41 defective Goods)'
        AND vc_sku NOT IN (
                SELECT TOP 100 in_aceNumber
                FROM tb_canceledNew_admin tbc
                INNER JOIN tb_detail5_admin tb5
                ON tbc.in_aceNumber = tb5.vc_sku
                WHERE tb5.ch_status = 'v2'
                AND vc_lastHOTstatus_reason = 'defectiveGoodsChangeFlag IS Y (41 defective Goods)'
                ORDER BY dt_dateUpdated ASC
        )

        ------------------------------------------------------------------------------------
        --delete L2s except 100 oldest ones
        DELETE FROM tb_detail5_admin WHERE
        vc_sku NOT IN (
                SELECT TOP 100 in_aceNumber
                FROM tb_canceledNew_admin tbc
                INNER JOIN tb_detail5_admin tb5
                ON tbc.in_aceNumber = tb5.vc_sku
                WHERE tb5.ch_status = 'l2'
                ORDER BY dt_dateUpdated
        )
        AND ch_status = 'l2'
        ------------------------------------------------------------------------------------
        /*--delete Hs except 300 oldest ones
        --(we're re-doing all Hs because now many are shipable)
        DELETE FROM tb_detail5_admin WHERE
        vc_sku NOT IN (
                SELECT TOP 300 in_aceNumber
                FROM tb_canceledNew_admin tbc
                INNER JOIN tb_detail5_admin tb5
                ON tbc.in_aceNumber = tb5.vc_sku
                WHERE tb5.ch_status = 'Hs'
                --never get ones already fixed
                AND dt_dateUpdated < '9/29/18'
                ORDER BY dt_dateUpdated
        )
        AND ch_status = 'Hs'*/
        ------------------------------------------------------------------------------------
        --- add 100 oldest ones not in above 3 (not in tb5a) and call them sp
        INSERT INTO tb_detail5_admin 
        (vc_sku, ch_status) 

        SELECT TOP 100 vc_sku,('sp')--, dt_dateUpdated, dt_dateUpdatedHOT, tbc.ch_status
                
        FROM tb_rakConsoleAdd tbrc, tb_canceledNew_admin tbc

        WHERE tbrc.vc_sku = tbc.in_aceNumber

        --you don't need this shit if it's already in rak!!!
        --AND tbrc.vc_sku IN (
        --  SELECT tbe.vc_sku 
        --  FROM tb_rakConsoleAdd tbe
        --  INNER JOIN
        --      (
        --      SELECT vc_sku, MAX (si_maxrscQty) AS maxRSCqty, si_om
        --      FROM tb_detail5 
        --      GROUP BY vc_sku, si_om
        --      HAVING MAX (si_maxrscQty) > si_om * 2 --ORDER BY maxRSCqty  ******************************
        --  )tb5
        --  ON  tbe.vc_sku = tb5.vc_sku
        --)

        AND tbrc.vc_sku NOT IN (
            SELECT vc_sku
            FROM tb_detail5_admin
        )
        ORDER BY tbc.dt_dateUpdated asc,tbc.dt_dateUpdatedHOT ASC
        ------------------------------------------------------------------------------------
        --- add 'has nip but no uom' see tb_longDesc2__numberInPackage_uom_fix.sql
        -- INSERT INTO tb_detail5_admin 
        -- (vc_sku, ch_status) 

        -- SELECT TOP 100 tbl.vc_sku,('pk')
        
        -- FROM tb_longDesc2 tbl
        -- INNER JOIN tb_detail2 tb2
        -- ON tbl.vc_sku = tb2.vc_AceStockNumber

        -- INNER JOIN
        --     tb_rakConsoleAdd tbrc
        -- ON tbl.vc_sku = tbrc.vc_sku
        -- WHERE Left(vc_bulletText,17) = 'Number in Package' AND tb2.vc_uom = ''

        --     AND       vc_bulletText     <> 'Number in Package: 1'  --the WHOLE thing equals this
        --     AND  Left(vc_bulletText,21) <> 'Number in Package: 1 ' --note space to differentiate from 10, etc
        --     AND vc_bulletText <> 'Container Size%'
        --     AND PATINDEX('Number in Package: [^1-9]%', vc_bulletText) = 0
        --     AND vc_bulletText NOT LIKE '%oz%'
        --     AND vc_bulletText NOT LIKE '%lb%'
        -- need to check periodcally instead of every day

        ------------------------------------------------------------------------------------
        -- canceled in tb6 and already 0 in tb4
        DELETE --safety in on
        FROM tb_detail5_admin
        WHERE vc_sku IN (                               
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
        ------------------------------------------------------------------------------------
    </CFQUERY>


    <CFQUERY NAME="q_countHs" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) as howManyM
        FROM tb_canceledNew_admin tbc
        INNER JOIN tb_detail5_admin tb5
        ON tbc.in_aceNumber = tb5.vc_sku
        WHERE tb5.ch_status = 'Hs'
        --never get ones already fixed
        AND dt_dateUpdated < '9/29/18'  
    </CFQUERY>
    <CFIF q_countHs.RecordCount GT 300 >
        <CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">        
            DELETE FROM tb_detail5_admin WHERE
            ch_status = 'l2'
            DELETE FROM tb_detail5_admin WHERE
            ch_status = 'sp'
        </CFQUERY>
    </CFIF>


    Success! Do a new <A HREF="../admin2.0/updateFrom_qtysDesc_stats.cfm">stats</A> and IM to Tony.
<CFELSE>
    <FORM method="post">
        <INPUT type="submit" name="engage" value="addSP" ONCLICK="this.value='aguanta a few minutes';">
    </FORM>
</CFIF>