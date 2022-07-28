<CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
    SELECT TOP (1000) [WeightInOunces]
      ,[ValueInUSD]
      ,[Barcode]
      ,[SKU]
      ,[ItemName]
      ,[ItemDescription]
      ,[desc]
      ,[BulbColor]
      ,[NumberLlights]
      ,[space]
      ,[LenthApprox]
      ,[Wirecolor]
      ,[Max]
      ,[bareTitle]
      ,[b_reel]
      ,[vc_desc]
      ,[ch_ean13]
      ,[ch_gtin14]
      ,[base_SKU]
  FROM [dbo].[tb_xmasLights]
</CFQUERY>
<CFOUTPUT query="q_">
    <CFSCRIPT>
        omCostWhole = ValueInUSD;

        minProfit  =  6.00;
        avgShip    = 14.00;
        lineCharge =  0.00;
        commission =  0.15;



        //first set the min retail needed for the defined min profit
        minRetail   = DecimalFormat((omCostWhole+lineCharge+avgShip+minProfit)/(1-commission));
        minRetail_3 = DecimalFormat(minRetail - 3.22);
    </CFSCRIPT>
    #SKU#, #ValueInUSD#, #minRetail#, #minRetail_3#<BR>
    <CFQUERY NAME="q_u" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_rakConsoleAdd_xmasLights
        SET price = #minRetail#, 
            sm_minRetail   = #minRetail#,
            sm_minRetail_3 = #minRetail_3#
        WHERE 
            manufacturer_part_number = '#SKU#'
    </CFQUERY>
</CFOUTPUT>