<!--- ==========================================================================

   Template:    .cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rakuten2.0
       Date:    9/01/18 4:53P Saturday 

Description:    
                
      Notes:    <!--- 
                1.) main image see "UPDATE1_rakuten.sql" --->

                <!--- v
                2.) additional images --->

                3.) features
                    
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
        INNER JOIN tb_rakutenNewSKU tbr
        ON  tbl.vc_sku = tbr.vc_sku
        WHERE [additional-images] IS NULL 
        GROUP BY tbr.vc_sku
        HAVING COUNT(tbl.vc_sku) > 1
    </CFQUERY>

    <CFLOOP query="q_additionalImagesExist"> 
        <CFQUERY NAME="q_additionalImages" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 10 vc_name 
            FROM tb_liveImages 
            WHERE vc_sku = '#q_additionalImagesExist.thisSku#'
            AND vc_name <> (
                SELECT TOP 1 vc_name 
                FROM tb_liveImages 
                WHERE vc_sku = '#q_additionalImagesExist.thisSku#'
                ORDER BY vc_name
                )
            ORDER BY vc_name 
        </CFQUERY>
        <CFIF q_additionalImages.RecordCount GT 0>        
            <CFSET thisChainOfImages = "">        
            <CFOUTPUT query="q_additionalImages">
                <CFSET thisChainOfImages = thisChainOfImages & "http://assets.zuhof.com/" & Trim(vc_name)>
                <CFIF q_additionalImages.CurrentRow NEQ q_additionalImages.RecordCount>
                    <CFSET thisChainOfImages = thisChainOfImages & "|">
                </CFIF>
            </CFOUTPUT>
            <CFOUTPUT>#thisChainOfImages#</CFOUTPUT>
            <CFQUERY DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_rakutenNewSKU
                SET [additional-images] = '#thisChainOfImages#'
                WHERE vc_sku = '#q_additionalImagesExist.thisSku#'
            </CFQUERY>
        </CFIF>
    </CFLOOP>   


<CFELSE>
    nothing submitted yet
</CFIF>
