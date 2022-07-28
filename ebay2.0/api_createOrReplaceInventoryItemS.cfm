<!--- ==========================================================================

   Template:    api_createOrReplaceInventoryItemS.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    7/29/18 4:56P Sunday  

Description:    api that inserts/updates inventory itemS
                
      Notes:    from api_createOrReplaceInventoryItem.cfm, description.cfm and
                createOrReplaceInventoryItem.json

                see outline onenote:coding>ebay2.0.>json%20generation/upload

                if youi don't break down q_allEbayItems and leave it at 10,000+
                records, each iteration takes about 55 seconds (*10,000=6.4 days)

                DEPRECATED ************************ see:
                json_bulkCreateOrReplaceInventoryItem.cfm
                api_bulkCreateOrReplaceInventoryItem.cfm
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<CFIF IsDefined("FORM.engage") OR IsDefined("URL.engage")><!--- come back with url parameter from a cfhttp timeout --->
    <!--- returning every nth --->
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        -- SELECT t.vc_sku AS firstOfNextBatch, t.vc_skuAlias
        -- FROM
        -- (
        --     SELECT vc_sku, vc_skuAlias, ROW_NUMBER() OVER (ORDER BY vc_skuAlias) AS rownum
        --     FROM tb_forEbay20
        -- ) AS t
        -- WHERE t.rownum % 30 = 0    -- or % 40 etc
        -- AND t.vc_sku > '6204457'
        -- ORDER BY t.vc_sku      

        SELECT TOP 1 tbe.vc_sku AS firstOfNextBatch, tbe.vc_skuAlias 
        FROM tb_forEbay20 tbe
        --only if enough qty
        INNER JOIN
            (
            SELECT vc_sku, MAX (si_maxrscQty) AS maxRSCqty, si_om
            FROM tb_detail5 
            GROUP BY vc_sku, si_om
        )tb5
        ON  tbe.vc_sku = tb5.vc_sku
        AND tb5.maxRSCqty >  tbe.si_omsPerTHIScase * tb5.si_om
        --only if image exists
        WHERE EXISTS (
                            SELECT *
                            FROM tb_liveImages tbi
                            WHERE tbe.vc_sku = tbi.vc_sku
                        )
        --only if not done yet
        -- AND (vc_statusCode IS NULL OR Left(vc_statusCode,3) <> '204')
        AND (dt_statusCode_spaceTime < '2018-08-20 03:57:28.450' OR dt_statusCode_spaceTime IS NULL)
        --only if categoryID exists
        AND vc_categoryID IS NOT NULL
        ORDER BY tbe.vc_sku
    </CFQUERY><!--- 
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
        SELECT vc_sku AS firstOfNextBatch, vc_skuAlias
        FROM tb_forEbay20
        
        WHERE vc_sku = '57104'
    </CFQUERY> --->
    <CFLOOP QUERY="q_iterator">
                    <!--- top nth --->
                    <CFQUERY NAME="q_allEbayItems" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0, 1, 0, 0)#">
                        SELECT TOP 1 vc_sku
                        FROM tb_forEbay20
                        WHERE vc_sku >= '#firstOfNextBatch#'
                        ORDER BY vc_sku ASC
                        -- ORDER BY NEWID()
                    </CFQUERY>
                    <CFLOOP query="q_allEbayItems"><!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvV loop --->
                        <cfset startTime = getTickCount()>
                        <CFQUERY NAME="q_singleDescItems" DATASOURCE="#application.bhs_inventory1#"><!--- vvvvvvvvvvvvvvvvv queries --->
                            SELECT vc_sku, vc_skuAlias, vc_title_fixedOver80, omtext1, omtext2, si_omsPerTHIScase, 
                                    DC_ITEMDIMENSIONSL, DC_ITEMDIMENSIONSW, DC_ITEMDIMENSIONSH, dc_ItemDimensionsM,
                                    vc_UPC12, vc_EAN13, vc_GTIN14, vc_mfg, vc_Brand, vc_Manufacturer, 
                                    vc_title_fixedUnder80, vc_shortDesc
                            FROM tb_forEbay20
                            WHERE vc_sku = '#vc_sku#'
                        </CFQUERY>
                        <!--- for L W H M:--------------------------------------------- --->
                        <CFSCRIPT>
                            struct_dims_original = {
                                "DC_ITEMDIMENSIONSL": q_singleDescItems.DC_ITEMDIMENSIONSL,
                                "DC_ITEMDIMENSIONSW": q_singleDescItems.DC_ITEMDIMENSIONSW,
                                "DC_ITEMDIMENSIONSH": q_singleDescItems.DC_ITEMDIMENSIONSH
                            };
                            struct_dims_sorted = StructSort(struct_dims_original, "numeric","asc");
                            struct_dims_sorted[1] = struct_dims_original.find(struct_dims_sorted[1]) * q_singleDescItems.si_omsPerTHIScase ^(1/2);
                            struct_dims_sorted[2] = struct_dims_original.find(struct_dims_sorted[2]) * q_singleDescItems.si_omsPerTHIScase ^(1/2);
                            struct_dims_sorted[3] = struct_dims_original.find(struct_dims_sorted[3]) * 1;
                            thisWeight            = q_singleDescItems.dc_itemdimensionsM             * q_singleDescItems.si_omsPerTHIScase;
                        </CFSCRIPT>
                        <!--- for aspects loop--------------------------------------------- --->
                        <CFQUERY NAME="q_aspects" DATASOURCE="#application.bhs_inventory1#">
                            SELECT vc_sku ,
                            Left(vc_bulletText,                   CHARINDEX(': ',vc_bulletText))   AS [thisAspectName],
                            RIGHT(vc_bulletText,LEN(vc_bulletText)-CHARINDEX(': ',vc_bulletText)-1) AS [thisAspectValue]
                            FROM tb_longDesc2_amz
                            WHERE vc_sku = '#vc_sku#'
                            AND   CHARINDEX(': '                ,vc_bulletText) > 0
                            AND   CHARINDEX('Number in Package:',vc_bulletText) = 0
                            AND   CHARINDEX('Product Name:'     ,vc_bulletText) = 0
                            AND   CHARINDEX('Packaging Type:'   ,vc_bulletText) = 0
                            AND Len(Left (vc_bulletText,                   CHARINDEX(': ',vc_bulletText)  )) < 41
                            AND Len(RIGHT(vc_bulletText,LEN(vc_bulletText)-CHARINDEX(': ',vc_bulletText)-1)) < 51            
                        </CFQUERY>
                        <!--- for images (and images in desc):----------------------------  ---> 
                        <CFQUERY NAME="q_imageFirst" DATASOURCE="#application.bhs_inventory1#">
                            SELECT TOP 1 vc_name 
                            FROM tb_liveImages 
                            WHERE vc_sku = '#vc_sku#' 
                            ORDER BY vc_name
                        </CFQUERY>
                        <CFQUERY NAME="q_imageList" DATASOURCE="#application.bhs_inventory1#">
                            SELECT vc_name 
                            FROM tb_liveImages 
                            WHERE vc_sku = '#vc_sku#' 
                            ORDER BY vc_name ASC
                        </CFQUERY>
                        <!--- for description:--------------------------------------------  ---> 
                        <CFQUERY NAME="q_bullets" DATASOURCE="#application.bhs_inventory1#">
                            SELECT vc_bulletText
                            FROM tb_longDesc2_amz
                            WHERE vc_sku = '#vc_sku#'
                            ORDER BY ti_sequenceNumber
                        </CFQUERY><!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ queries --->
                        <!--- work the description vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv desc --->
                        <CFSAVECONTENT VARIABLE="var_thisDescription">
                            <CFINCLUDE TEMPLATE="description.inc">
                        </CFSAVECONTENT>
                        <CFSCRIPT>
                            //minify description -----------------------------
                            //first remove comments
                            var_thisDescription = REReplace(var_thisDescription, "/\*([^*]|[\r\n]|(\*+([^*/]|[\r\n])))*\*+/", "","all");
                            //then remove 2 or more spaces mit/ohne line breaks
                            var_thisDescription = REReplace(var_thisDescription, "\s{2,}", "","all");
                            //then remove remaining line breaks
                            var_thisDescription = REReplace(var_thisDescription, "\n", "","all");
                            final_description = SerializeJSON(var_thisDescription);
                        </CFSCRIPT><!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ desc --->
                        <!--- json wrapped in cfsavecontent, spiiting out var_thisJSON vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv json --->
                        <CFINCLUDE TEMPLATE="json_createOrReplaceInventoryItem.cfm"><!--- 
                        <CFEXIT>     --->
                        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json --->
                        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
                        <CFSCRIPT>  
                            thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/inventory_item/";
                            thisSKU                   = "#q_singleDescItems.vc_skuAlias#";
                            thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisSKU;
                            thisMethodVerb            = "PUT";
                            thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
                            thisAuthorization         = "Bearer " & thisOauthToken;
                            //we're not gonna write a file for each fucking sku  :-) or course not
                        </CFSCRIPT>
                        <CFDUMP VAR="#var_thisJSON#" EXPAND="yes"><CFEXIT>
                        <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                                METHOD ="#thisMethodVerb#" timeout="3">
                            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
                            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
                            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
                            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US">
                            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
                        </CFHTTP>
                        <CFINCLUDE TEMPLATE="confirmAuthorizationSwitchesTEMP.inc">
                        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->
                        <CFQUERY NAME="u_statusCode" DATASOURCE="#application.bhs_inventory1#">
                            UPDATE tb_forEbay20
                            SET vc_statusCode = '#this_statusCode_long#', 
                                dt_statusCode_spaceTime = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                            WHERE vc_sku = '#vc_sku#'
                        </CFQUERY>
                        <CFOUTPUT>
                            q_iterator recordCount: #RecordCount# firstOfNextBatch: #q_iterator.firstOfNextBatch# --
                            #counter#.) >#vc_sku#<>#q_singleDescItems.vc_skuAlias#< 
                            made it to the end! HTTP status code #this_statusCode#
                            That took #(getTickCount()-startTime)#ms!
                        </CFOUTPUT><BR>
                        <CFFLUSH>
                        <CFSET counter ++>
                    </CFLOOP>
        
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_createOrReplaceInventoryItemS">
</FORM>