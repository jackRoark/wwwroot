<!--- ==========================================================================

Template:       admin_WOF_historicalOpaRetails.cfm
Author:         Tony Bilbao (tbilbao@gmail.com) 
Site:           wof.aceopa.com
Date:           9/10/23 2:21P Sunday

Description:    get historical opaRetails to display on wof top and line on 
                bottom.

Notes:          from D:\_\gitRepos\sqlCode\opa\wof.v.2.0\historicalOpaRetails.sql

=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFQUERY NAME="q_history" DATASOURCE="#application.bhsOrderInfo1#"<!---  RESULT="result__u_WOF" --->>
    SELECT TOP 1
		CASE 
			WHEN vc_min IS NULL 
				THEN '' 
			ELSE 
				vc_min END AS [min],
		CASE 
			WHEN in_QOH IS NULL 
				THEN ' '
			ELSE 
				CAST(in_QOH AS char) --SO 36732588
		END AS QOH

          ,[in_qty]
          ,[vc_opaRetail] 
          ,[sm_eachCost]
          ,[dt_tuesdayOrder] 

      FROM 
        [bhs_orderInfo1].[dbo].[tb_opaWOF]
      WHERE 
        vc_sku = <cfqueryparam value="#URL.thisSku#" cfsqltype="cf_sql_char">
        AND 
        vc_sku <> '8888888'
      AND 
        vc_opaRetail <> 'raincheck'
      AND
        dt_tuesdayOrder < <cfqueryparam value="#URL.thisTuesdayOrder#" cfsqltype="CF_SQL_DATE">
      AND 
        [vc_opaRetail] <> ' ' 
      AND 
        [vc_opaRetail] <> '0' 

	  ORDER BY 
		dt_tuesdayOrder DESC
</CFQUERY>

<STYLE>
    BODY{font-family:tahoma;font-size:11px;}
</STYLE>
<!--- 24.99/11.54 (12/2018) --->
    

<cfif q_history.RecordCount EQ 0>
    no history<!---  with an opaRetail ---><!--- 
    <cfoutput>tues::#q_history.dt_tuesdayOrder#, thisTuesdayOrder::#URL.thisTuesdayOrder#,</cfoutput> --->
<cfelse>
    <cfoutput query=q_history>
        <cfset dateFormatted = dateFormat(dt_tuesdayOrder, "m/d/yy")>
        <cfset costFormatted = decimalFormat(sm_eachCost)>
        <span style=" white-space: nowrap;">#vc_opaRetail#<span style=color:blue>/#costFormatted#</span> (#dateFormatted#)</span>
    </cfoutput>
</cfif>

<cfoutput>
    <BR>
    <BR>
    dt_tuesdayOrder::#q_history.dt_tuesdayOrder#<BR>
    thisTuesdayOrder::#URL.thisTuesdayOrder#
</cfoutput>

377951,
377950,
377953,
377959,
377958,
377957,
377955,
377956,
377954,
377952,
371341