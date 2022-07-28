<!--- ==========================================================================

   Template:    .cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    5/25/19 3:27A Saturday 

Description:    template for looping api request when there's a max limit per
                request
                
      Notes:    from "how to fucking do n at a time query results.cfm"
                this can be much cleaner:
                    why do you need to increment iteratorStart and iteratorEnd 
                    if you're using STEP?
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>


<CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
    SELECT  --
         vc_sku--TOP 10000 

        ,sku
        ,quantity as q
        ,base_SKU
        ,name
        ,description_1
        ,price
        ,rakuten_product_category_id
        ,brand
        ,gtin_type
        ,gtin_value
        ,item_condition_id
        ,manufacturer
        ,manufacturer_part_number
        ,operator_for_quantity
        ,quantity
        ,weight
        ,image_url_1
        ,image_url_2
        ,image_url_3
        --,image_url_4
        --,image_url_5
        --,image_url_6
        --,image_url_7
        --,image_url_8
        --,image_url_9
        --,image_url_10
        ,display_quantity
    FROM tb_rakConsoleAdd 

    WHERE 
        EXISTS(
            SELECT *
            FROM jejco_rak_incorrectCategories tbl
            WHERE tb_rakConsoleAdd.base_SKU = tbl.base_SKU
        )
    ORDER BY sku        
</CFQUERY>




<CFSET arrayMaxAllowed = 100>
<CFSET iteratorStart   = 1>
<CFSET iteratorEnd     = arrayMaxAllowed>
<CFIF q_iterator.RecordCount LT iteratorEnd>
    <CFSET iteratorEnd = q_iterator.RecordCount>
</CFIF>    
<CFSET counter = 1>

<CFLOOP FROM="1" TO="#q_iterator.RecordCount#" STEP="#iteratorEnd#" INDEX="thisIndexNotNeededQ">

    <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">

        <CFIF q_iterator.RecordCount LT iteratorEnd>
            <CFSET iteratorEnd = q_iterator.RecordCount>
        </CFIF>    

        <CFOUTPUT><!--- 
            <B>thisIndexNotNeededQ:</B> #thisIndexNotNeededQ# --->
            <B>counter:</B> #counter# <B>sku:</B> #vc_sku# <BR>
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
        
    <CFSET iteratorStart = iteratorStart + arrayMaxAllowed>
    <CFSET iteratorEnd   = iteratorEnd   + arrayMaxAllowed>
</CFLOOP>
large loop done