<!--- ==========================================================================

   Template:    additionalImages2.1.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rakuten2.0
       Date:    9/14/18 5:23A Friday

Description:    actually does ALL images, 
                
      Notes:    beautiful, but DEPRECATED--too slow. see: 
                additionalImages2.2.cfm -->doesn't exist?...but REALLY deprecated
                because now using API


                                   
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>





<FORM method="post">
    <INPUT type="submit" name="engage" value="additionalImages">
</FORM>
<CFIF IsDefined("FORM.engage")>



    <CFSETTING requestTimeOut = "10800"><!--- 3 hours --->
    <CFQUERY NAME="q_additionalImagesExist" DATASOURCE="#application.bhs_inventory1#">
        SELECT tbr.vc_sku AS thisSku
        FROM       tb_liveImages    tbl
        INNER JOIN tb_rakConsoleAdd tbr
        ON  tbl.vc_sku = tbr.vc_sku 
        WHERE image_url_1 IS NULL 
        
        GROUP BY tbr.vc_sku
        -- HAVING COUNT(tbl.vc_sku) > 1
        
        /*-why the fuck did I have the above, which produces duplicates? and not this
        instead:
        SELECT tbr.vc_sku AS thisSku
        FROM tb_rakConsoleAdd tbr
        WHERE image_url_1 IS NOT NULL */
    </CFQUERY>

    <CFLOOP query="q_additionalImagesExist"> 
        <CFQUERY NAME="q_additionalImages" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 10 vc_name 
            FROM tb_liveImages 
            WHERE vc_sku = '#q_additionalImagesExist.thisSku#'
            -- AND vc_name <> (
            --     SELECT TOP 1 vc_name 
            --     FROM tb_liveImages 
            --     WHERE vc_sku = '#q_additionalImagesExist.thisSku#'
            --     ORDER BY vc_name
            --     )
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
                UPDATE tb_rakConsoleAdd
                SET #thisImageName# = '#thisImageURL#'
                WHERE vc_sku = '#q_additionalImagesExist.thisSku#'
            </CFQUERY>
            </CFOUTPUT>
        <CFELSE>
            now make nulls "" with C:\_\currentProjects2015\aws\SQLcode\rakuten2.0\update null image to ''.sql
        </CFIF>
    </CFLOOP>   
    q_additionalImagesExist.RecordCount: <CFOUTPUT>#q_additionalImagesExist.RecordCount#</CFOUTPUT>

<CFELSE>
    nothing submitted yet
</CFIF>