<!--- ==========================================================================

   Template:    description.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    7/25/18 

Description:    for testing the generation of the description
               
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="vc_sku" TYPE="string" DEFAULT="40134" MAXLENGTH="13">
<CFSET counter = 1>

<FORM method="post">
    <!--- will be polulated by form.sku if it exists, otherwise, it takes cfparam --->
    <INPUT type="text"   name="vc_sku"      value="<CFOUTPUT>#vc_sku#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="engage" value="Engage!">
</FORM>
<CFIF IsDefined("FORM.engage")><!--- 
        <CFQUERY NAME="q_singleDescItems" DATASOURCE="#application.bhs_inventory1#">
            SELECT vc_title_fixedOver80, omtext1, omtext2, si_omsPerTHIScase, 
                    DC_ITEMDIMENSIONSL, DC_ITEMDIMENSIONSW, DC_ITEMDIMENSIONSH,
                    vc_skuAlias
            FROM tb_forEbay20
            WHERE vc_sku = '#vc_sku#'
        </CFQUERY> --->
        
        <CFQUERY NAME="q_imageFirst" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 1 vc_name 
            FROM tb_liveImages 
            WHERE vc_sku = '#vc_sku#' 
            ORDER BY vc_name
        </CFQUERY>
        <CFQUERY NAME="q_imageList" DATASOURCE="#application.bhs_inventory1#">
            SELECT vc_name FROM tb_liveImages WHERE vc_sku = '#vc_sku#' ORDER BY vc_name DESC
        </CFQUERY>
        <CFQUERY NAME="q_bullets" DATASOURCE="#application.bhs_inventory1#">
            SELECT vc_bulletText
            FROM tb_longDesc2_amz
            WHERE vc_sku = '#vc_sku#'
            ORDER BY ti_sequenceNumber
        </CFQUERY>
            <CFINCLUDE TEMPLATE="description.inc">


<CFELSE>
    nothing submited yet
</CFIF>

