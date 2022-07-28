
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">


SELECT TOP 28 vc_sku, vc_skuAlias,vc_title_fixedUnder80 as vc_title_fixedUnder80_WWWWWWWWWWWWWWWWWWWWWWWWWWW
    ,vc_statusCode vc_createUpdate
    ,dt_statusCode_spaceTime dt_createUpdate
    ,vc_offer_statusCode  vc_offer
    ,dt_offer_spaceTime   dt_offer
    ,vc_offer_offerID   vc_offerID  
    ,vc_publish_statusCode vc_pub
    ,dt_publish_spaceTime dt_pub
    ,vc_publish_listingID  vc_pub_listID
    ,vc_bulkPQ_statusCode vc_bulkPQ
    ,dt_bulkPQ_spaceTime dt_bulkPQ
    ,sm_cqdRetail
    
    ,SUM (sm_cqdRetail) OVER (ORDER BY sm_cqdRetail) AS RunningAgeTotal
    ,SUM (sm_cqdRetail) OVER (ORDER BY sm_cqdRetail) + 484.46 AS rea


FROM tb_forEbay20

WHERE PATINDEX ( '%[0-9]%' , vc_offer_offerID     ) > 0
  AND PATINDEX ( '%[0-9]%' , vc_publish_listingID ) > 0

AND vc_skuAlias NOT IN ('B6XWIV3J45', 'B6GHRVJA22', 'B6BY42ND96', 'B62ZDIKA02' )


ORDER BY sm_cqdRetail        
    </CFQUERY>

    <CFSET iteratorStart = 1>
    <CFSET iteratorEnd   = 25>
    <CFIF q_iterator.RecordCount LT iteratorEnd>
        <CFSET iteratorEnd = q_iterator.RecordCount>
    </CFIF>    
    <CFSET counter = 1>
    
    <CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">

                <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">

    <CFIF q_iterator.RecordCount LT iteratorEnd>
        <CFSET iteratorEnd = q_iterator.RecordCount>
    </CFIF>    

                    <CFOUTPUT>
                        <B>thisIndexNotNeededQ:</B> #thisIndexNotNeededQ#
                        <B>counter:</B> #counter# <B>sku:</B> #vc_sku# (<B>iteratorEnd:</B> #iteratorEnd#)<BR>
                    </CFOUTPUT>

                    <CFIF counter NEQ iteratorEnd AND counter NEQ q_iterator.RecordCount>
                        ,
                    <CFELSE>
                        <CFOUTPUT>
                            no comma because <B>counter</B>: #counter# EQ <B>iteratorEnd</B>: #iteratorEnd# ORRR <B>counter</B>: #counter# EQ <B>RecordCount</B> #q_iterator.RecordCount#
                        </CFOUTPUT>
                    </CFIF>    

                    <CFSET counter ++>

                </CFLOOP>
                <BR>small loop done<BR>
                <HR>               



                after 25 loops:<BR>
                <CFOUTPUT>
                    q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#<BR>
                </CFOUTPUT>
                <HR><HR>
                    
                <CFSET iteratorStart = iteratorStart + 25>
                <CFSET iteratorEnd   = iteratorEnd   + 25>
    </CFLOOP>
    large loop done