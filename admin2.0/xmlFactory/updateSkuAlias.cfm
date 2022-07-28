<!--- ==========================================================================

   Template:    .cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    3/05/17 3:35P Sunday    

Description:    
                
      Notes:    did not continue to see why the fuck this wasn't updating all

                DEPRECATED

                see C:\_\currentProjects2015\aws\SQLcode\admin2.0\feeds\product\sql version of udf_skuMfgAlias.inc.sql
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


<CFSETTING requestTimeOut = "300">

<CFINCLUDE TEMPLATE="../xmlFactory/udf_skuMfgAlias.inc">
<CFQUERY NAME="q_kus" DATASOURCE="#application.bhs_inventory1#">
    SELECT  vc_sku
    FROM tb_forAMZ
</CFQUERY>

<CFOUTPUT>#q_kus.RecordCount#</CFOUTPUT><BR><!--- 
<CFSET counter = 1> --->
<CFLOOP QUERY="q_kus">
    <CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_forAMZ         
        SET vc_skuAlias              = '#Trim(makeSkuMfgAlias("#vc_sku#","sku"))#',
            vc_MerchantCatalogNumber = '#Trim(makeSkuMfgAlias("#vc_sku#","model"))#',
            vc_MfrPartNumber         = '#Trim(makeSkuMfgAlias("#vc_sku#","mfg"))#'
        WHERE vc_sku = '#vc_sku#'    
       <!---  AND vc_skuAlias IS NULL
               vc_MerchantCatalogNumber
               vc_MfrPartNumber --->
    </CFQUERY>    <!--- 
        <CFOUTPUT>#counter#,#vc_sku#</CFOUTPUT><BR>
        <CFSET counter ++>
        <CFFLUSH INTERVAL="500" /> --->
</CFLOOP>
done





<!--- 
<CFQUERY NAME="q_kus" DATASOURCE="#application.bhs_inventory1#">
    SELECT  vc_sku, vc_title, vc_mfg
    FROM tb_detail6
</CFQUERY>
<CFLOOP QUERY="q_kus">
    <CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_forAMZ         
        SET vc_Title = CONCAT('#Trim(vc_title)#',' (','#vc_mfg#',')') 
        WHERE vc_sku = '#vc_sku#'    
        AND vc_Title IS NOT NULL
    </CFQUERY>    
</CFLOOP>CONCAT ( string_value1, string_value2
 --->

<!--- 
<CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
    UPDATE tb_forAMZ         
    SET vc_skuAlias              = '#makeSkuMfgAlias(vc_sku,"sku")#', 
        vc_MerchantCatalogNumber = '#makeSkuMfgAlias(vc_sku,"model")#',
        vc_MfrPartNumber         = '#makeSkuMfgAlias(vc_sku,"mfg")#'
    WHERE vc_skuAlias IS NULL   
</CFQUERY>       --->