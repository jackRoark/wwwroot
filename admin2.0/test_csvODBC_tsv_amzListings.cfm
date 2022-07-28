NONE OF THE ABOVE! 
DEPRECATED!  
SEE runBcp.bat

<CFSETTING requestTimeOut = "25200">
<CFSET FilePath = "Z:\xmlReceived\170820.tab">
<!--- 
<CFQUERY name="q_CSVData" datasource="dsn_tsv">
    SELECT TOP 10 *
    FROM #FilePath#
</CFQUERY>

<CFDUMP VAR="#q_CSVData#" abort="true"></CFDUMP> 



<!--- 1a   *** CFLOOP CFQUERY INSERT ***   --->
<CFLOOP QUERY="q_CSVData">
    <CFQUERY NAME="i_cvsData" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_detail4 (vc_sku, [ch_rsc],[vc_shortDesc],[ch_articleStatus])
        VALUES ('#sku#','#rsc1#', '#Left(Replace(Replace(desc1,"'","ft","ALL"),'""', 'in','ALL'),24)#', '#articleStatus#')
    </CFQUERY>
</CFLOOP> 


<!--- 1b  *** CFQUERY CFLOOP INSERT ***   --->
<CFQUERY NAME="i_cat2_tb4" DATASOURCE="#application.bhs_inventory1#">
    <CFLOOP QUERY="q_CSVData">
        INSERT INTO tb_detail4_forTEsting3(
            vc_sku,
            ch_rsc,
            ch_articleStatus,
            vc_shortDesc,
            si_om,
            si_retailUnits,
            dc_length,
            dc_width,
            dc_height,
            dc_cubic,
            dc_weight,
            si_rscQty,
            ch_expectedArrivalDate,
            sm_eachCost,
            vc_priceStrategy,
            sm_aceRetail,
            sm_level1,
            sm_level2,
            sm_ahCom,
            ch_velocity,
            vc_GTIN,
            vc_vendorNumber,
            ch_commGroup,
            ch_merchClass,
            ch_prodGroup,
            vc_prodDefinition,
            ch_discoveryItem,
            ch_lastPurchaseDate,
            ch_countryOfOrigin
        )VALUES(
            '#this_vc_sku#',
            '#this_ch_rsc#',
            '#this_ch_articleStatus#',
            '#this_vc_shortDesc#',
             #this_si_om#,
             #this_si_retailUnits#,
             #this_dc_length#,
             #this_dc_width#,
             #this_dc_height#,
             #this_dc_cubic#,
             #this_dc_weight#,
             #this_si_rscQty#,
            '#this_ch_expectedArrivalDate#',
             #this_sm_eachCost#,
            '#this_vc_priceStrategy#',
             #this_sm_aceRetail#,
             #this_sm_level1#,
             #this_sm_level2#,
             #this_sm_ahCom#,
            '#this_ch_velocity#',
            '#this_vc_GTIN#',
            '#this_vc_vendorNumber#',
            '#this_ch_commGroup#',
            '#this_ch_merchClass#',
            '#this_ch_prodGroup#',
            '#this_vc_prodDefinition#',
            '#this_ch_discoveryItem#',
            '#this_ch_lastPurchaseDate#',
            '#this_ch_countryOfOrigin#'
        )
    </CFLOOP>
</CFQUERY> 


<!--- #2   *** CFQUERY--INSERT INTO--CFLOOP ***     --->
<!---          1000 row restriction --->
<CFQUERY NAME="u_tNs" DATASOURCE="#application.bhs_inventory1#">
    INSERT INTO tb_detail4_forTEsting ( [ch_rsc],[vc_shortDesc],[ch_articleStatus])
    VALUES 
    ('x', 'y', 'z')
    <CFLOOP QUERY="q_CSVData">
        ,('#rsc1#', '#desc1#', '#articleStatus#')
    </CFLOOP>
</CFQUERY>


<!--- #3 NO GOOD--->
<CFQUERY name="q_CSVData" datasource="dsn_tbDetail4">
    INSERT INTO  [bhs_inventory1].[dbo].[tb_detail4_forTEsting]
    SELECT TOP 10 RSC 
    FROM Z:\temp\WFServlet.csv
    WHERE RSC = 'AL01'
</CFQUERY> --->


<!--- #4# query of query --->


<!--- #5 oldschool text file   *** CFFILE CFLOOP CFQUERY INSERT ***    --->
<CFFILE action="read" file="Z:\xmlReceived\170820.tab" variable="csvfile">
<!--- loop through the CSV-TXT file on line breaks and insert into database ---> 
<CFLOOP index="theRow" list="#csvfile#" delimiters="#chr(10)#"> 

    item-name
item-description
listing-id
seller-sku
price
quantity
open-date
image-url
item-is-marketplace
product-id-type
zshop-shipping-fee
item-note
item-condition
zshop-category1
zshop-browse-path
zshop-storefront-feature
asin1
asin2
asin3
will-ship-internationally
expedited-shipping
zshop-boldface
product-id
bid-for-featured-placement
add-delete
pending-quantity
fulfillment-channel
merchant-shipping-group


    <PRE>
    <CFOUTPUT>#listgetAt(theRow,3, chr(9))# #listgetAt(theRow,4, chr(9))# #listgetAt(theRow,5, chr(9))# #listgetAt(theRow,6, chr(9))# #listgetAt(theRow,7, chr(9))# #listgetAt(theRow,9, chr(9))#</CFOUTPUT>
              <!--- 
    <CFQUERY name="importcsv" datasource="#systemDSN#"> 
         INSERT INTO csvdemo (color,size,instock,style) 
         VALUES 
                  ('#listgetAt('#index#',1, ',')#', 
                   '#listgetAt('#index#',2, ',')#', 
                   '#listgetAt('#index#',3, ',')#', 
                   '#listgetAt('#index#',4)#' 
                  ) 
   </CFQUERY>  --->
</CFLOOP>

<CFEXIT>

<!--- #6    *** CFHTTP ***  --->
<cfhttp method="get" url="http://path.to.csv.file/test.csv" name="csvData"> 

<cfoutput>#isQuery(csvData)#</cfoutput>

<cfloop query="csvdata" >
    <p>
<cfloop list="#csvdata.columnlist#" index="i">
    <cfoutput>
            #csvdata['#i#'][currentRow]# - 
    </cfoutput>    
</cfloop>
</p>
</cfloop>

<!--- #7     *** INSERT SELECT UNION SELECT ***  --->
INSERT INTO tableName (column1)
SELECT '1' UNION ALL
SELECT '2' UNION ALL