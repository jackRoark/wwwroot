<!--- ==========================================================================

   Template:    price_rak.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    9/15/18 3:51A Saturday

Description:    to analyse/research/determine pricing algorithym
                
      Notes:    from price.cfm, which was from price.sql
                
                omCost should be max (tb4.sm_eachCost * tb4.si_im)
                (see "eachCost vs omCost vs tb5 vs tb6.sql")
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "259200"><!--- 3 days --->
<!--- 
<CFIF IsDefined("URL.am")>
    <CFSET todaysDate = dateFormat(Now(), 'yyyy-mm-dd')>
<CFELSEIF  IsDefined("URL.pm")>
    <CFSET todayOrYesterday = dateFormat(DateAdd(d,-1,Now()), 'yyyy-mm-dd')>
    unless it's monday, then it's 
    <CFSET todaysDate = dateFormat(DateAdd(d,-3,Now()), 'yyyy-mm-dd')>
<CFELSE>
    todayOrYesterday

</CFIF>
but set tnhis for TQO days ago for today, sisnce i didn't get ot iet yetterady
*********************
NO! you don't need all this shit! this is qty and price! not VIs or virgins
*********************
 --->
start: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
<CFFLUSH>

<CFSET todaysDate = dateFormat(Now(), 'yyyy-mm-dd')>

<CFQUERY NAME="q_prices" DATASOURCE="#application.bhs_inventory1#">
    SELECT DISTINCT --TOP 1000
         tb6.vc_sku               AS 'vc_sku'      
        ,tb6.vc_shortDesc         AS 'vc_shortDesc'
        ,tb6.si_om                AS 'si_om'
        ,tbr.si_omsPerTHIScase    AS 'si_omsPerTHIScase'

      -- unreliable
      --,tb6.sm_omCost              AS 'omCost'
      -- use this instead:
      --,tb5.sm_eachCost*tb5.si_om  AS 'omCost' 
      -- so it's gonna be the cost of the rsc with the max qty, not the min/max cost---> stupid! 
      -- not always going to ship from THAT rsc! --> so we'll use tb6's if it's higher --> but 
      -- even that's not perfect because that in itself is not neccessarily the max
        
      -- scratch all that--get max of 5 possible omCosts:
        ,omCost = 
               (
                SELECT MAX(oneOf5omCosts)
                FROM (VALUES
                        (tb5.sm_eachCost * tb5.si_om         ),
                        (tb5.sm_eachCost * tb5.si_retailUnits),
                        (tb6.sm_omCost                       ),
                        (tb6.sm_eachCost * tb6.si_om         ),
                        (tb6.sm_eachCost * tb6.si_RU         )
                     ) AS AllPrices(oneOf5omCosts)
                )

      -- reliable
        ,tb6.sm_retail_level2     AS 'level2'

        ,tb5.dc_weight            AS 'wgt'
        ,tb5.dc_cubic             AS 'cubic'
        ,omtext1
        ,omtext2


        -- tb_rakutenTitle --for si_omsPerTHIScase
        -- tb_detail5      --for wgt, cubic
        -- tb_detail6      --for omCost

    FROM 
        tb_rakutenTitle tbr


    INNER JOIN
    --     tb_detail5 tb5
    -- ON tbr.vc_sku = tb5.vc_sku

    -- replaced tb5 with tb4 to get max cost
    (
        SELECT vc_sku, MAX(sm_eachCost) AS sm_eachCost, si_om ,si_retailUnits, dc_weight, dc_cubic
        FROM tb_detail4
        GROUP BY vc_sku, si_om ,si_retailUnits, dc_weight, dc_cubic
    )tb5
    ON tbr.vc_sku = tb5.vc_sku


    INNER JOIN tb_detail6 tb6
    ON tbr.vc_sku = tb6.vc_sku
    
    INNER JOIN tb_rakConsoleAdd tbrc
    ON tbr.vc_sku = tbrc.vc_sku



WHERE tb6.vc_sku = '#URL.thisSKU#'
</CFQUERY>




<STYLE>
   TABLE{border-collapse: collapse;}
   TD   {padding:4;font-family:tahoma;font-size:11px;border:1px solid gray}
   .s50{color:magenta;}
   .c50{border-left:2px solid red;border-right:2px solid red;}
   .minR{border-left:2px solid blue;}
   .maxR{border-right:2px solid blue;}
   .clev2{border-left:2px solid purple;}
   .clev3{border-right:2px solid purple;}
</STYLE>
<TABLE>
<CFOUTPUT query="q_prices">    
    <CFSCRIPT>
        omCostWhole = omCost * si_omsPerTHIScase            ;

        minProfit  =  6.00;
        avgShip    = 15.00;
        lineCharge =  4.50;
        commission =  0.15;
        cqd        =  0.08; //case quantity discount (percent off)

        if(level2 IS ''){
            q_prices.level2 = 0;
        }

        level2Whole = level2 * si_omsPerTHIScase * si_om;
        wgtWhole    = wgt    * si_omsPerTHIScase            ;
        cubicWhole  = cubic  * si_omsPerTHIScase            ;


        //first set the min retail needed for the defined min profit
        minRetail = (omCostWhole+lineCharge+avgShip+minProfit)/(1-commission);
        level3_minRetail = minRetail/(si_omsPerTHIScase * si_om);

        //confirm min profit: (retail - 15% commission) - cost - shippingLinecharge                    
        minRetailP = (minRetail*(1-commission)) - omCostWhole - lineCharge - avgShip;

        //case quantity discount % off of level2Whole
        level2_92  = level2Whole * (1-cqd);
        level3_level2_92 = level2_92/(si_omsPerTHIScase * si_om);
        
        //level2_92 profit: (retail - 15% commission) - cost - shippingLinecharge      
        level2_92P = (level2_92*(1-commission)) - omCostWhole - lineCharge - avgShip;

        //logic --------------------------------------------------------------------------------
        level3_50 = '';
        if ((level2_92P GT minRetailP) AND (level2_92P LTE 50.00)){
            finalRetail = level2_92;
            useWhat = "level2_92P";
            writeOutput("<style>##id_level3l" & CurrentRow & "{background-color: aliceblue;}</style>");
        }else if (level2_92P GT 50.00){
            minProfit  = 50.00;
            finalRetail = (omCostWhole+lineCharge+avgShip+minProfit)/(1-commission);
            useWhat = "<SPAN class=""s50"">$50</SPAN>";
            writeOutput("<style>##id_level3_50" & CurrentRow & "{background-color: aliceblue;}</style>");
            level3_50 = finalRetail/(si_omsPerTHIScase * si_om);
        }else{
            finalRetail = minRetail;
            useWhat = "$" & minProfit;
            writeOutput("<style>##id_level3m" & CurrentRow & "{background-color: aliceblue;}</style>");
        }

        // now weight:
        if(wgtWhole > 30){
            finalRetail = finalRetail + 20;
            useWhat = useWhat & " +20W";
            writeOutput("<style>##id_level3_50" & CurrentRow & "{background-color: aliceblue;}</style>");
            level3_50 = finalRetail/(si_omsPerTHIScase * si_om);
        }


        /*// and length:
        lengthGirth = dc_length + 2 * dc_width + 2 * dc_height;
        if(lengthGirth >= 130 ){
            minRetail     = minRetail     + 15.00; 
            maxRetail     = maxRetail     + 65.00;        
            standardPrice = standardPrice + 35.00;
            debug         = debug & "_nuen";
        } */

        // and cubic:
        if(cubicWhole > 2.9){                              //ex: 9361387 is OS1, 7368293
            finalRetail = finalRetail + cubicWhole * 3;
            useWhat = useWhat & " +2xCubic";
            writeOutput("<style>##id_level3_50" & CurrentRow & "{background-color: aliceblue;}</style>");
            level3_50 = finalRetail/(si_omsPerTHIScase * si_om);
        }

        //still need to account for RU>1 (tb2.si_MSURetailUnits, tb6.si_RU, tb4.si_retailUnits), like 8022071-->allset
        // level3 = finalRetail/(si_omsPerTHIScase * si_om);moved up

    </CFSCRIPT>
    <CFIF NOT CurrentRow MOD 10 OR CurrentRow IS 1>
        <TR bgcolor="##eeeeee">
            <TD>vc_sku</TD>
            <TD>vc_shortDesc</TD>
            <TD>si_om</TD>
            <TD TITLE=""><A title="si_omsPerTHIScase">omP</A></TD>

            <TD>omCostWhole</TD>
            <TD class="clev2">level2</TD>
            <TD>level3_m</TD>
            <TD>level3_l</TD>
            <TD class="clev3">level3_50</TD>

            <TD>wgtWhole</TD>
            <TD>cubicWhole</TD>
            <TD>omtext1</TD>
            <TD>omtext2</TD>

            <TD class="minR">minRetail</TD>
            <TD>minRetailP</TD>

            <TD class="c50" align=center>use what</TD>

            <TD>level2_92</TD>
            <TD class="maxR">level2_92P</TD>
            <TD>finalRetail</TD>
        </TR>
    </CFIF>    
    <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
        <TD>#vc_sku#</TD>
        <TD>#vc_shortDesc#</TD>
        <TD>#si_om#</TD>
        <TD>#si_omsPerTHIScase#</TD>

        <TD align="right">#NumberFormat(omCostWhole,".99")#</TD>
        <TD class="clev2" align="right">#NumberFormat(level2          ,".99")#</TD>
        <TD               align="right" ID="id_level3m#CurrentRow#"  >#NumberFormat(level3_minRetail,".99")#</TD>
        <TD               align="right" ID="id_level3l#CurrentRow#"  >#NumberFormat(level3_level2_92,".99")#</TD>
        <TD class="clev3" align="right" ID="id_level3_50#CurrentRow#">#NumberFormat(level3_50       ,".99")#</TD>

        <TD>#NumberFormat(wgtWhole,".9")#</TD>
        <TD>#cubicWhole#</TD>
        <TD>#omtext1#</TD>
        <TD>#omtext2#</TD>

        <TD class="minR" align="right">#NumberFormat(minRetail,".99")#</TD>
        <TD align="right">#NumberFormat(minRetailP,".99")#</TD>

        <TD class="c50" align="center">#useWhat#</TD>

        <TD align="right">#NumberFormat(level2_92,".99")#</TD>
        <TD class="maxR" align="right">#NumberFormat(level2_92P,".99")#</TD>
        <TD align="right">#NumberFormat(finalRetail,".99")#</TD>
    </TR>

</CFOUTPUT>
