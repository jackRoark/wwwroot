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
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<CFSETTING requestTimeOut = "25200">
<CFSET fileToRead_MCR               = "E:\sites\buyhardwaresupplies\testData\130619_MasterCrossReference.xls">
<CFSET worksheetInFileToRead_MCR   = "forCompare">
<CFSET fileToRead_SKUlist           = "E:\sites\buyhardwaresupplies\testData\1307_skulist.xls">
<CFSET worksheetInFileToRead_SKUlist   = "QOO">

<cfquery name="q_MCR" datasource="db_excel">
   SELECT sku
   FROM [#worksheetInFileToRead_MCR#$]
   IN '#fileToRead_MCR#' 'EXCEL 5.0;'
   WHERE sku <> '' AND sku IS NOT NULL
</cfquery>
<cfquery name="q_SKUlist" datasource="db_excel">
   SELECT sku
   FROM [#worksheetInFileToRead_SKUlist#$]
   IN '#fileToRead_SKUlist#' 'EXCEL 5.0;'
   WHERE sku <> '' AND sku IS NOT NULL
</cfquery>
<!------><CFDUMP VAR="#q_MCR#"><CFDUMP VAR="#q_SKUlist#">



<cfquery dbtype="query" name="q_notOrdered">
	select *
	from q_SKUlist
	WHERE cast(sku as LONG) NOT IN (#ValueList(q_MCR.sku)#)
</cfquery>
<!---
<cfquery dbtype="query" name="q_notOrdered">
	SELECT q_SKUlist.sku
	FROM q_SKUlist
	WHERE cast(q_SKUlist.sku as varchar) NOT IN (
		SELECT q_MCR.sku
		FROM q_MCR
	)
</cfquery>

<CFDUMP VAR="#ValueList(q_MCR.sku)#" name=notOrdered>--->
