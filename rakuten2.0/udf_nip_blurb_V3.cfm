
<FORM method="post">
    <INPUT type="submit" name="engage" value="udf_nip_blurb_V3.cfm">
</FORM>

<CFIF IsDefined("FORM.engage")>

    <CFSETTING requestTimeOut = "25200">
    <CFQUERY NAME="q_rakTitles" DATASOURCE="#application.bhs_inventory1#">    
        SELECT tbr.vc_sku AS thiisSku , tbr.vc_title_original AS thisTitleOriginal
        FROM   tb_rakutenTitle tbr
        INNER JOIN tb_longDesc2 tbl
        ON tbr.vc_sku = tbl.vc_sku
        --don't do what's already done
        WHERE (vc_title_fixedOver80 IS NULL OR LEFT(vc_title_fixedOver80,1) = '(')
        --otherwise loops through ALL bullets
        AND Left(tbl.vc_bulletText,17) = 'Number in Package' --better?: CHARINDEX('Number in Package:',vc_bulletText) > 0 --in case there's a space before the N?   
        

        --ORDER BY tbr.vc_sku ASC --what for?
    </CFQUERY>

    <CFLOOP query="q_rakTitles">
        <CFQUERY NAME="q_fuckingBlurb" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 1 SUBSTRING(vc_bulletText, 19, Len(vc_bulletText)) AS thisFuckingBlurb
            FROM tb_longDesc2
            WHERE Left(vc_bulletText,17) = 'Number in Package'
            AND vc_sku = '#thiisSku#'
        </CFQUERY>
        <CFIF q_fuckingBlurb.RecordCount GT 0 AND q_fuckingBlurb.thisFuckingBlurb NEQ ' 1'>
            <CFSET fixedTitle = Replace(thisTitleOriginal,q_fuckingBlurb.thisFuckingBlurb,'')>
        <CFELSE>
            <CFSET fixedTitle = '#thisTitleOriginal#'>
        </CFIF><!--- 
        
                <CFOUTPUT><PRE>
                                 thisFuckingBlurb: '#q_fuckingBlurb.thisFuckingBlurb#'
                                thisTitleOriginal: '#thisTitleOriginal#'
                        UPDATE tb_rakutenTitle
                        SET vc_title_fixedOver80 = '#fixedTitle#'
                        WHERE vc_sku = '#thiisSku#'
        
                </CFOUTPUT> --->

        <CFQUERY NAME="u_fixedTitle" DATASOURCE="#application.bhs_inventory1#">
            UPDATE tb_rakutenTitle
            SET vc_title_fixedOver80 = '#fixedTitle#'
            WHERE vc_sku = '#thiisSku#'
        </CFQUERY>



    </CFLOOP>
<CFELSE>
    nothing submitted yet
</CFIF>



