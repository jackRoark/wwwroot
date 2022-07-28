<!--- ==========================================================================

   Template:    udf_skuMfgAlias.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    2/26/17 9:32P Sunday 

Description:    create an alias for sku, mfg and make up a model number; to use
                in amazon product feed (to force an asin creatoin)
                
      Notes:    pass in the sku, and type you want back (sku|mfg|model)
                type is optional as it defaults to sku
                
                ***DEPRECATED***

                see C:\_\currentProjects2015\aws\SQLcode\admin2.0\feeds\product\sql version of udf_skuMfgAlias.inc.sql
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


<CFFUNCTION name="makeSkuMfgAlias" returnType="string" access="public"> 
     
    <CFARGUMENT name="arg_sku"      type="string" required="Yes">
    <CFARGUMENT name="arg_typeBack" type="string" required="No" default="sku">

    <CFSCRIPT>
        if (ARGUMENTS.arg_typeBack IS "mfg"){
            thisSkuAlias = Right(ARGUMENTS.arg_sku,4) * 2 + 1 & Left(ARGUMENTS.arg_sku,3) * 3 & Len(ARGUMENTS.arg_sku);
        }else if(ARGUMENTS.arg_typeBack IS "model"){
            thisSkuAlias = ReplaceList(ARGUMENTS.arg_sku, "1,2,3,4,5,6,7,8,9,0", "A,B,C,D,E,F,G,H,I,J") & "-" & Left(ARGUMENTS.arg_sku,2) * Right(ARGUMENTS.arg_sku,2) + 1;
        }else if (Len(ARGUMENTS.arg_sku) EQ 5){
            thisSkuAlias = Right(ARGUMENTS.arg_sku,2) + 1 & "F" & Reverse(Left(ARGUMENTS.arg_sku,3) + 2);
        }else{
            thisSkuAlias = Right(ARGUMENTS.arg_sku,3) + 1 & "S" & Reverse(Left(ARGUMENTS.arg_sku,4));
        }
    </CFSCRIPT>

    <CFRETURN Trim(thisSkuAlias)>

</CFFUNCTION>