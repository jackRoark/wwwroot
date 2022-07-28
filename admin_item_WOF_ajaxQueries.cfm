
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<!--- when quantity is changed ---><!--- 
<CFIF IsDefined("FORM.text_qtyNew")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET in_qty = #FORM.text_qtyNew#
        WHERE pk_orderLineID = #FORM.hidden_qtyNew#
    </CFQUERY>
</CFIF> --->
<CFSET newValue = URL.lineID + 1>
<CFSET newValue2 = URL.qtyNew + 2>
<cfoutput>#newValue#</cfoutput>,<cfoutput>#newValue2#</cfoutput>