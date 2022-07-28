<PRE> ==========================================================================

Template:           dropCreate_tb_forAMZ.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               amz 2.0
Date:               2/28/17 4:07A Tuesday

Description:        for getting all data together to build feed from

Notes:              right now just get the table going worry aobut admin later
                    
=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="/notPublic.inc"> --->
<TITLE>tb_forAMZ</TITLE>
<STYLE>BODY{font-family: verdana}</STYLE>
<CFIF IsDefined("FORM.go")>
    <CFSETTING requestTimeOut = "3000">   
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('tb_forAMZ', 'U') IS NOT NULL
          DROP TABLE tb_forAMZ; 

        CREATE TABLE tb_forAMZ(

            vc_sku                  varchar  (20),
            vc_skuAlias             varchar  (20),--alias
            vc_GTIN14               char     (14),
            vc_EAN13                char     (13),
            --vc_ConditionNote        varchar(2000), deprecated
            si_ItemPackageQuantity  smallint     ,              
            si_NumberOfItems        smallint     ,    

            vc_Title                varchar(500) ,
            vc_mfg                  varchar(20)  ,--real, 
            vc_Brand                varchar(100) ,
            vc_Description          varchar(2000),
            vc_BulletPoint1         varchar(500) ,
            vc_BulletPoint2         varchar(500) ,
            vc_BulletPoint3         varchar(500) ,
            vc_BulletPoint4         varchar(500) ,
            vc_BulletPoint5         varchar(500) ,

            dc_ItemDimensionsL      decimal (4,1),--each
            dc_ItemDimensionsW      decimal (4,1),
            dc_ItemDimensionsH      decimal (4,1),
            dc_ItemDimensionsM      decimal (8,4),-- new wi

            dc_PackageDimensionsL   decimal (4,1),--om
            dc_PackageDimensionsW   decimal (4,1),
            dc_PackageDimensionsH   decimal (4,1),

            dc_PackageWeight        decimal (5,1),
            dc_ShippingWeight       decimal (5,1),-- +10%

            vc_MerchantCatalogNumber    varchar  (20) ,--alias
            sm_MSRP                     smallmoney    ,
            si_MaxOrderQuantity         int      ,
    
            vc_Manufacturer             varchar  (100),
            vc_MfrPartNumber            varchar  (20) ,--alias
    
            vc_SearchTerms1             varchar  (100),
            vc_SearchTerms2             varchar  (100),
            vc_SearchTerms3             varchar  (100),
            vc_ItemType                 varchar  (500),
            si_MaxAggregateShipQuantity smallint      ,-- case qty divided by om_amz
            vc_ProductData              varchar  (100),
            vc_ProductType              varchar  (100)

        )

        INSERT INTO tb_forAMZ (vc_sku)

        <!--- see C:\_\currentProjects2015\aws\SQLcode\admin2.0\for admin2.0 query\ --->

        
        -- from  "what to list, LT 50 lb, LT 48 in.sql"
        SELECT  DISTINCT vc_sku
        -- FROM tb_temp_whatTOList
        -- do all instead to show old stuff
        FROM tb_detail4
        
       

    </CFQUERY>

    <CFQUERY NAME="q_rows" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT (*) AS totalRows
        FROM tb_forAMZ
    </CFQUERY>
    <CFOUTPUT>
        <TEXTAREA 
            style="font-family: verdana;font-size:16px;overflow:hidden;border:3px solid blue;background-color:aliceblue"
            rows="1" cols="35" 
            onclick="this.select()" 
            readonly>
 total rows in tb_forAMZ = #q_rows.totalRows#
        </TEXTAREA>
        <BR><A HREF="#GetFileFromPath(GetCurrentTemplatePath())#">again</A>
    </CFOUTPUT>
</CFIF>




<FORM method="post">
    <INPUT type="submit" name="go" >
</FORM>