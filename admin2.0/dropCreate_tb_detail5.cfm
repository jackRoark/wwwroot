<!--- ==========================================================================

Template:           dropCreate_tb_detail5_TEMP.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               Tony 12/14/16 5:07P Wednesday

Description:        "DISTINCT" sku version of tb_detail4

Notes:              from these scratch files:
                    adw_createTable_detail5_DEP.sql
                    adw_createTable_detail5_forOpa_DEP.sql

                    see also:  "dataflow" google doc (https://goo.gl/8c2kMb)                  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>tb_5</TITLE>
<STYLE>BODY{font-family: verdana}</STYLE>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_5</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<CFIF IsDefined("URL.go")>
    <CFSETTING requestTimeOut = "3000">   
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_detail5_TEMP', 'U') IS NOT NULL
          DROP TABLE tb_detail5_TEMP; 

        CREATE TABLE tb_detail5_TEMP(
            vc_sku                 varchar  (7),
            ch_rsc                 char     (4),
            ch_articleStatus       char     (1),
            vc_shortDesc           varchar (50),
            si_om                  smallint,
            si_retailUnits         smallint,

            dc_length              decimal (4,1),
            dc_width               decimal (4,1),
            dc_height              decimal (4,1),
            dc_cubic               decimal (7,4),
            dc_weight              decimal (8,4),

            si_maxRscQty           int,             <!--- the only change from tb_detail4 because of max--->
            ch_expectedArrivalDate char      (8),
            sm_eachCost            smallmoney,
            vc_priceStrategy       varchar   (2),
            sm_aceRetail           smallmoney,

            sm_level1              smallmoney,
            sm_level2              smallmoney,
            sm_ahCom               smallmoney,
            ch_velocity            char      (1),
            vc_GTIN                varchar  (14),
                
            vc_vendorNumber        varchar (5),
            ch_commGroup           char    (2),
            ch_merchClass          char    (3),
            ch_prodGroup           char    (2),
            vc_prodDefinition      varchar (2),

            ch_discoveryItem       char     (1),
            ch_lastPurchaseDate    varchar (10),
            ch_countryOfOrigin     char (2)            
        ) 

        INSERT INTO tb_detail5_TEMP (vc_sku,ch_rsc,ch_articleStatus,vc_shortDesc,si_om,si_retailUnits,dc_length,dc_width,dc_height,dc_cubic,dc_weight,si_maxRscQty,ch_expectedArrivalDate,sm_eachCost,vc_priceStrategy,sm_aceRetail,sm_level1,sm_level2,sm_ahCom,ch_velocity,vc_GTIN,vc_vendorNumber,ch_commGroup,ch_merchClass,ch_prodGroup,vc_prodDefinition,ch_discoveryItem,ch_lastPurchaseDate,ch_countryOfOrigin)
        

            SELECT        tb_detail4.vc_sku,ch_rsc,ch_articleStatus,vc_shortDesc,si_om,si_retailUnits,dc_length,dc_width,dc_height,dc_cubic,dc_weight,si_rscQty,   ch_expectedArrivalDate,sm_eachCost,vc_priceStrategy,sm_aceRetail,sm_level1,sm_level2,sm_ahCom,ch_velocity,vc_GTIN,vc_vendorNumber,ch_commGroup,ch_merchClass,ch_prodGroup,vc_prodDefinition,ch_discoveryItem,ch_lastPurchaseDate,ch_countryOfOrigin
            FROM tb_detail4

            INNER JOIN
                (
                SELECT vc_sku, MAX (si_rscQty) AS maxRSC_nonFLAL
                FROM tb_detail4
                WHERE ch_rsc <> 'FL01' AND ch_rsc <> 'AL01' 
                AND si_rscQty > 0 
                GROUP BY vc_sku
            ) tb_detail4_max

            ON  tb_detail4.vc_sku    = tb_detail4_max.vc_sku
            AND tb_detail4.si_rscQty = tb_detail4_max.maxRSC_nonFLAL


            UNION


            SELECT        tb_detail4.vc_sku,ch_rsc,ch_articleStatus,vc_shortDesc,si_om,si_retailUnits,dc_length,dc_width,dc_height,dc_cubic,dc_weight,si_rscQty,   ch_expectedArrivalDate,sm_eachCost,vc_priceStrategy,sm_aceRetail,sm_level1,sm_level2,sm_ahCom,ch_velocity,vc_GTIN,vc_vendorNumber,ch_commGroup,ch_merchClass,ch_prodGroup,vc_prodDefinition,ch_discoveryItem,ch_lastPurchaseDate,ch_countryOfOrigin
            FROM tb_detail4

            INNER JOIN(
                SELECT vc_sku,  MAX(si_rscQty) AS maxRSC_nonFLA
                FROM tb_detail4
                WHERE (ch_rsc = 'FL01' OR ch_rsc = 'AL01') 
                and si_rscQty > 0
                GROUP BY vc_sku
            )tb_detail4_maxFLAL

            ON  tb_detail4.vc_sku    = tb_detail4_maxFLAL.vc_sku
            AND tb_detail4.si_rscQty = tb_detail4_maxFLAL.maxRSC_nonFLA



        IF OBJECT_ID('tb_detail5', 'U') IS NOT NULL
            DROP TABLE tb_detail5; 

        EXEC sp_rename 'tb_detail5_TEMP', 'tb_detail5'; ;  

    </CFQUERY>

    <CFQUERY NAME="q_rows" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT (*) AS totalRows
        FROM tb_detail5
    </CFQUERY>
    <TEXTAREA 
        style="font-family: verdana;font-size:16px;overflow:hidden;border:3px solid blue;background-color:aliceblue"
        rows="1" cols="35" 
        onclick="this.select()" 
        readonly>
 total rows in tb_5 = <CFOUTPUT>#q_rows.totalRows#</CFOUTPUT> (11)
    </TEXTAREA>

<CFELSE>
    drop/create tb_detail5_TEMP, <BR>
    fill it,<BR>
    drop tb_detail5,<BR>
    rename tb_detail5_TEMP, tb_detail5 
        <BR><BR>
    <A HREF="?go"><B>Process tb_5</B></A>
</CFIF>

<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SCRIPT>
    $("a").click(function() {
        $("a").html("please wait :-)");
        $("a").css('color', 'red');
    });
</SCRIPT>   

