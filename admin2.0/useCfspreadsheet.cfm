
$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$
again (Tony 12/13/16 2:01P Tuesday), FUCK this shit! convert to csv from command line
see xlsToCsv.vbs and saveAsCSV.bat
$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$

<cfabort showerror="are you sure you wanna run this shit?" />   

<CFSETTING enableCFoutputOnly = "yes" requestTimeOut = "1200" showDebugOutput = "no" >
<CFQUERY NAME="q_dropCreate" DATASOURCE="#application.bhs_inventory1#">
    IF OBJECT_ID('dbo.tb_detail3', 'U') IS NOT NULL
        DROP TABLE tb_detail3; 

    CREATE TABLE tb_detail3(
        vc_sku                 varchar  (7),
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

        ch_lastPurchaseDate    varchar (10),
        ch_countryOfOrigin     char (2)    
    )
</CFQUERY>
<CFSPREADSHEET
        action = "read"
        src = "C:\_\bhs\data\150905.xlsx"
        query = "queryObject_cfspreadsheet"<!--- 
        headerrow = "4"
        excludeHeaderRow = "true"
        sheet = "1"
        rows = "5-100000"
        columns ="1-5" --->
        >
<!--- 
<CFDUMP var="#queryObject_cfspreadsheet#" />
recordcount:<CFDUMP var="#queryObject_cfspreadsheet.RecordCount#" /><BR> --->
<CFSET thisMaxRows = queryObject_cfspreadsheet.RecordCount - 8><!--- 
thisMaxRow<CFDUMP var="#thisMaxRows#" /> --->

<CFQUERY name="i_detail3" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_detail3(
            vc_sku,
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

            ch_lastPurchaseDate,
            ch_countryOfOrigin
            ) 
        VALUES
    <CFOUTPUT query="queryObject_cfspreadsheet" STARTROW="5" MAXROWS="#thisMaxRows#">
        (
            '#col_1#',
            '#col_2#',
            '#col_3#',
            '#col_4#',
            '#col_5#',

            '#col_6#',
            '#col_7#',
            '#col_8#',
            '#col_9#',
            '#col_10#',

            '#col_11#',
            '#col_12#',
            '#col_13#',
            '#col_14#',
            '#col_15#',

            '#col_16#',
            '#col_17#',
            '#col_18#',
            '#col_19#',
            '#col_20#',

            '#col_21#',
            '#col_22#',
            '#col_23#',
            '#col_24#',
            '#col_25#',

            '#col_26#',
            '#col_27#'
        )
        <CFIF queryObject_cfspreadsheet.CurrentRow LT (queryObject_cfspreadsheet.RecordCount - 4)>
            ,
        </CFIF>    
    </CFOUTPUT>
</CFQUERY>
done? 1036p <=1053p; 607 
