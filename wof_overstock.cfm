<!--- ==========================================================================

Template:           asdf.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               2/20/2006

Description:        see:
                    http://www.macromedia.com/cfusion/knowledgebase/index.cfm?id=tn_18656
                    http://msdn.microsoft.com/library/default.asp?url=/library/en-us/off2000/html/acsqlINX.asp


Notes:

=========================================================================== --->

<CFSETTING requestTimeOut = "25200">
<CFSET fileToRead               = "E:\sites\buyhardwaresupplies\testData\overstock_130625.xls">
<CFSET worksheetInFileToRead    = "Sheet1">

<cfquery name="q_overstockSKUs" datasource="db_excel">
   SELECT *
   FROM [#worksheetInFileToRead#$]
   IN '#fileToRead#' 'EXCEL 5.0;'
</cfquery>
<!---<CFDUMP VAR="#q_overstockSKUs#">--->




<CFLOOP QUERY="q_overstockSKUs">

<cfquery name="q_wofSKUs"  DATASOURCE="#application.bhsOrderInfo1#">
SELECT *
    FROM tb_opaWOF
    WHERE dt_tuesdayOrder = '06/25/13'
    AND (b_moved <> 1 OR b_moved IS NULL)
	AND VC_SKU = '#q_overstockSKUs.SKU#'


</cfquery>
<CFIF q_wofSKUs.VC_SKU NEQ ''>
<CFDUMP VAR="#q_wofSKUs.VC_SKU#">, <CFDUMP VAR="#q_wofSKUs.VC_DESC#">, warehouse shelf no.: <CFDUMP VAR="#q_overstockSKUs.shelf#"><BR>
</CFIF>

</CFLOOP>

