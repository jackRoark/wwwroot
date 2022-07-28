<!--- ==========================================================================

   Template:    api_GetSuggestedCategories.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/03/18 3:32A Friday    

Description:    get the categoryID (required for offer) based on keywords
                
      Notes:    with the help of API Explorer:
                https://developer.ebay.com/my/api_test_tool?index=0&api=trading&call=GetSuggestedCategories&variation=xml&env=production

                see "merchClass prodGroup update.sql"                

                this should be changed so that first you find by upc, then by
                merchClass prodGroup if group count returned = 0
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>




<CFIF IsDefined("FORM.engage")>
            <CFQUERY NAME="q_names" DATASOURCE="#application.bhs_inventory1#">
                -- SELECT TOP 5 vc_UPC12
                -- FROM tb_forEbay20 
                -- WHERE 1=1

                -- --there's qty
                -- AND vc_sku IN (
                --     SELECT tbe.vc_sku 
                --     FROM tb_forEbay20 tbe
                --     INNER JOIN
                --         (
                --         SELECT vc_sku, MAX (si_maxrscQty) AS maxRSCqty, si_om
                --         FROM tb_detail5 
                --         GROUP BY vc_sku, si_om
                --     )tb5
                --     ON  tbe.vc_sku = tb5.vc_sku
                --     AND tb5.maxRSCqty >  tbe.si_omsPerTHIScase * tb5.si_om  
                -- )
                --it's active
                -- AND PATINDEX ( '%[0-9]%' , vc_publish_listingID ) > 0


                SELECT vc_UPC12
                FROM tb_forEbay20 tbe
                WHERE NOT EXISTS(
                    SELECT TOP 1 1
                    FROM tb_forEbay20_180816 tbeo
                    WHERE 
                    tbe.vc_sku = tbeo.vc_sku
                    AND
                    (
                        si_categoryCount > 0  --don't get these again
                        OR
                        ( 
                        vc_categoryIDviaUPC IS NOT NULL--don't get these again
                        AND 
                        vc_categoryIDviaUPC <> 'countIs0'
                        )
                    )
                )
                -- has not been gotten yet
                AND vc_categoryIDviaUPC IS NULL

                --it's not EAN-only (for now)
                AND PATINDEX ( '%[0-9]%' , Vc_UPC12 ) > 0
            </CFQUERY>

            <CFLOOP QUERY="q_names">
                    <CFSET startTime = getTickCount()>
                    <!--- keywords vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv keywords --->
                    <CFSAVECONTENT variable="var_thisxml">
                    <?xml version="1.0" encoding="utf-8"?>
                        <GetSuggestedCategoriesRequest xmlns="urn:ebay:apis:eBLBaseComponents">    
                            <ErrorLanguage>en_US</ErrorLanguage>
                            <WarningLevel>High</WarningLevel><!--- 
                          <Query><CFOUTPUT>#XMLFormat("#merchCls_desc#" & " " & "#prodGrp_desc#")#</CFOUTPUT></Query> --->
                          <Query><CFOUTPUT>#vc_UPC12#</CFOUTPUT></Query>
                        </GetSuggestedCategoriesRequest>
                    </CFSAVECONTENT>
                    <!--- keywords ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ keywords --->
                    <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
                    <CFSET thisOauthToken = FileRead("C:\Z\ebayTokens\token_auth.txt")>
                    <cfset eBayAuthToken="#thisOauthToken#" />
                    <CFSCRIPT>  
                        thisURI_ohneURLparameters = "https://api.ebay.com/ws/api.dll";
                        thisMethodVerb            = "POST";
                        thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
                    </CFSCRIPT>
                                            
                    <CFHTTP URL    ="#thisURI_ohneURLparameters#" 
                            METHOD ="#thisMethodVerb#" timeout="15">
                        <CFHTTPPARAM TYPE="header" NAME="X-EBAY-API-SITEID"              VALUE="0">
                        <CFHTTPPARAM TYPE="header" NAME="X-EBAY-API-COMPATIBILITY-LEVEL" VALUE="967">
                        <CFHTTPPARAM TYPE="header" NAME="X-EBAY-API-CALL-NAME"           VALUE="GetSuggestedCategories">
                        <CFHTTPPARAM TYPE="header" NAME="X-EBAY-API-IAF-TOKEN"           VALUE="#thisOauthToken#">
                        <CFHTTPPARAM TYPE="Body"                                         VALUE="#var_thisxml#">
                    </CFHTTP>
                    <CFINCLUDE TEMPLATE="confirmAuthorization.inc">

                    <CFSET var_xmlReceived = CFHTTP.FileContent>
                    <CFSET xmlParsed = XMLParse(var_xmlReceived)>
                    <CFSET thisRoot = xmlParsed.GetSuggestedCategoriesResponse>



<CFTRY>
    <CFSET thisCategoryID = "#xmlParsed.GetSuggestedCategoriesResponse.Errors.XmlText#">
    <CFCATCH TYPE="any">
        <CFABORT showerror="tryCaught" />
    </CFCATCH>
</CFTRY>
<CFABORT showerror="tryCatchNotCaught" />



                    <CFIF StructKeyExists(xmlParsed.GetSuggestedCategoriesResponse,"Errors")>
                        <CFOUTPUT>#xmlParsed.GetSuggestedCategoriesResponse.Errors.LongMessage.XmlText#</CFOUTPUT>
                        <CFDUMP VAR="#xmlParsed#" EXPAND="yes">
                        <CFSET thisCategoryCount = 7432>
                        <CFSET thisCategoryID    = "someError">
                        <cfabort showerror="someError" />

                    <CFELSE>


                            <CFSET thisCategoryCount="#xmlParsed.GetSuggestedCategoriesResponse.CategoryCount.XmlText#">
                            <CFIF  thisCategoryCount GT 0>
                                <CFTRY>
                                    <CFSET thisCategoryID   ="#xmlParsed.GetSuggestedCategoriesResponse.SuggestedCategoryArray.SuggestedCategory[1].Category.CategoryID.XmlText#">
                                    <CFCATCH TYPE="any">
                                        <CFSET thisCategoryID = "keine">
                                    </CFCATCH>
                                </CFTRY>
                            <CFELSE>
                                <CFSET thisCategoryID = "countIs0">
                            </CFIF>
                                
                    </CFIF><!--- 
                            das ID: <CFOUTPUT>#thisCategoryID#</CFOUTPUT>
                            <CFDUMP VAR="#xmlParsed#" EXPAND="yes"><CFEXIT> --->
                            <!--- api send ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api --->
                            <!--- categoryID ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ categoryID ---><!--- 
                            <CFQUERY NAME="u_categoryID" DATASOURCE="#application.bhs_inventory1#">
                                -- update 3
                                UPDATE
                                    tb_forEbay20
                                SET
                                    vc_categoryID ='#thisCategoryID#'
                                WHERE 
                                    vc_sku IN (
                                        SELECT tb5.vc_sku
                                        FROM tb_detail5 tb5, tb_merchCls tbm, tb_prodGrp tbp
                                        WHERE tb5.ch_merchClass = tbm.merchCls_id
                                        AND   tb5.ch_prodGroup  = tbp.prodGrp_id
                                        AND tbm.merchCls_desc = '#merchCls_desc#'
                                        AND tbp.prodGrp_desc  = '#prodGrp_desc#'
                                )                                        
                            </CFQUERY> --->
                            <!--- categoryID ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ categoryID --->
                            <!--- categoryID ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ categoryIDviaUPC --->
                            <CFQUERY NAME="u_categoryID" DATASOURCE="#application.bhs_inventory1#">
                                -- update 3
                                UPDATE
                                    tb_forEbay20
                                SET
                                    vc_categoryIDviaUPC ='#thisCategoryID#',
                                    si_categoryCount = #thisCategoryCount#
                                WHERE 
                                    vc_UPC12 = '#vc_UPC12#'
                            </CFQUERY>
                            <!--- categoryID ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ categoryIDviaUPC --->
                            <CFOUTPUT><!--- 
                                #counter#.) >#merchCls_desc#<>#prodGrp_desc#< >#thisCategoryID#<made it to the end! HTTP status code #this_statusCode# --->
                                #counter#.) >#vc_UPC12#<>#thisCategoryID#<>#thisCategoryCount#<made it to the end! HTTP status code #this_statusCode#
                                That took #(getTickCount()-startTime)#ms!</cfoutput><BR>
                            <CFFLUSH>
                    <CFSET counter ++>
            </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_GetSuggestedCategories">
</FORM>