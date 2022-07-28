DEPRECATED!
SEE runBcp.bat


<CFSETTING requestTimeOut = "25200">

1.) please wait. start tick: <CFDUMP VAR="#getTickCount()#"></CFDUMP>
<CFFLUSH>

<CFSET FilePath = "Z:\extractedCat2Cat1\WFServlet.csv">
<CFQUERY name="q_CSVData" datasource="dsn_csv_cat2" blockFactor="50">
<!--- 
100=27s,19s
 50=18s,19
 25=23s
 75=22s
  1=24s
  nothing=22s
 --->
    SELECT 
        [ACE SKU]                              AS this_vc_sku                ,
        [RSC]                                  AS this_ch_rsc                ,
        [Article,Status]                       AS this_ch_articleStatus      ,
        [Description]                          AS this_vc_shortDesc          ,
        [Order,Multiple]                       AS this_si_om                 ,
        [Retail,Units]                         AS this_si_retailUnits        ,
        [Length of,OM (Inch)]                  AS this_dc_length             ,
        [Width of,OM (Inch)]                   AS this_dc_width              ,
        [Height of,OM (Inch)]                  AS this_dc_height             ,
        [Cubic Feet,of OM]                     AS this_dc_cubic              ,
        [Weight]                               AS this_dc_weight             ,
        [RSC,Quantity]                         AS this_si_rscQty             ,
        [Expected,Arrival Date,of Next RSC PO] AS this_ch_expectedArrivalDate,
        [Retailer,Each Cost]                   AS this_sm_eachCost           ,
        [Price,Strategy]                       AS this_vc_priceStrategy      ,
        [Ace Retail Price]                     AS this_sm_aceRetail          ,
        [Level 1,Retail Price]                 AS this_sm_level1             ,
        [Level 2,Retail Price]                 AS this_sm_level2             ,
        [AH##COM,RETAIL PRICE]                 AS this_sm_ahCom              ,
        [Velocity,Code]                        AS this_ch_velocity           ,
        [UPC/EAN]                              AS this_vc_GTIN               ,
        [Ace Vendor,Number]                    AS this_vc_vendorNumber       ,
        [Commodity,Group]                      AS this_ch_commGroup          ,
        [Merchandise,Class,Number]             AS this_ch_merchClass         ,
        [Product,Group,Number]                 AS this_ch_prodGroup          ,
        [Product,Definition,Code]              AS this_vc_prodDefinition     ,
        [Discovery, Item]                      AS this_ch_discoveryItem      ,
        [Last Purchase Date]                   AS this_ch_lastPurchaseDate   ,
        [Country of, Origin ]                  AS this_ch_countryOfOrigin
    FROM #FilePath#<!--- 
    WHERE   [RSC,Quantity] > 0 ---><!--- 
    WHERE this_si_rscQty > 0  ---><!--- 
            WHERE [ACE SKU] = '3106101' ---> <!--- 
            WHERE this_vc_shortDesc > 24 --->
</CFQUERY> 

2.) select is done? mid tick:<CFDUMP VAR="#getTickCount()#"></CFDUMP>
recordCount: <CFDUMP VAR="#q_CSVData.RecordCount#"></CFDUMP>
<CFFLUSH><BR><BR>

    <CFLOOP QUERY="q_CSVData">
<!--- 1b  *** CFQUERY CFLOOP INSERT ***   --->
<CFQUERY NAME="i_cat2_tb4" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_detail4_forTEsting3(
            vc_sku,
            ch_rsc,
            ch_articleStatus,
            vc_shortDesc,
            si_om,
            si_retailUnits,
            dc_length,
            dc_width,
            dc_height,
            dc_cubic,
            dc_weight,
            si_rscQty,
            ch_expectedArrivalDate,
            sm_eachCost,
            vc_priceStrategy,
            sm_aceRetail,
            sm_level1,
            sm_level2,
            sm_ahCom,
            ch_velocity,
            vc_GTIN,
            vc_vendorNumber,
            ch_commGroup,
            ch_merchClass,
            ch_prodGroup,
            vc_prodDefinition,
            ch_discoveryItem,
            ch_lastPurchaseDate,
            ch_countryOfOrigin
        )VALUES(
            '#this_vc_sku#',
            '#this_ch_rsc#',
            '#this_ch_articleStatus#',
            '#REPLACE(this_vc_shortDesc,'""', '"')#', 
             #this_si_om#,
             #this_si_retailUnits#,
             #this_dc_length#,
             #this_dc_width#,
             #this_dc_height#,
             #this_dc_cubic#,
             #this_dc_weight#,
             #this_si_rscQty#,
            '#this_ch_expectedArrivalDate#',
             #this_sm_eachCost#,
            '#this_vc_priceStrategy#',
             #this_sm_aceRetail#,
             #this_sm_level1#,
             #this_sm_level2#,
             #this_sm_ahCom#,
            '#this_ch_velocity#',
            '#this_vc_GTIN#',
            '#this_vc_vendorNumber#',
            '#this_ch_commGroup#',
            '#this_ch_merchClass#',
            '#this_ch_prodGroup#',
            '#this_vc_prodDefinition#',
            '#this_ch_discoveryItem#',
            '#this_ch_lastPurchaseDate#',
            '#this_ch_countryOfOrigin#'
        )
</CFQUERY> 
    </CFLOOP>

<CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
    SELECT COUNT(*) AS numberOfRows
    FROM tb_detail4_forTEsting3
</CFQUERY>  
total rows in tb_4test -->  <CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT>; 
done: final tick:<CFDUMP VAR="#getTickCount()#"></CFDUMP>
