<!--- ==========================================================================

   Template:    additionalImages2.1_xmasLights.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rakuten2.0
       Date:    12/13/18 4:43A Thursday

Description:    actually does ALL images, 
                
      Notes:   from additionalImages2.1.cfm
                                   
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>





<FORM method="post">
    <INPUT type="submit" name="engage" value="additionalImages">
</FORM>
<CFIF IsDefined("FORM.engage")>



    <CFSETTING requestTimeOut = "10800"><!--- 3 hours --->
    <CFQUERY NAME="q_additionalImagesExist" DATASOURCE="#application.bhs_inventory1#">
        SELECT tbr.manufacturer_part_number AS thisSku
        FROM       tb_liveImages    tbl
        INNER JOIN tb_rakConsoleAdd_xmasLights tbr
        ON  tbl.vc_sku = tbr.manufacturer_part_number 
        WHERE image_url_1 IS NULL 
        /*
        GROUP BY tbr.vc_sku
        HAVING COUNT(tbl.vc_sku) > 1
        */
    </CFQUERY>

    <CFLOOP query="q_additionalImagesExist"> 
        <CFQUERY NAME="q_additionalImages" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 10 vc_name 
            FROM tb_liveImages 
            WHERE vc_sku = '#q_additionalImagesExist.thisSku#'

            ORDER BY vc_name 
        </CFQUERY>
        <CFIF q_additionalImages.RecordCount GT 0>
            <CFOUTPUT query="q_additionalImages">
                <PRE>
                <CFSCRIPT>
                    thisImageName = 'image_url_#CurrentRow#';
                    thisImageURL  = "http://assets.zuhof.com/" & '#Trim(vc_name)#';
                </CFSCRIPT><!--- 
                <PRE>
                    #q_additionalImagesExist.thisSku#
                    #thisImageName#
                    #thisImageURL#  --->
            
            <CFQUERY DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_rakConsoleAdd_xmasLights
                SET #thisImageName# = '#thisImageURL#'
                WHERE manufacturer_part_number = '#q_additionalImagesExist.thisSku#'
            </CFQUERY>
            </CFOUTPUT>
        <CFELSE>
            now make nulls "" with C:\_\currentProjects2015\aws\SQLcode\rakuten2.0\update null image to ''.sql
        </CFIF>
    </CFLOOP>   


<CFELSE>    
    nothing submitted yet
</CFIF>