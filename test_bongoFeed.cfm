<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<BODY style="font-size:10px;font-family:verdana"></BODY>
<CFINCLUDE TEMPLATE="notPublic.inc">


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT DISTINCT product_type AS productType
    FROM tb_froogleFeed<!--- 
    WHERE product_type LIKE 'paint%'
       OR product_type LIKE 'hardware%' --->
    ORDER BY productType
</CFQUERY>

<CFLOOP query="q_allInventory">
    <CFQUERY NAME="q_asdf" DATASOURCE="#application.bhs_inventory1#">
        SELECT top 3
                        [ID] AS language,
                        [ID] AS productId,
                       title AS productDescription,
                        link AS url,
                  image_link AS imageUrl,
                       price AS price,
                        [ID] AS originCountry,
                product_type AS productType
        
        FROM tb_froogleFeed
        WHERE product_type = '#productType#'
        ORDER BY product_type
    </CFQUERY> 
    <cfoutput query="q_asdf">
        <!--- #language#, #productId#, #productDescription#, #url#, #imageUrl#, #price#, #originCountry#,  --->#productType#<br /></cfoutput>UPDATE feed_bongo
    <CFQUERY NAME="q_asdf" DATASOURCE="#application.bhs_inventory1#">
        SET 
            language       = 'EN',
            url            = 'http://www.buyhardwaresupplies.com/?t=5&m=b1&itemNumber=' + productId
    </CFQUERY> 
</CFLOOP>




NOT NEEDED. DO EVERYTHING FROM feed_bongo.sql


















<!--- 
SELECT top 50
                [ID] AS language,
                [ID] AS productId,
               title AS productDescription,
                link AS url,
          image_link AS imageUrl,
               price AS price,
                [ID] AS originCountry,
        product_type AS productType

FROM tb_froogleFeed
WHERE product_type IN (
        SELECT TOP 3 product_type
        FROM tb_froogleFeed
        WHERE product_type = product_type

)
ORDER BY productType





language,
productId,
productDescription,
url,
imageUrl,
price,
originCountry,
productType



language
productId
productDescription
url
imageUrl
price
originCountry
hsCode
ECCN
haz
licenseFlag
importFlag
productType
categories
L1
W1
H1
WT1
L2
W2
H2
WT2
L3
W3
H3
WT3
L4
W4
H4
WT4 --->