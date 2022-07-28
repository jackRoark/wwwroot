<!--- ==========================================================================

   Template:    api_createOffer.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/06/18 2:06A Monday

Description:    api that creates offer from an inventory item that was previosly
                created
                
      Notes:    createOrReplaceInventoryItem                                                                                                                 
                    send sku                                                                                                 
                createOffer                                                                         
                    send sku                                                 
                    offerId is returned                                                                                         
                publishOffer                                                 
                    send offerId                                                                                                                 
                listingId is returned        

                see onenote:coding>ebay2.0.>json%20generation/upload

                DEPRECATED ************************ see:
                json_createOffer.cfm
                api_bulkCreateOffer.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<CFSET counter = 1>

<CFIF IsDefined("FORM.engage")>
    <CFQUERY NAME="q_iterator" DATASOURCE="#application.bhs_inventory1#">
   
    </CFQUERY>
    <CFSET iteratorStart = 1>
    <CFSET iteratorEnd   = 25>
    <CFLOOP QUERY="q_iterator" startRow="#iteratorStart#" endRow="#iteratorEnd#">

                    <CFLOOP query="q_allEbayItems"><!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvV loop --->
                        <cfset startTime = getTickCount()>
                        <!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv queries --->
                        <!--- for price/qty:---------------------------------------------  ---> 


                        <!--- for desc include:-------------------------------------------  ---> 
                        <CFQUERY NAME="q_singleDescItems" DATASOURCE="#application.bhs_inventory1#">
                            SELECT vc_sku, vc_skuAlias, vc_title_fixedOver80, omtext1, omtext2, si_omsPerTHIScase, 
                                    --DC_ITEMDIMENSIONSL, DC_ITEMDIMENSIONSW, DC_ITEMDIMENSIONSH, dc_ItemDimensionsM,
                                    vc_UPC12, vc_EAN13, vc_GTIN14, vc_mfg, vc_Brand, vc_Manufacturer, 
                                    vc_title_fixedUnder80, vc_shortDesc
                            FROM tb_forEbay20
                            WHERE vc_sku = '#vc_sku#'
                        </CFQUERY>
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
                        <CFINCLUDE TEMPLATE="json_createOffer.cfm">
                        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ json --->
                        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
                        <CFSCRIPT>  
                            thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";
                            thisofferId               = "22410444018";
                            thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId;
                            thisMethodVerb            = "PUT";
                            thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
                            thisAuthorization         = "Bearer " & thisOauthToken;
                        </CFSCRIPT>
                        <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                                METHOD ="#thisMethodVerb#">
                            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
                            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
                            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
                            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US">
                            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#">
                        </CFHTTP>
                        <CFDUMP VAR="#CFHTTP.responseHeader#" EXPAND="yes">
                        <CFDUMP VAR="#CFHTTP.filecontent#" EXPAND="yes">
                        <CFINCLUDE TEMPLATE="confirmAuthorization.inc">
                        <!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ api send --->
                        <CFOUTPUT>
                            #counter#.) >#vc_sku#<>#q_singleDescItems.vc_skuAlias#< 
                            made it to the end! HTTP status code: #this_statusCode#
                            That took #(getTickCount()-startTime)#ms!</cfoutput><BR>
                        <CFFLUSH>
                        <CFSET counter ++>
                    </CFLOOP>












        <CFOUTPUT>
    q_iterator.CurrentRow: #q_iterator.CurrentRow#, iteratorStart: #iteratorStart#, iteratorEnd: #iteratorEnd#<BR></CFOUTPUT>
        
    <CFSET iteratorStart = iteratorStart + 25>
    <CFSET iteratorEnd   = iteratorEnd   + 25>
    </CFLOOP>

<CFELSE>
    nothing submited yet
</CFIF>

<FORM method="post">
    <INPUT type="submit" name="engage" value="api_createOffer">
</FORM>