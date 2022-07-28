<!--- ==========================================================================

   Template:    pricing_slowLoop.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    11/21/17 3:39A Tuesday     

Description:    
                
      Notes:    see "pricing schematic options" https://docs.google.com/drawings/d/1rsB0Syk-QfgmSIOr51MoO4UteAyOHNxRoafIhfkJHsQ/edit
                \feeds\pricing\dropCreate_tb_price_minMaxStd.sql

    !@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****
                eachCost is actually omCost from tb6 (should fix to avoicd confirusor))
  !@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****!@*****                  
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "5400">
<HR>
build tb_scAutomatePricing_pre with this, then use an adjusted version of
C:\_\currentProjects2015\aws\SQLcode\amz2.0\SC_automaticPricingFile.sql
to build tb_scAutomatePricing
<HR>
goto: <A HREF="#">http://52.226.68.22/admin2.0/xmlFactory/pricing_slowLoop.cfm?insertOnly</A> for inserting
<STYLE>
    BODY{10 10 10 10;font-family:tahoma;font-size:11px}
    TABLE{border-collapse: collapse;}
    TD  {padding:4;font-family:tahoma;font-size:11px;xtext-align:center;border:1px solid gray}
    .TDmoney{padding:4;font-family:tahoma;font-size:11px;text-align:right}
    .textBox_small,.textBox_smallQOO{font-size:11px;font-family:tahoma;text-align:right;
                            border-left:1px solid black;
                            border-top:1px solid black;
                            border-right:1px solid #cccccc;
                            border-bottom:1px solid #cccccc}
    .selected{
      background-color: wheat; }
    .deSelected{
      background-color: white;}
    .newValues{
        color:blue;
    }
    .oldValues{
        color:purple;
    }   
</STYLE>
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js">

</SCRIPT>
<TABLE border=1px solid gray>
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
            <TD>skuAlias</TD>
            <TD>desc</TD>
            <TD>eachCost<BR>omCost</TD>
            <TD>level2   </TD> 
            <TD>minRetail0</TD>

            <TD>130-165<BR>+15/+150</TD>
            <TD>cubic<BR>*2</TD>
            <TD>weight<BR>+10/+w*2</TD>

            <TD>minRetail</TD>
            <TD>standardPrice</TD>
            <TD>maxRetail</TD>

            <TD>length<BR>+150</TD>
            <TD>width<BR>+150</TD>
            <TD>height<BR>+150</TD>

            <TD>debug</TD> 
            <TD>sku</TD>
        </TR>
<CFINCLUDE TEMPLATE="/udf_cleanFormat.cfm">
<CFPARAM NAME="URL.thksSKU" TYPE="string" DEFAULT="GALG6EZA02" />

<CFQUERY NAME="q_items" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
    SELECT -- TOP 1000
            Max(t4.vc_shortDesc) AS shortDesc,
            Min(sm_omCost) AS minCost,  --only t6 has omCost, which is needed when level2 < (eachCost * om)
            
            -- *************************************************************
            -- BUT WHAT ABOUT THE WHEN MIN(COST) < MAX(COST) 
            
            -- *************************************************************
            
            
            sm_level2,
            Max(dc_cubic) AS cubix,--because of diff cubics on the same sku!
            dc_weight,
            ta.vc_skuAlias AS skuAlias,
            ta.vc_sku      AS sku,
            Max(dc_length) AS dc_length, Max(dc_width) AS dc_width, Max(dc_height) AS dc_height --jic same as cubic

    FROM tb_detail4 t4, tb_forAMZ ta, tb__GET_MERCHANT_LISTINGS_ALL_DATA_ tg, tb_detail6 t6
    WHERE t4.vc_sku      = ta.vc_sku
    AND   ta.vc_skuAlias = tg.[seller-sku] 
    AND   t4.vc_sku      = t6.vc_sku

    AND   TA.VC_SKUALIAS

     IN (
        --'B6KFZMJA70',
        -- 'B64OP2I289',
        -- 'HA22654A77',
        --  'GABQMYHA52',
        --  'WCYFCKQQ56', 
         '#URL.thksSKU#'
        ) 

    -- AND ta.vc_skuAlias NOT IN (
    --     SELECT  [vc_sku]
    --     FROM [bhs_inventory1].[dbo].[tb_price_minMaxStd]  
    -- )

    GROUP BY t4.vc_sku, sm_level2, vc_skuAlias,
                                        --dc_cubic,
                                        dc_weight, ta.vc_sku 
    -- ORDER BY minCost  DESC
</CFQUERY>


<CFLOOP QUERY="q_items">
    <CFIF NOT IsDefined("URL.insertOnly")>  
        <CFIF NOT CurrentRow MOD 5 >
            <TR>
            <TD>skuAlias</TD>
            <TD>desc</TD>
            <TD>eachCost<BR>omCost</TD>
            <TD>level2   </TD> 
            <TD>minRetail0</TD>

            <TD>130-165<BR>+15/+150</TD>
            <TD>cubic<BR>*2</TD>
            <TD>weight<BR>+10/+w*2</TD>

            <TD>minRetail</TD>
            <TD>standardPrice</TD>
            <TD>maxRetail</TD>

            <TD>length<BR>+150</TD>
            <TD>width<BR>+150</TD>
            <TD>height<BR>+150</TD>

            <TD>debug</TD> 
            <TD>sku</TD>
            </TR>
        </CFIF>    
    </CFIF>    
    <CFSCRIPT>
        eachCost  = minCost; //actually om cost
        level2    = sm_level2;
        minRetail = (eachCost+24.5)/.85; //which is actually the om cost from query
        minRetail0= minRetail;
        cubic     = cubix;
        weight    = dc_weight;

        lengthGirth = dc_length + 2 * dc_width + 2 * dc_height;

        debug     = "eins";


//additive
        //spool wire ex 30238
        if (level2 < eachCost){ //which is actually the om cost from query
            level2 = 2 * eachCost   ;
            debug  = debug & "_acht";
        }


        if (level2 > minRetail){
            //level2 is high enough--the profit will be greater than 5
            minRetail     = minRetail;
            maxRetail     = level2 * 2    ;
            standardPrice = level2 * 1.2  ;
            debug         = debug & "_zwei";
        }else{
            //level2 NOT high enough--the profit must be at least 5
            //level2 becomes meaningless
            minRetail     = minRetail;
            maxRetail     = minRetail * 2  ;
            standardPrice = minRetail * 1.2;
            debug         = debug & "_drei";
        }



        if(cubic > 2.9){                              //ex: 9361387 is OS1, 7368293
            minRetail     = minRetail     + cubic * 2;
            maxRetail     = maxRetail     + cubic * 4;
            standardPrice = standardPrice + cubic * 3;
            debug         = debug & "_fier";
        }
//asdsdf---------------------------------------------------------------------------

        //if any side over 4 feet (worked briliantly here:5677331)
        if(   (  (dc_length >= 48) OR (dc_width >= 48) OR (dc_height >= 48)  ) 

          ){                    

            minRetail     = minRetail     + 10.00; 
            maxRetail     = maxRetail     + 10.00;        
            standardPrice = standardPrice + 10.00;
            debug         = debug & "_elf";
        }


//asdsdf---------------------------------------------------------------------------

  if(weight > 30){
            minRetail     = minRetail     + 20;
            maxRetail     = maxRetail     + 50;        
            standardPrice = standardPrice + 30;
            debug         = debug & "_zhen";
        }

//---------------------------------------------------------------------------
        if(weight > 60){
            minRetail     = minRetail     + weight*2-15; //-15 already paying for shipping
            maxRetail     = maxRetail     + weight*2-15;        
            standardPrice = standardPrice + weight*2-15;
            debug         = debug & "_funft";
        }

        //make at least 20 for $80+ items on the high side
        if( (level2 > 80) AND (maxRetail - minRetail < 20) ){
            maxRetail = maxRetail + 20;        
            debug     = debug & "_sechs";
        }
//lengthGirth between 130-165    instead of the cubic?--------------------------------------------------------------------------- see B64OP2I289, GALG6EZA02

        if(lengthGirth >= 130 ){
            minRetail     = minRetail     + 15.00; 
            maxRetail     = maxRetail     + 65.00;        
            standardPrice = standardPrice + 35.00;
            debug         = debug & "_nuen";
        }
//override - automatically LTL---------------------------------------------------------------------------

        //if any side over 7 feet
        if(   (  (dc_length >= 84) OR (dc_width >= 84) OR (dc_height >= 84)  ) 
                OR 
              (  lengthGirth >= 165  )
                OR  
              (  dc_weight > 65)

          ){

            minRetail     = minRetail     + 150.00; 
            maxRetail     = maxRetail     + 150.00;        
            standardPrice = standardPrice + 150.00;
            debug         = debug & "_sieben";
        }
    </CFSCRIPT>   
    <CFIF IsDefined("URL.insertOnly")>
        <CFQUERY NAME="i_" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_price_minMaxStd(
                vc_sku,
                vc_skuAlias,

                sm_eachCost,
                sm_level2,
                sm_minRetail0,

                dc_lengthGirth,
                dc_cubic,
                dc_weight,

                sm_minRetail,
                sm_maxRetail,
                sm_standardPrice,

                dc_length,
                dc_width ,
                dc_height,
                 vc_debug        
            )VALUES(
                '#sku#',
                '#skuAlias#',

                 #cleanFormat(eachCost)#,
                 #cleanFormat(level2)#,
                 #cleanFormat(minRetail0)#,

                 #lengthGirth#,
                 #cubic#,
                 #weight#,

                 #cleanFormat(minRetail)#,
                 #cleanFormat(maxRetail)#,
                 #cleanFormat(standardPrice)#,

                #dc_length#,
                #dc_width# ,
                #dc_height#,
                '#debug#'
            )
        </CFQUERY>
    <CFELSE>
        <CFOUTPUT>
            <TR>
                <TD>#skuAlias#</TD>
                <TD>#shortDesc#</TD>
                <TD class=oldValues>#cleanFormat(eachCost)#</TD>
                <TD class=oldValues>#cleanFormat(level2)#</TD> 
                <TD class=oldValues>#cleanFormat(minRetail0)#</TD>

                <TD<CFIF Find("nuen",debug) GT 0> style=color:red</CFIF>>#lengthGirth#</TD>
                <TD<CFIF Find("fier",debug) GT 0> style=color:red</CFIF>>#cubic#</TD>
                <TD<CFIF Find("zhen",debug) GT 0> style=color:red</CFIF>>#weight#</TD>
 
                <TD class=newValues>#cleanFormat(minRetail)#</TD>
                <TD class=newValues>#cleanFormat(standardPrice)#</TD>
                <TD class=newValues>#cleanFormat(maxRetail)#</TD>

                <TD<CFIF Find("elf",debug) GT 0> style=color:red</CFIF>>#dc_length#</TD>
                <TD<CFIF Find("elf",debug) GT 0> style=color:red</CFIF>>#dc_width# </TD>
                <TD<CFIF Find("elf",debug) GT 0> style=color:red</CFIF>>#dc_height#</TD>

                <TD>#debug#</TD> 
                <TD>#sku#</TD>
            </TR>
        </CFOUTPUT>
    </CFIF>

</CFLOOP>
  </TABLE>


<SCRIPT>
    $('td').on('click', function() {
        var $currentTable = $(this).closest('table');
        var index = $(this).index();
        //$currentTable.find('td').removeClass('deSelected');
        $currentTable.find('tr').each(function() {
            $(this).find('td').eq(index).css('background', '#aaa');
        });
    });
    $('td').on('dblclick', function() {
        var $currentTable = $(this).closest('table');
        var index = $(this).index();
        //$currentTable.find('td').removeClass('selected');
        $currentTable.find('tr').each(function() {
            $(this).find('td').eq(index).css('background', '#FFF');
        });
    });
</SCRIPT>
<CFQUERY NAME="q_qtys" DATASOURCE="#application.bhs_inventory1#">
    SELECT sm_eachCost, si_rscQty, ch_rsc
    FROM tb_detail4
    WHERE vc_sku = '#q_items.sku#'
    ORDER BY sm_eachCost ASC, si_rscQty DESC
</CFQUERY>
<table border=1>
<TR>
    <TD>
        ch_rsc</TD>
    <TD>
        si_rscQty</TD>
    <TD>
        sm_eachCost</TD>
</TR>
<CFOUTPUT query="q_qtys">
<TR>
    <TD>
        #ch_rsc#</TD>
    <TD>
        #si_rscQty#</TD>
    <TD>
        #sm_eachCost#</TD>
</TR>
</CFOUTPUT>