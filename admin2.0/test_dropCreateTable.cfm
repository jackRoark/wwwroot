<CFQUERY NAME="q_dropCreate" DATASOURCE="#application.bhs_inventory1#">
    IF OBJECT_ID('dbo.tb_detail4_forTEsting', 'U') IS NOT NULL
      DROP TABLE tb_detail4_forTEsting; 

    CREATE TABLE tb_detail4_forTEsting(    

    vc_sku                 varchar  (7),
        ch_rsc             char     (4),
    ch_articleStatus       char     (1),
    vc_shortDesc           varchar (24),
    si_om                  smallint,
    si_retailUnits         smallint,
          
    dc_length              decimal (3,1),
    dc_width               decimal (3,1),
    dc_height              decimal (3,1),
    dc_cubic               decimal (7,4),
    dc_weight              decimal (5,1),

    si_rscQty              smallint,   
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

        ch_discoveryItem   char     (1),
    ch_lastPurchaseDate    varchar (10),
    ch_countryOfOrigin     char (2)    
    )
</CFQUERY>

USE bhs_inventory1

IF OBJECT_ID('dbo.tb_detail4_forTEsting', 'U') IS NOT NULL
  DROP TABLE tb_detail4_forTEsting; 

GO

CREATE TABLE tb_detail4_forTEsting(    

vc_sku                 varchar  (7),
    ch_rsc             char     (4),
ch_articleStatus       char     (1),
vc_shortDesc           varchar (24),
si_om                  smallint,
si_retailUnits         smallint,
      
dc_length              decimal (3,1),
dc_width               decimal (3,1),
dc_height              decimal (3,1),
dc_cubic               decimal (7,4),
dc_weight              decimal (5,1),

si_rscQty              smallint,   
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

    ch_discoveryItem   char     (1),
ch_lastPurchaseDate    varchar (10),
ch_countryOfOrigin     char (2)
    
) --ON PRIMARY
GO