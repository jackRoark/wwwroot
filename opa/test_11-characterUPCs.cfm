/*
    <CFQUERY NAME="q_opaWOF" DATASOURCE="#application.bhsorderInfo1#">
        SELECT *
        FROM tb_opaWOF
Where dt_tuesdayOrder > '2016-09-06 00:00:00.000'

AND vc_gtin NOT LIKE '%)'
AND Len(vc_gtin) = 11
aND vc_desc IS NULL
    </CFQUERY>

<CFDUMP VAR="#q_opaWOF#">
  
</CFDUMP>

<CFLOOP type=query

</CFLOOP>
*/
/*

    <CFQUERY NAME="q_opaWOF" DATASOURCE="#application.bhsorderInfo1#">*/

UPDATE tb_opaWOF
SET vc_gtin = CONCAT('0', vc_gtin)
WHERE

Where 1=1
--(
--   dt_tuesdayOrder = '2016-08-16 00:00:00.000'
--OR dt_tuesdayOrder = '2016-08-23 00:00:00.000'
--OR dt_tuesdayOrder = '2016-08-30 00:00:00.000'
--)

--AND vc_ahole = 'harley' 
 AND vc_gtin NOT LIKE '%)'--bad upcs
AND Len(vc_gtin) = 11    --bad upcs
--AND Len(vc_gtin) = 10    --bad upcs
--AND vc_sku IS NULL       --bad upcs
--AND vc_sku IS NOT NULL    
--AND vc_sku = '74523'
--AND vc_gtin = '043168820042'
--AND in_QOH = 11
--AND in_QOH IS NULL
--AND vc_ahole IS NOT NULL
--AND vc_desc IS NOT NULL
--AND vc_desc = 'tba'
--AND in_qty IS  NULL
--AND (Len(vc_gtin) = 8 or Len(vc_gtin) = 10)
AND vc_desc IS NULL
--AND ch_lastPurchaseDate IS NOT NULL
--AND (b_moved IS NUll OR b_moved <> 1)
--AND sm_aceRetail  IS NULL
AND dt_lineInserted > '2016-09-19 00:00:00.000'

/*
    </CFQUERY>*/