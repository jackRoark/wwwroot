<!--- ==========================================================================

Template:       admin_getAcenetImagesLL.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 2/07/15 9:20P Saturday

Description:    quick and dirty get images from acenet

Notes:          from admin_getAcenetImagesNW.cfm

                !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                !!!!!!!  DEPRECATED !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<CFQUERY NAME="q_ll" DATASOURCE="#application.bhs_inventory1#" cachedwithin="#CreateTimeSpan(100, 0, 0, 0)#">
    SELECT stk_num from "bhs_inventory1"."dbo"."tb_detail"
    ORDER BY stk_num
</CFQUERY>

<cfswitch expression="url.picked_startRow">
<cfcase value="1"></cfcase>
</cfswitch>
<CFSWITCH expression="#url.this_chunk#">
        <CFCASE VALUE="1">
            <CFSET this_startRow = "1">
            <CFSET this_endRow = "5889">
        </CFCASE>
        <CFCASE VALUE="2">
            <CFSET this_startRow = "5890">
            <CFSET this_endRow = "11778">
        </CFCASE>
        <CFCASE VALUE="3">
            <CFSET this_startRow = "11779">
            <CFSET this_endRow = "17667">
        </CFCASE>
        <CFCASE VALUE="4">
            <CFSET this_startRow = "17668">
            <CFSET this_endRow = "23556">
        </CFCASE>
        <CFCASE VALUE="5">
            <CFSET this_startRow = "23557">
            <CFSET this_endRow = "29445">
        </CFCASE>
        <CFCASE VALUE="6">
            <CFSET this_startRow = "29446">
            <CFSET this_endRow = "35334">
        </CFCASE>
        <CFCASE VALUE="7">
            <CFSET this_startRow = "35335">
            <CFSET this_endRow = "41223">
        </CFCASE>
        <CFCASE VALUE="8">
            <CFSET this_startRow = "41224">
            <CFSET this_endRow = "47112">
        </CFCASE>
        <CFCASE VALUE="9">
            <CFSET this_startRow = "47113">
            <CFSET this_endRow = "53001">
        </CFCASE>
        <CFDEFAULTCASE>
            <CFSET this_startRow = "1">
            <CFSET this_endRow = "10">
        </CFDEFAULTCASE>  
</CFSWITCH>    
    <cfoutput>
<CFLOOP query="q_ll" startrow="#this_startRow#" endrow="#this_endRow#">
    
    <cfset thisSKU = Trim(stk_num)><!--- 
    <IMG src=https://images.aceservices.com/12/35/12354_A.eps_High.jpg> --->
<IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A.eps_High.jpg" width="10" height="10" alt="A">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v1.eps_High.jpg" width="10" height="10" alt="A_v1">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v2.eps_High.jpg" width="10" height="10" alt="A_v2">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v3.eps_High.jpg" width="10" height="10" alt="A_v3">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v4.eps_High.jpg" width="10" height="10" alt="A_v4">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v5.eps_High.jpg" width="10" height="10" alt="A_v5">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v6.eps_High.jpg" width="10" height="10" alt="A_v6">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v7.eps_High.jpg" width="10" height="10" alt="A_v7">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v8.eps_High.jpg" width="10" height="10" alt="A_v8">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v9.eps_High.jpg" width="10" height="10" alt="A_v9">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v10.eps_High.jpg" width="10" height="10" alt="A_v10">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v11.eps_High.jpg" width="10" height="10" alt="A_v11">
    <IMG src="https://images.aceservices.com/#Left(thisSKU,2)#/#Mid(thisSKU,3,2)#/#thisSKU#_A_v12.eps_High.jpg" width="10" height="10" alt="A_v12">
  <BR>
</CFLOOP>  </cfoutput>