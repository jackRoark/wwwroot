<!--- ==========================================================================

   Template:    price.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/13/18 5:50P Monday  

Description:    the cfm version of price.sql
                
      Notes:    for rakuten see price_rak.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFQUERY NAME="q_prices" DATASOURCE="#application.bhs_inventory1#">
    
    SELECT TOP 100
         tb6.vc_sku
        ,tb6.vc_shortDesc
        ,tb6.si_om AS 'om'
        ,tb2.si_casePack AS 'casse' --"case" is a reserved word, apparently, even when wrapped in quotes or brackets
        ,tbe.si_omsPerTHIScase  AS 'omsTHIS'

        ,tb5.maxRSCqty AS 'qty'

        ,tb6.sm_eachCost
        ,tb6.sm_omCost                                 AS 'omCost_tb6'
        ,tb6.sm_omCost         * tbe.si_omsPerTHIScase AS   'costTHIScase'
        ,tb6.sm_retail_level2 AS 'level2'

        ,tbe.dc_ItemDimensionsM * tbe.si_omsPerTHIScase AS 'wgtTHIS'
        ,tb5.dc_cubic           * tbe.si_omsPerTHIScase AS  'cubicTHIS'
        ,omtext1
        ,omtext2

        --first set the minimum
        ,minRetail  = (tb6.sm_omCost * tbe.si_omsPerTHIScase+29.5)/.85
                      --retail-15%                                         - cost                             - shipping, linecharge                    
        ,minRetailP = (tb6.sm_omCost * tbe.si_omsPerTHIScase+29.5)  - (tb6.sm_omCost * tbe.si_omsPerTHIScase) -  19.5
        --.75 level2 * case quantity
        ,level2_75  = .75 * tb6.sm_retail_level2 * tb2.si_casePack
                      --retail-15%                                         - cost                             - shipping, linecharge                    
        ,level2_75P = .75 * tb6.sm_retail_level2 * tb2.si_casePack*.85  - (tb6.sm_omCost * tbe.si_omsPerTHIScase) -  19.5
        --CASE omsTHUS > 1


    FROM tb_forEbay20  tbe
    INNER JOIN
        (
        SELECT vc_sku, MAX (si_maxrscQty) AS maxRSCqty, dc_cubic
        FROM tb_detail5 
        GROUP BY vc_sku, dc_cubic
    )tb5
    ON tbe.vc_sku = tb5.vc_sku

    INNER JOIN tb_detail6 tb6
    ON tbe.vc_sku = tb6.vc_sku

    INNER JOIN tb_detail2 tb2
    ON tbe.vc_sku = tb2.vc_AceStockNumber

    -- AND tb6.vc_sku = '3269503'

    --for when updating
    -- WHERE sm_cqdRetail IS NULL
    -- ORDER BY  tb6.[vc_sku]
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
    <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
        <TD>vc_sku</TD>
        <TD>vc_shortDesc</TD>
        <TD>om</TD>
        <TD>case</TD>
        <TD>omsTHIS</TD>
        <TD>qty</TD>
        <TD>sm_eachCost</TD>
        <TD>omCost_tb6</TD>
        <TD>**costTHIScase**</TD>
        <TD class="clev2">level2</TD>
        <TD class="clev3">level3</TD>
        <TD>**wgtTHIS**</TD>
        <TD>**cubicTHIS**</TD>
        <TD>omtext1</TD>
        <TD>omtext2</TD>
        <TD class="minR">minRetail</TD>
        <TD>minRetailP</TD>
        <TD class="c50">use what</TD>
        <TD>level2_75</TD>
        <TD class="maxR">level2_75P</TD>
        <TD>finalRetail</TD>
    </TR>
<CFOUTPUT query="q_prices">    
    <CFSCRIPT>
        if ((level2_75P GT minRetailP) AND (level2_75P LTE 50.00)){
            finalRetail = level2_75;
            useWhat = "level2_75P";
        }else if (level2_75P GT 50.00){
            finalRetail = (omCost_tb6 * omsTHIS+69.5)/.85;
            useWhat = "<SPAN class=""s50"">$50</SPAN>";
        }else{
            finalRetail = minRetail;
            useWhat = "$10";
        }

        // now weight:
        if(wgtTHIS > 30){
            finalRetail = finalRetail + 20;
            useWhat = useWhat & " +20W";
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
        if(cubicTHIS > 2.9){                              //ex: 9361387 is OS1, 7368293
            finalRetail = finalRetail + cubicTHIS * 2;
            useWhat = useWhat & " +2xCubic";
        }

        //still need to account for RU>1 (tb2.si_MSURetailUnits, tb6.si_RU, tb4.si_retailUnits)
        level3 = finalRetail/casse;

    </CFSCRIPT>
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
            <TD>#vc_sku#</TD>
            <TD>#vc_shortDesc#</TD>
            <TD>#om#</TD>
            <TD>#casse#</TD>
            <TD>#omsTHIS#</TD>
            <TD>#qty#</TD>
            <TD align="right">#NumberFormat(sm_eachCost,".99")#</TD>
            <TD align="right">#NumberFormat(omCost_tb6,".99")#</TD>
            <TD align="right">#NumberFormat(costTHIScase,".99")#</TD>
            <TD class="clev2" align="right">#NumberFormat(level2,".99")#</TD>
            <TD class="clev3" align="right">#NumberFormat(level3,".99")#</TD>
            <TD>#NumberFormat(wgtTHIS,".9")#</TD>
            <TD>#cubicTHIS#</TD>
            <TD>#omtext1#</TD>
            <TD>#omtext2#</TD>
            <TD class="minR" align="right">#NumberFormat(minRetail,".99")#</TD>
            <TD align="right">#NumberFormat(minRetailP,".99")#</TD>
            <TD class="c50" align="center">#useWhat#</TD>
            <TD align="right">#NumberFormat(level2_75,".99")#</TD>
            <TD class="maxR" align="right">#NumberFormat(level2_75P,".99")#</TD>
            <TD align="right">#NumberFormat(finalRetail,".99")#</TD>
        </TR>
    <CFQUERY NAME="u_prices" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_forEbay20
        SET sm_cqdRetail = #NumberFormat(finalRetail,".99")#
        WHERE vc_sku = '#vc_sku#'
    </CFQUERY>
</CFOUTPUT>

            

</TABLE>