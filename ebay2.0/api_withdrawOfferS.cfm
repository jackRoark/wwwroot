<!--- ==========================================================================

   Template:    api_withdrawOfferS.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.1
       Date:    11/12/18 5:10A Monday

Description:    "un-publish" an offer
                
      Notes:    see api_withdrawOffer.cfm

                pass in just the offerID
                    
=========================================================================== --->
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>




<FORM method="post">
    <INPUT type="submit" name="engage"   value="api_withdrawOfferS">
</FORM>

<CFIF IsDefined("FORM.engage")>

                    <CFQUERY NAME="q_qty1" DATASOURCE="#application.bhs_inventory1#">

  SELECT
    vc_sku 
    ,vc_skuAlias
    ,vc_offer_offerID AS thisOfferID

    --these 3 are just for research
    ,vc_publish_listingID
    ,vc_bulkPQ_statusCode
    ,dt_bulkPQ_spaceTime

    ,sm_cqdRetail
FROM 
    tb_forEbay20_xmasLights
-- WHERE 
--     vc_skuAlias IN (
--        SELECT  [Custom Label]
--           FROM [dbo].FileExchange_Response_46642839
--     )
    
--     AND 
--           (       
--           vc_bulkPQ_statusCode <> 'withdrawn' --this by itself does not allow NULLs through
--           OR 
--           vc_bulkPQ_statusCode IS  NULL
--           )


--       --AND 
--    --        vc_bulkPQ_statusCode <> 'withdrawn'
--    --          vc_bulkPQ_statusCode IS NOT NULL

ORDER BY vc_skuAlias       
                    </CFQUERY><!--- 
<CFDUMP VAR="#q_qty1.recordcount#" EXPAND="yes"><CFEXIT> --->
                    <CFOUTPUT query="q_qty1"><!--- 
                        <CFIF CurrentRow GT 3159>   --->
                                    <CFSCRIPT>                   
                                        thisURI_ohneURLparameters = "https://api.ebay.com/sell/inventory/v1/offer/";
                                        thisofferId               = "#thisOfferId#";
                                        thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId & "/withdraw";//doesn't include trailing slash like publishOffer
                                        thisMethodVerb            = "POST";
                                        thisOauthToken            = FileRead("C:\Z\ebayTokens\token_auth.txt");
                                        thisAuthorization         = "Bearer " & thisOauthToken;
                                    </CFSCRIPT>

                                    <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                                            METHOD ="#thisMethodVerb#" timeout="3">
                                        <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
                                        <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json">
                                        <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
                                    </CFHTTP>
                                    <CFINCLUDE TEMPLATE="confirmAuthorization.inc">

                                    <CFIF this_statusCode NEQ "408">
                                        <CFSET var_jsonReceived = CFHTTP.FileContent>
                                        <CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>

                                        #CurrentRow#) offerID that form submitted: #thisofferId#

                                        <CFIF StructKeyExists(jsonDeserialized,"warnings") OR 
                                                (
                                                    StructKeyExists(jsonDeserialized,"errors") 
                                                    AND 
                                                    (
                                                    this_statusCode EQ "500"
                                                    OR 
                                                    this_statusCode EQ "400"
                                                    )
                                                )>
                                            <BR><B>warnings</B> found! NOT CFEXIT-ed<!--- <CFEXIT> ---><!--- <CFABORT showerror="<BR><B>warnings</B> found! CFEXIT-ed"> --->
                                            <CFDUMP VAR="#CFHTTP.FileContent#" EXPAND="yes" label="warning [dump of CFHTTP.FileContent] status code was (((#this_statusCode_long#))) for above CONTINUE">

                                            <CFIF StructKeyExists(jsonDeserialized,"warnings")>
                                                <CFSET thisError = jsonDeserialized.warnings[1].errorId>
                                            <CFELSEIF StructKeyExists(jsonDeserialized,"errors")>
                                                <CFSET thisError = jsonDeserialized.errors[1].errorId>
                                            <CFELSE>
                                                <CFSET thisError = "wtff">
                                            </CFIF>    

                                            <CFQUERY NAME="u_bulkPQ" DATASOURCE="#application.bhs_inventory1#">
                                                UPDATE tb_forEbay20
                                                SET vc_bulkPQ_statusCode = '#thisError#',
                                                    dt_bulkPQ_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                                                WHERE vc_offer_offerID = '#thisofferId#'
                                            </CFQUERY>
                                            updated #thisofferId# with #thisError#  

                                        <!---
                                        <CFELSEIF StructKeyExists(jsonDeserialized,"errors") AND this_statusCode EQ "500">
                                           <!--- continue (it's not us)--->
                                           <BR><B>errors</B> found! CFEXIT-ed<!--- <CFEXIT> ---><!--- <CFABORT showerror="<BR><B>errors</B> found! CFEXIT-ed"> --->
                                           <CFDUMP VAR="#CFHTTP.FileContent#" EXPAND="yes" label="error[dump of CFHTTP.FileContent] status code was (((#this_statusCode_long#))) for above CONTINUE">
                                         --->
                       
                                        <CFELSEIF StructKeyExists(jsonDeserialized,"errors") AND this_statusCode EQ "401">
                                            <!--- DON"T continue (gotta log in again)--->
                                            <BR><B>errors</B> found! CFEXIT-ed<CFEXIT><!--- <CFABORT showerror="<BR><B>errors</B> found! CFEXIT-ed"> --->
                                            <CFDUMP VAR="#CFHTTP.FileContent#" EXPAND="yes" label="error[dump of CFHTTP.FileContent] status code was (((#this_statusCode_long#))) for above CONTINUE">


                                        <CFELSEIF StructKeyExists(jsonDeserialized,"errors")>
                                            <BR><B><SPAN color:red>UNKNOWN </SPAN>errors</B> found! CFEXIT-ed<CFEXIT><!--- <CFABORT showerror="<BR><B>errors</B> found! CFEXIT-ed"> --->
                                            <CFDUMP VAR="#CFHTTP.FileContent#" EXPAND="yes" label="error[dump of CFHTTP.FileContent] status code was (((#this_statusCode_long#))) for above CONTINUE">
                                        <CFELSE>

                                            listingID returned: #jsonDeserialized.listingId#

                                            <!--- re-using vc_bulkPQ_statusCode column --->
                                            <CFQUERY NAME="u_bulkPQ" DATASOURCE="#application.bhs_inventory1#">
                                                UPDATE tb_forEbay20
                                                SET vc_bulkPQ_statusCode = 'withdrawn',
                                                    dt_bulkPQ_spaceTime  = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                                                WHERE vc_publish_listingID = '#jsonDeserialized.listingId#'
                                            </CFQUERY>
                                            
                                        </CFIF>
                                    <CFELSE>
                                        #CurrentRow#) #thisOfferId# was a <B>408 Request Time-out</B> jumpinig out of loop<BR>
                                    </CFIF>    

                                    <hr style="background-color:darkgreen">
                                    <CFFLUSH><!--- 
                        </CFIF>   --->

                    </CFOUTPUT>


<CFELSE>
    nothing submitted yet
</CFIF>
