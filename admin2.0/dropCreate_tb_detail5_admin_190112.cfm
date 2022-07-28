<!--- ==========================================================================

Template:           dropCreate_tb_detail5_admin.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               Tony 12/08/16 5:40P Thursday 

Description:        creates sku-only (w/ its status) list for admin2.0 (updateFrom_qtysDesc.cfm)
                    which omits classesNotUsed, qty prohibits listing, already 
                    processed, etc.

Notes:              from these scratch files:
                    delete classes not used from tb_detail4.sql
                    select into from.sql
                    dropCreate_tb_detail4.cfm
                    fixSpeed_admin2.0.sql
                    fixSpeed_admin2.0b.sql

                    see also:  "admin 2.0" google doc (https://goo.gl/CNmAhZ)                  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>tb_5a</TITLE>
<STYLE>BODY{font-family: verdana}</STYLE>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_5a</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<CFIF IsDefined("URL.go")>
    might take as long as <!--- 60 seconds --->2 min...<BR>
    start: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
    <CFFLUSH>

    <CFSETTING requestTimeOut = "3000">   

    <CFSET date_today    = DateFormat(Now(),'m/d/yy')>
    <CFSET date_backSome = DateFormat(DateAdd("D",-20,date_today),'m/d/yy')>
    <CFQUERY NAME="srsi_dropCreate" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('dbo.tb_detail5_admin ', 'U') IS NOT NULL
        DROP TABLE tb_detail5_admin 

        CREATE TABLE tb_detail5_admin (
            vc_sku      varchar(7),
            ch_status      char(7)
        )


        INSERT INTO tb_detail5_admin (vc_sku)

        <!--- see C:\_\currentProjects2015\aws\SQLcode\admin2.0\for admin2.0 query\ --->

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
        --so this will return (or let through, rather), among other things, canceled WITH qty>0
        /*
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
        )*/
        -- above was moved out to the separate DELETE after this query because it was causing 
        -- azure to take over 24 hours

        --should be found in acenet, hence, in cat1 (but not be restricted)
        AND vc_sku IN (
            SELECT vc_sku
            FROM tb_detail6
            WHERE ch_onRstrctMyStr <> 'Y'
        )

        --never been processed ('reason' is NOT 'admin2.0 qtys' (doesn't even exist in CN))
        --saying vc_reasonDeleted <> 'admin2.0 qtys' is the same as saying dt_dateUpdatedHOT > dt_dateUpdated        
        AND
        
        
        
        /*
            ( 
            vc_sku IN   ( --<--------------!!!!!!!!careful here
                        SELECT in_aceNumber
                        FROM tb_canceledNew_admin
                        --WHERE vc_reasonDeleted = 'admin2.0 qtys'-- <!--- use vc_sku NOT IN  --->
                        --WHERE dt_dateUpdated > '9/6/15'-- <!--- for when she runs out ---><!--- use vc_sku NOT IN  --->
                        WHERE ch_status = 'v2' OR ch_status = 'n2'--<!--- use vc_sku IN  --->
                        --AND dt_dateUpdated < '11/01/16'
                        )
            OR

            vc_sku NOT IN (
                    SELECT in_aceNumber
                    FROM tb_canceledNew_admin
                    )
            )
        */
        
        
        
        vc_sku NOT IN (
            SELECT in_aceNumber
            FROM    tb_canceledNew_admin
            WHERE ch_status IN (
                'Hc',
                'Hh',--all set
                'Hl', 
                'Hr',
                'Hs', --working on these--done working on these
                'ld', 
                'ud',
              --'c2', why was it there if it hasn't been turned into an Hc yet?
                'cd' --I think it was meant to be 'cd' so I added it
            ) 
                                                                               
            -- give skips time to get fixed 
            OR dt_dateUpdated > '<CFOUTPUT>#date_backSome#</CFOUTPUT>'
        )
        
        /*~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        
        MEMORY: getting her to do the VIs but thene older ones first. remove "AND dt_dateUpdated < '11/01/16'" afterwards, 
        then see about n2. (ignore c2?) then eventually just do anything that's dt_dateUpdatedHOT > dt_dateUpdated unless it's 
        just a price change?
        
        changed it to n2 (all of them, only 1880) because of:
        
        fuck! maybe I shouldn't've updated the ones that were already Hh
        Hh=hazmat
        Hl=live
        Hr=restricted
        Hc=canceled/closeout
        Hs=no ship-to-customer

        right, you shouldn't have

        3/08/17 11:09A Wednesday
        shit, I can't believe I didn't have "in t6 but not canceledNew" before. now have two tb_canceledNew_admin
        parts above, but can't I just replace with one that says "...where ch_status NOT IN (
        Hl, l2, Hs, Hh, etc...."?
        )

        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~*/


        
        DELETE from tb_detail5_admin
        WHERE vc_sku IN(    
            SELECT vc_sku--, MAX(si_rscQty)
            FROM tb_detail4
            WHERE (ch_articleStatus = '9' OR ch_articleStatus = 'C')
            GROUP BY vc_sku
            HAVING MAX(si_rscQty) = 0
        )

        UPDATE     tb_detail5_admin        
        SET        tb_detail5_admin.ch_status = tb_canceledNew_admin.ch_status
        FROM       tb_detail5_admin
        INNER JOIN tb_canceledNew_admin
                ON tb_detail5_admin.vc_sku = tb_canceledNew_admin.in_aceNumber

--vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
        -- now delete other SKUs you don't want------------------------------------------------
        DELETE  tbrc 
        FROM 
            tb_longDesc2 tbl
        INNER JOIN
            tb_detail5_admin tbrc
        ON
            tbl.vc_sku = tbrc.vc_sku
        WHERE 
            vc_bulletText LIKE '%vendor internet%'
            /*
            Vendor Internet Sales Policy: Sale of this product on third party online 
            marketplaces (e.g., Amazon, Ebay, Wayfair, Walmart.com) is prohibited
            */
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    </CFQUERY>

    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_detail5_admin
    </CFQUERY>  <BR>
    end: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
    <TEXTAREA 
        style="font-family: verdana;font-size:16px;overflow:hidden;border:3px solid purple;background-color:violet"
        rows="2" cols="40" 
        onclick="this.select()" 
        readonly>
 total rows in tb_5a are: <CFOUTPUT>#q_success.numberOfRows#</CFOUTPUT>  (13)
 (this is the total in admin2.0 for today)
    </TEXTAREA><BR>
    (finished: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>


   <BR><BR><BR><BR><A HREF="<CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT>"><SPAN style=font-size:8px;color:gray>(start over)</SPAN></A>

<CFELSE>
    drop/create tb_detail5_admin, and fill it<BR><BR>
    <A HREF="?go"><B>Process tb_5a</B></A>
</CFIF>


<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SCRIPT>
    $("a").click(function() {
        $("a").html("please wait :-)");
        $("a").css('color', 'red');
    });
</SCRIPT>   

