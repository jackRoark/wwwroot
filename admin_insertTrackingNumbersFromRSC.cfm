<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               2/20/2006  

Description:        see: 
                    http://www.macromedia.com/cfusion/knowledgebase/index.cfm?id=tn_18656
                    http://msdn.microsoft.com/library/default.asp?url=/library/en-us/off2000/html/acsqlINX.asp


Notes:              if tab doesn't work, try csv 

                    when you trim in the select statements, the name of the
                    column disappears
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFSET fileToRead = "E:\sites\buyHardwareSupplies\acenet\trackingNumbersList_updatedInSOL\rscE_tk4869.csv">

<CFQUERY NAME="q_tNsRSCorderNumbers" DATASOURCE="dsn_csvFiles"><!--- had set up dsn_scLateOrders at tab-delimited but doesn't work now dsn_csvFiles does ?! --->
    SELECT ups, rscOrderNumber, sku
    FROM #fileToRead#<!--- 
    ORDER BY rscOrderNumber --->
</CFQUERY>
<!--- 
    <OL>
<CFOUTPUT QUERY="q_tNsRSCorderNumbers">
    <CFIF Left(LTrim(Trim(ups)),2) NEQ "1z">
        <LI>#LTrim(Trim(ups))#,#rscOrderNumber#,#sku#
    <CFELSEIF >
    </CFIF>
</CFOUTPUT> --->

<!--- 
<CFDUMP VAR="#q_tNsRSCorderNumbers#">
<CFABORT SHOWERROR="just dumping"> --->


<CFLOOP QUERY="q_tNsRSCorderNumbers">
    <CFQUERY NAME="u_tNs" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_specialOrderListings
        SET ch_upsTrackingN = '#ups#'
        WHERE ch_orderNumber = '#rscOrderNumber#'
        AND  vc_stocknumber = #sku#<!--- 
        WHERE vc_commentsStorePON = '#ourOrderNumber#'  --->
    </CFQUERY>
</CFLOOP>


AND dt_invoiceDate > '12/1/2008'


**gotta say in notes of the ones I screwed up that