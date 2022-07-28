<!--- ==========================================================================

Template:       admin_quantities.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 3/15/15 11:24A Sunday

Description:    update dB with total quantity from 4 RSCs quantities as well as
                other details, like

Notes:          see "bhs 2.0 column headers tb_detail3" and "admin 2.0" google 
                docs

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin2.0.css">
<BODY>
<CFPARAM NAME="aceNumber" DEFAULT="1398213">
<CFPARAM NAME="qtyL_rscX" DEFAULT="0">
<CFPARAM NAME="qtyP_rscI" DEFAULT="0">
<CFPARAM NAME="qtyS_rscS" DEFAULT="0">
<CFPARAM NAME="qty_rscE" DEFAULT="0">
<CFPARAM NAME="qty_rscF" DEFAULT="0">
<CFPARAM NAME="skuIsOn" DEFAULT="6">
<CFPARAM NAME="imageDefault" DEFAULT="z">d
<CFPARAM NAME="imageGT1" DEFAULT=false>
<CFINCLUDE template="/udf_getValueZwischenPhrases.inc">


<CFIF IsDefined("FORM.textArea_longDesc")>
    <CFSET array_lines = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <CFLOOP FROM="1" TO="#ArrayLen(array_lines)#" INDEX="i">

		<CFSET thisLine = Trim(array_lines[i])>
		<CFSWITCH expression="#i#">
			<CFCASE value="2">
				<CFSET longTitle = thisLine>
			</CFCASE>
			<CFCASE value="3">
		        <CFSCRIPT>
		            cookieCrumb      = thisLine;
		            comGroup_number  = fn_getValueZwischenPhrases(cookieCrumb,"Click to view items from:"," - ");
		            comGroup_name    = fn_getValueZwischenPhrases(cookieCrumb," - ","arrow");
		            merchClass_number= fn_getValueZwischenPhrases(cookieCrumb,"arrow","4");
		            merchClass_name  = fn_getValueZwischenPhrases(cookieCrumb,merchClass_number & " - "        ,"arrow",Find(merchClass_number,cookieCrumb));
		            prodGroup_number = fn_getValueZwischenPhrases(cookieCrumb,merchClass_name   & "  arrow"    ," - "  ,  Find(merchClass_name,cookieCrumb));
		            prodGroup_name   = fn_getValueZwischenPhrases(cookieCrumb, "arrow " & prodGroup_number & " - ", Len(cookieCrumb));
		        </CFSCRIPT>
			</CFCASE>
			<!--- 4 - 10 should probably be done like the cfscript below --->
            <CFCASE value="4">
                <!--- everything gets pushed down two rows, when "replaced sku" exists --->
                <CFIF thisLine EQ "Replaced SKU:"><CFSET skuIsOn = 8></CFIF>
                <CFIF thisLine EQ "Restricted"><H1 style=color:red>turn it into a cd!</H5><!--- <cfabort showerror="turn it into a cd!"> ---></CFIF>
                <CFIF thisLine EQ "Cancelled" OR thisLine EQ "Closeout"><H2 style=color:red>turn it into a cw if total qty < velocity factor!</H5><!--- <cfabort showerror="turn it into a cw!"> ---></CFIF>
            </CFCASE>
            <CFCASE value="5">
                <!--- everything gets pushed down three rows, when "future" AND "replaced sku" exists --->
                <CFIF thisLine EQ "Replaced SKU:" OR thisLine EQ "Replacement:"><CFSET skuIsOn = 9></CFIF>
                <CFIF thisLine EQ "Restricted"><cfabort showerror="turn it into a cd!"></CFIF>
            </CFCASE>
            <CFCASE value="6">
                <CFIF skuIsOn EQ 6><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="7">
                <CFIF skuIsOn EQ 6><CFSET shortDesc = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="8">
                <CFIF skuIsOn EQ 8><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="9">
                <CFIF skuIsOn EQ 8><CFSET shortDesc = thisLine></CFIF>
                <CFIF skuIsOn EQ 9><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="10">
                <CFIF skuIsOn EQ 9><CFSET shortDesc = thisLine></CFIF>
            </CFCASE>
		</CFSWITCH>

		<CFSWITCH expression="#Left(thisLine,7)#">
			<CFCASE value="Loxley ">
				<CFIF Find("$",thisLine) EQ 0><cfabort showerror="TURN ON PRICES!"></CFIF>
                <CFSET qtyL_rscX = fn_getValueZwischenPhrases(thisLine,"Loxley (X)")>
			</CFCASE>
			<CFCASE value="Princet">
                <CFSET qtyP_rscI = fn_getValueZwischenPhrases(thisLine,"Princeton (I)")>
			</CFCASE>
			<CFCASE value="Sacrame">
                <CFSET qtyS_rscS = fn_getValueZwischenPhrases(thisLine,"Sacramento (S)")>
			</CFCASE>
            <CFCASE value="Wilton ">
                <CFSET qty_rscE = fn_getValueZwischenPhrases(thisLine,"Wilton (E)")>
            </CFCASE>
            <CFCASE value="Tampa (">
                <CFSET qty_rscF = fn_getValueZwischenPhrases(thisLine,"Tampa (F)")>
            </CFCASE>
			<CFDEFAULTCASE>
			</CFDEFAULTCASE>
		</CFSWITCH>

		<cfscript>
            if(Left(thisLine,10) IS "Case Pack:")              {casePack = Replace(thisLine,"Case Pack:","");}
            if(Left(thisLine,23) IS "Expected Delivery Date:") {expectedDeliveryDate = Replace(thisLine,"Expected Delivery Date:","");}


		</cfscript>
    </CFLOOP>
	<CFOUTPUT>
		<table>
            <!--- tb_qty --->
            <tr><td>qtyL_rscX</td><td>#qtyL_rscX#</td></tr>
            <tr><td>qtyP_rscI</th><td>#qtyP_rscI#</th></tr>
            <tr><td>qtyS_rscS</td><td>#qtyS_rscS#</td></tr>
            <tr><td>qty_rscE</td><td>#qty_rscE#</td></tr>
            <tr><td>qty_rscF</td><td>#qty_rscF#</td></tr>

            <tr class="border:solid black 1px"><td></td><td></td></tr>
			<tr><td>longTitle</td><td>#longTitle#</td></tr>
			<tr><td>comGroup, ##</td><td>#comGroup_name#, #comGroup_number#</td></tr>
			<tr><td>merchClass, ##</td><td>#merchClass_name#, #merchClass_number#</td></tr>
			<tr><td>prodGroup, ##</td><td>#prodGroup_name#, #prodGroup_number#</td></tr>
			<tr><td>sku</td><td>#sku#</td></tr>
			<tr><td>shortDesc</td><td>#shortDesc#</td></tr>

            <tr><td>casePack</td><td>#casePack#</td></tr><!---
            <tr><td>qty_rscE</td><td>#qty_rscE#</td></tr>
            <tr><td>qty_rscE</td><td>#qty_rscE#</td></tr>
            <tr><td>qty_rscE</td><td>#qty_rscE#</td></tr>
            <tr><td>qty_rscE</td><td>#qty_rscE#</td></tr> ---></table>
	</CFOUTPUT>
</CFIF>


<CFOUTPUT><!---
    <CFIF firstBullet NEQ ""> --->

    <DIV CLASS="detailUsed" STYLE="font-weight:normal;FONT-SIZE: 10pt;border:1px solid green">
    <B STYLE="color:green">raw data hey! <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B>
        <BR>

<li CLASS=instructions>select "Ship to Customer"
<li CLASS=instructions>click "See Other RSC Quantities"
<li CLASS=instructions>ctrl A
<li CLASS=instructions>copy and paste below
<li CLASS=instructions>click "Save"


        <FORM NAME="form3_longDesc" METHOD="post">
            <B STYLE="color:green">Enter new Description for <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B><br />
            <TEXTAREA NAME="textArea_longDesc" STYLE="width:300;height:220;font:8pt 'MS Sans Serif'" ONCLICK="javascript:this.select()"></TEXTAREA><BR>
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="save">
        </FORM>
    </DIV>
</CFOUTPUT>h
