<!--- ==========================================================================

Template:       updateFrom_qtysDesc.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 8/28/15 6:37A Sunday

Description:    updateFrom_otherRSCqtys.cfm & updateFrom_desc.cfm combined

                skip list in SESSION has been deprecated, but not all code
                pertaining to it has been cleaned up

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>Admin2.0</TITLE>
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
<SCRIPT>
     $(document).ready(function() {
        $("#id_imageMismatch").click(function () {
           $(".tdImage").addClass("tdImageSelected");

        });
     });
</SCRIPT>

<!--- include login stuff whether logged in or not --->
<CFINCLUDE TEMPLATE="login.inc" RUNONCE="false">
<!--- but if not, only show the form --->
<CFIF IsDefined("SESSION.personloggedin") EQ false>
    <CFEXIT METHOD="EXITTEMPLATE">
</CFIF>
<!--- 
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin2.0.css"> --->
<STYLE>
BODY,A{font-family:verdana;font-size:11px;}d
TABLE,TD{
    font-family:verdana;font-size:11px;
    border-collapse:collapse;border-spacing:0;
    border: 1px solid lightgray;
    white-space: nowrap;padding:4px}
.stepsHeader{font-weight: bold;}    
.instructions{}
.dividingCell{border:solid black 1px}
.textAreaa{width:300;height:220;font:9pt 'Arial'}
.okMessage{font-weight: bold;font-size: 17px;background-color: yellow;padding: 10px;color:darkgreen;}
.grayedOut{color:#999999;font-size:11px;}
.skuBox{font-weight: bold;font-size: 14px;width: 60px;border: 1px solid gray;text-align: center}
.icons{padding-right: 20px}
.errorDiv{background-color:yellow;font-family:verdana;font-size:17px;color:red;padding:50;text-align: center;}
.errorDivA{font-family:verdana;font-size:17px;color:blue;}
.class_login{color:green;float: right;}
.tdImage{font-size: 9px;text-align: center;vertical-align: top;color:#666666;}
.tdImageSelected{font-size: 9px;text-align: center;vertical-align: top;color:red;}
/*image admin******************************/
.class_div_main   {background-color:yellow    ;display: table-cell;border: 3px black solid                                 }
.class_div_header {background-color:brown     ;                                                         text-align: center;}
.class_div_default{background-color:lightgreen;display:flex;justify-content:center;align-items:center;                     }
.class_div_bhs    {background-color:beige     ;float:left ;min-height: 40px;min-width:49%;max-width:49%;text-align: center;}
.class_div_acenet {background-color:lightblue ;float:right;min-height: 40px;min-width:49%;max-width:49%;text-align: center;}
.class_img_bhs    {                                                                       max-width:100px;                 }
.class_img_acenet {                                                                       max-width:100px;            }


.class_div_header{font-weight: bold;font-size: 14px;color:beige;}
</STYLE>
<meta http-equiv="refresh" content="1200; url=updateFrom_qtysDesc.cfm?loggedOut">
<BODY>
<CFPARAM NAME="qtyL_rscX" DEFAULT="0">
<CFPARAM NAME="qtyP_rscI" DEFAULT="0">
<CFPARAM NAME="qtyS_rscS" DEFAULT="0">
<CFPARAM NAME="qtyW_rscE" DEFAULT="0">
<CFPARAM NAME="qtyT_rscF" DEFAULT="0">
<CFPARAM NAME="skuIsOn" DEFAULT="6">
<CFPARAM NAME="exctractedSKU" DEFAULT="0">
<CFPARAM NAME="skipThisOne" DEFAULT="false">
<CFPARAM NAME="thisStatus" DEFAULT="Hl">

<CFPARAM NAME="imageExistsA" DEFAULT="false">
<CFPARAM NAME="imageExistsV" DEFAULT="false">
<CFPARAM NAME="imageExistsLA" DEFAULT="false">

<CFSET theRegex = "(\b\d{7}\b|\b\d{5}\b)">
<CFINCLUDE template="/udf_getValueZwischenPhrases.inc">
<CFIF IsDefined("SESSION.list_skipTheseSKUs") EQ false>
    <CFSET SESSION.list_skipTheseSKUs = "00000">
</CFIF>


<!--- 3 conditions: ---------------------------------------------------------------
        1.) coming from skipped, 
        2.) comiing from filled out form, 
                1.) tb_qtys
                2.) tb_detail2
                3.) tb_GTINmfg
                4.) tb_commGrp
                    tb_prodGrp
                    tb_merchCls
                5.) tb_canceledNew_admin
        3.) default--showing form (also, coming back from error or changed number)
------------------------------------------------------------------------------- --->
<CFIF IsDefined("URL.skuOfSkipped")>
    <CFQUERY NAME="q_exists_canceledNew0" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 in_aceNumber
        FROM  tb_canceledNew_admin
        WHERE in_aceNumber = '#URL.skuOfSkipped#'
    </CFQUERY>
    <CFIF q_exists_canceledNew0.RecordCount EQ 0>
        <CFQUERY NAME="i_skips" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_canceledNew_admin(
                in_aceNumber,
                dt_dateUpdated,
                ch_status,
                vc_reasonDeleted
                )
            VALUES(
                #url.skuOfSkipped#,
                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                'nw',
                'skipped--only date and status (nw) was INSERTED'
                )
        </CFQUERY>
        <DIV style="background-color:red">
             inserted into tb_canceledNew_admin
        </DIV>
    <CFELSE>
        <CFQUERY NAME="u_skips" DATASOURCE="#application.bhs_inventory1#">
            UPDATE tb_canceledNew_admin
            SET
                dt_dateUpdated = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                ch_status = 'nw',
                vc_reasonDeleted = 'skipped--only date and status (nw) was UPDATED'
            WHERE in_aceNumber = #url.skuOfSkipped#
        </CFQUERY>
        <DIV style="background-color:orange">
             updated tb_canceledNew_admin <A HREF="updateFrom_qtysDesc.cfm">start again</A>
        </DIV>
    </CFIF>
    <!---  delete from tb5a --->
    <CFQUERY name="d_tb5a" DATASOURCE="#application.bhs_inventory1#">
        DELETE
        FROM tb_detail5_admin
        WHERE vc_sku = '#url.skuOfSkipped#'
    </CFQUERY>
    <CFIF SESSION.personloggedin NEQ "tillie">
        <CFLOCATION URL="updateFrom_qtysDesc.cfm" ADDTOKEN="no">
    </CFIF>
<!--- 222222222222222 --->
<CFELSEIF IsDefined("FORM.textArea_qtysPlusAll")>
    <CFIF IsDefined("FORM.radio_shipToCustomer") EQ false>
        <DIV CLASS="errorDiv">
            you skipped step 2!<BR>
            <a href="?backFromError=<CFOUTPUT>#FORM.hidden_aceNumber#</CFOUTPUT>" class="errorDivA">go back</A>
        </DIV>
        <CFEXIT METHOD="EXITTEMPLATE">
    </CFIF>
    <CFIF
        IsDefined("FORM.checkbox_aceHouse")  EQ false AND
        IsDefined("FORM.checkbox_madeInUSA") EQ false AND
        IsDefined("FORM.checkbox_hazmat")    EQ false AND
        IsDefined("FORM.checkbox_emergency") EQ false >
        <DIV CLASS="errorDiv">
            you skipped step 3!<BR>
            <a href="?backFromError=<CFOUTPUT>#FORM.hidden_aceNumber#</CFOUTPUT>" class="errorDivA">go back</A>
        </DIV>
        <CFEXIT METHOD="EXITTEMPLATE" />
    </CFIF>
    <!--- there's a cfabort for this already
    <CFIF Len(Trim(FORM.textArea_qtysPlusAll) LT 1)>
        <cfdump var="#Len(Trim(FORM.textArea_qtysPlusAll))#" />
        <DIV CLASS="errorDiv">
            you skipped step 4!<BR>
            <a href="javascript:history.back()">go back</A> and start over!
        </DIV>
        <CFEXIT METHOD="EXITTEMPLATE" />
    </CFIF>     --->
    <!--- start qtys, etc ================================================================================= --->
    <CFSET array_lines = ListToArray(FORM.textArea_qtysPlusAll,#chr(13)#)>
    <CFLOOP FROM="1" TO="#ArrayLen(array_lines)#" INDEX="i">
        <CFSET thisLine = Trim(array_lines[i])>

        <CFSCRIPT>
            // <!--- find 5- or 7-digit number (that's by itself) to get sku --->
            // <!--- this works when even "Replacement:" sku appears because the SKU comes after --->
            //why do above html comments break script ?
            if(REFind(theRegex, thisLine, 1) GT 0 AND Len(thisLine) LTE 7 ){
                sku_posLen = REFind(theRegex,  thisLine, 1, True);
                exctractedSKU = Mid(thisLine, sku_posLen.pos[1], sku_posLen.len[1]);
                skuIsOn = #i#;
            }
            // if(Find("Search result for ", thisLine) GT 1){ //<----shouldn't this me a zero???
            //     fuckingPhrase = Mid(thisLine, Find("Search result for ", thisLine), Len(thisLine));
            //     Replace(thisLine, fuckingPhrase, "");
            // }
            //from test_regex4.cfm
            regex_grabbSearchResultsFor = "Search result for +([0-9]+)";
            thisLine = REReplace(thisLine, regex_grabbSearchResultsFor,"","ALL");
            regex_grabbCGNumber = "(?<=:\s)(\d{2})(?=\s)";
            regexCompiled_grabbCGNumber = createObject("java","java.util.regex.Pattern").compile(regex_grabbCGNumber);
            Matcher = regexCompiled_grabbCGNumber.matcher(thisLine);
            while (Matcher.find()){
                cgNumber = matcher.group();
                comGroup_number = cgNumber;
            }
            regex_grabbCGName = "(?<=\s-\s)(.*)(?=\s\sarrow\s\d{3})";
            regexCompiled_grabbCGName = createObject("java","java.util.regex.Pattern").compile(regex_grabbCGName);
            Matcher = regexCompiled_grabbCGName.matcher(thisLine);
            while (Matcher.find()){
                cgName = matcher.group();
                comGroup_name = cgName;
            }
            regex_grabbMCnumber = "(?<=arrow\s)(\d{3})(?=\s)";
            regexCompiled_grabbMCnumber = createObject("java","java.util.regex.Pattern").compile(regex_grabbMCnumber);
            Matcher = regexCompiled_grabbMCnumber.matcher(thisLine);
            while (Matcher.find()){
                mcNumber = matcher.group();
                merchClass_number = mcNumber;
            }
            regex_grabbMCname = "(?<=\d{3}\s-\s)(.*)(?=\s\sarrow)";
            regexCompiled_grabbMCname = createObject("java","java.util.regex.Pattern").compile(regex_grabbMCname);
            Matcher = regexCompiled_grabbMCname.matcher(thisLine);
            while (Matcher.find()){
                mcName = matcher.group();
                merchClass_name = mcName;
            }
            regex_grabbPGnumber = "(?<=\sarrow\s)(\d{2})(?=\s)";
            regexCompiled_grabbPGnumber = createObject("java","java.util.regex.Pattern").compile(regex_grabbPGnumber);
            Matcher = regexCompiled_grabbPGnumber.matcher(thisLine);
            while (Matcher.find()){
                pcNumber = matcher.group();
                prodGroup_number = pcNumber;
            }
            regex_grabbPGname = "(?<=arrow\s\d{2}\s-\s)(.*)";
            regexCompiled_grabbPGname = createObject("java","java.util.regex.Pattern").compile(regex_grabbPGname);
            Matcher = regexCompiled_grabbPGname.matcher(thisLine);
            while (Matcher.find()){
                pgName = matcher.group();
                prodGroup_name = pgName;
            }
        </CFSCRIPT>
		<CFSWITCH expression="#i#"><!---
			<CFCASE value="2">
				<CFSET longTitle = thisLine>
			</CFCASE> --->
			<CFCASE value="3">
		        <CFSCRIPT>
		        </CFSCRIPT>
			</CFCASE>
			<!--- 4 - 10 should probably be done like the cfscript below...and do something different with restricted, closeout, --->
            <CFCASE value="4">
                <!--- everything gets pushed down two rows, when "replaced sku" exists --->
                <CFIF thisLine EQ "Replaced SKU:"><CFSET skuIsOn = 8></CFIF>
                <CFIF thisLine EQ "Restricted"><CFSET thisStatus = "Hr"></CFIF>
                <CFIF thisLine EQ "Cancelled" OR thisLine EQ "Closeout"><CFSET thisStatus = "Hc"></CFIF>
            </CFCASE>
            <CFCASE value="5">
                <!--- everything gets pushed down three rows, when "future" AND "replaced sku" exists --->
                <CFIF thisLine EQ "Replaced SKU:" OR thisLine EQ "Replacement:"><CFSET skuIsOn = 9></CFIF>
                <CFIF thisLine EQ "Restricted"><CFSET thisStatus = "Hr"></CFIF>
                <CFIF skuIsOn  EQ 5><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="6">
                <CFIF skuIsOn EQ 6><CFSET sku       = thisLine></CFIF>
                <CFIF skuIsOn EQ 5><CFSET shortDesc = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="7">
                <!--- not used?>>yes for validation --->
                <CFIF skuIsOn EQ 6><CFSET shortDesc = thisLine></CFIF>
                <CFIF skuIsOn EQ 7><CFSET sku       = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="8">
                <CFIF skuIsOn EQ 8><CFSET sku = thisLine></CFIF>
                <!--- ex: 9322231 (no title) --->
                <CFIF skuIsOn EQ 7><CFSET shortDesc = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="9">
                <!--- not used?>>yes for validation --->
                <CFIF skuIsOn EQ 8><CFSET shortDesc = thisLine></CFIF>
                <CFIF skuIsOn EQ 9><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="10">
                <!--- not used?>>yes for validation --->
                <CFIF skuIsOn EQ 9><CFSET shortDesc = thisLine></CFIF>
            </CFCASE>
		</CFSWITCH>
        <CFSWITCH expression="#Left(thisLine,9)#">
            <CFCASE value="Loxley (X"><CFIF Find("$",thisLine) EQ 0><cfabort showerror="TURN ON PRICES!"></CFIF>
                                      <CFSET qtyL_rscX = fn_getValueZwischenPhrases(thisLine,"Loxley (X)")></CFCASE>
			<CFCASE value="Princeton"><CFSET qtyP_rscI = fn_getValueZwischenPhrases(thisLine,"Princeton (I)")></CFCASE>
			<CFCASE value="Sacrament"><CFSET qtyS_rscS = fn_getValueZwischenPhrases(thisLine,"Sacramento (S)")></CFCASE>
            <CFCASE value="Wilton (E"><CFSET qtyW_rscE = fn_getValueZwischenPhrases(thisLine,"Wilton (E)")></CFCASE>
            <CFCASE value="Tampa (F)"><CFSET qtyT_rscF = fn_getValueZwischenPhrases(thisLine,"Tampa (F)")></CFCASE>
			<CFDEFAULTCASE>
			</CFDEFAULTCASE>
        </CFSWITCH>

		<CFSCRIPT>
            if(qtyL_rscX GT 32767){qtyL_rscX = 32767;}
            if(qtyP_rscI GT 32767){qtyP_rscI = 32767;}
            if(qtyS_rscS GT 32767){qtyS_rscS = 32767;}
            if(qtyW_rscE GT 32767){qtyW_rscE = 32767;}
            if(qtyT_rscF GT 32767){qtyT_rscF = 32767;}
            switch(Left(thisLine,17)){
                case "RSC Fill: LoxleyR": rscFill = "X"; break;
                case "RSC Fill: Loxley(": rscFill = "X"; break; //ie: 4365664 "Loxley(Central)"
                case "RSC Fill: TampaRS": rscFill = "F"; break;
                case "RSC Fill: Sacrame": rscFill = "S"; break;
                case "RSC Fill: Prescot": rscFill = "A"; break;

                case "RSC Fill: Princet": rscFill = "I"; break;
                case "RSC Fill: Little ": rscFill = "R"; break;
                case "RSC Fill: Gainesv": rscFill = "Z"; break;
                case "RSC Fill: WiltonR": rscFill = "E"; break;

                case "RSC Fill: WilmerR": rscFill = "T"; break;
                case "RSC Fill: Colorad": rscFill = "C"; break;
                case "RSC Fill: ToledoR": rscFill = "N"; break;
                case "RSC Fill: MoxeeRS": rscFill = "M"; break;

                case "RSC Fill: West Je": rscFill = "H"; break;
                case "RSC Fill: La Cros": rscFill = "W"; break;
                case "RSC Fill: Prince ": rscFill = "J"; break;
                case "RSC Fill: RSC Qty": rscFill = "7"; break; //none. ie:5263728

                case "RSC Fill: Frederi": rscFill = "P"; break; //new rsc
            }
            if(Left(thisLine,31) IS "https://images.aceservices.com/" AND FindNoCase("_A.",  thisLine, 31) GT 0){
                imageExistsA = "true";
            }
            if(Left(thisLine,31) IS "https://images.aceservices.com/" AND FindNoCase("V",  thisLine, 31) GT 0){
                imageExistsV = "true";
            }
            if(Left(thisLine,31) IS "https://images.aceservices.com/" AND FindNoCase("LA", thisLine, 31) GT 0){
                imageExistsLA = "true";
            }
            if(Left(thisLine,31) IS "https://images.aceservices.com/" AND FindNoCase("ImageComingSoon", thisLine, 31) GT 0){
            }
            switch(Left(thisLine,4)){
                case "MFG ": mfg      = Replace(thisLine,"MFG Number:",""); break;
                case "OM C": omCost   = Replace(thisLine,"OM Cost:$", "");omCost = replace(omCost, ",", ""); break;
                case "UOM:": uom      = Replace(thisLine,"UOM:",""); break;
            }
            if(Left(thisLine,9) IS "Case Pack"){
                casePack = Replace(thisLine,"Case Pack:","");
            }
            totalRSCs = qtyL_rscX + qtyW_rscE + qtyP_rscI + qtyS_rscS;


            if((imageExistsLA IS true) AND (imageExistsA IS true)){
                imageDefault = "n";
                imageGT1 = 1;
            }else if(imageExistsLA IS true){
                imageDefault = "n";
                imageGT1 = 0;
            }else if(imageExistsV IS true){
                imageDefault = "z";
                imageGT1 = 1;
            }else if(imageExistsA IS true){
                imageDefault = "a";
                imageGT1 = 0;
            }else{
                imageDefault = "0";
                imageGT1 = 0;
            }
		</CFSCRIPT>
    </CFLOOP>


    <!--- before anything, make sure what's coming in is from the expected sku --->
    <CFIF FORM.hidden_aceNumber NEQ exctractedSKU>
        <cfabort showerror="That's NOT the description for #FORM.hidden_aceNumber# (FORM.hidden_aceNumber)! It's for #exctractedSKU# (exctractedSKU )" />
    </CFIF>
    <!--- for desc as well: --->
    <CFIF Find(shortDesc, Left(FORM.textArea_longDesc,42)) EQ false>
        <DIV CLASS="errorDiv">
            you messed up step 5!<BR>
            you didn't enter a description that starts with: <BR><BR>
            "<CFOUTPUT>#shortDesc#</CFOUTPUT>"!<BR><BR>
            you entered something that starts with:<BR><BR>
             "<CFOUTPUT>#Left(FORM.textArea_longDesc,42)#</CFOUTPUT>"<BR><BR>
            PAY ATTENTION!<BR>
            now you have to
            <a href="?backFromError=<CFOUTPUT>#FORM.hidden_aceNumber#</CFOUTPUT>" class="errorDivA">go back</A>
            and start from the
            beginning, like beethoven
        </DIV>
        <CFEXIT METHOD="EXITTEMPLATE" />
    </CFIF>
    <!--- 1of5 tb_qtys----------------------------------------------------- --->
    <CFQUERY NAME="i_qtys" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_qtys(
            vc_sku,
            si_LrscX,
            si_WrscE,
            si_PrscI,
            si_SrscS,
            si_TrscF,
            dt_updated
            )
        VALUES(
            '#exctractedSKU#',
            '#qtyL_rscX#',
            '#qtyW_rscE#',
            '#qtyP_rscI#',
            '#qtyS_rscS#',
            '#qtyT_rscF#',
             <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
            )
    </CFQUERY>
    <DIV style="background-color:green">
         inserted into tb_qtys
    </DIV>
    <!--- 2of5 tb_detail2-------------------------------------------------- --->
    <CFQUERY NAME="q_exists_detail2" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 pk_detail2
        FROM  tb_detail2
        WHERE vc_AceStockNumber = '#exctractedSKU#'
    </CFQUERY>
    <CFIF IsDefined("FORM.checkbox_imageMistmatch") EQ true>
        <CFSET imageDefault = "u">
    </CFIF>
    <CFIF q_exists_detail2.RecordCount GT 0>
        <CFQUERY name="u_detail2" datasource="#application.bhs_inventory1#">
            UPDATE tb_detail2
            SET vc_longTitle      = 'see category 1',
                ch_imageDefault   = '#imageDefault#',
                b_imageGT1        =  #imageGT1#,
                ch_rscFill        = '#rscFill#',
                si_casePack       =  #casePack#,
                sm_omCost         =  #omCost#,
                vc_uom            = '#uom#',
                dt_updatedAdmin20 = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now( )#">
            WHERE pk_detail2 = #q_exists_detail2.pk_detail2#
        </CFQUERY>
        <DIV style="background-color:yellow">
             updated tb_detail2
        </DIV>
    <CFELSE>
        <CFQUERY NAME="i_detail2" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_detail2(
                vc_AceStockNumber,
                vc_longTitle     ,
                ch_imageDefault  ,
                b_imageGT1       ,
                ch_rscFill       ,
                si_casePack      ,
                sm_omCost        ,
                vc_uom           ,
                dt_updatedAdmin20
                )
            VALUES(
                '#exctractedSKU#',
                'skipped',<!---  --#longTitle#', --->
                '#imageDefault#',
                 #imageGT1#,
                '#rscFill#',
                 #casePack#,
                 #omCost#,
                '#uom#',
                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
                )
        </CFQUERY>
        <DIV style="background-color:red">
             inserted into tb_detail2
        </DIV>
    </CFIF>
    <!--- 3of5 tb_GTINmfg (only insert if sku-mfg pair don't exist)------------>
    <CFQUERY NAME="q_existsGTINmfg" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 1
        FROM  tb_GTINmfg
        WHERE vc_sku = '#exctractedSKU#'
        AND   vc_mfg = '#mfg#'
    </CFQUERY>
    <CFIF q_existsGTINmfg.RecordCount EQ 0>
        <CFQUERY NAME="i_GTINmfg" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_GTINmfg(
                vc_sku,
                vc_mfg,
                dt_updated,
                vc_source
                )
            VALUES(
                '#exctractedSKU#',
                '#mfg#',
                <CFQUERYPARAM CFSQLTYPE="CF_SQL_TIMESTAMP" VALUE="#Now()#">,
                'admin2.0'
                )
        </CFQUERY>
    </CFIF>
    <DIV style="background-color:pink">
        inserted into tb_GTINmfg
    </DIV>
    <!--- 4of5 tb_prod, merch, comm---------------------------------------- --->
    <CFQUERY NAME="q_exists_commGrp" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 commGrp_id
        FROM tb_commGrp
        WHERE commGrp_id = '#comGroup_number#'
    </CFQUERY>
    <CFIF q_exists_commGrp.RecordCount GT 0>
        <CFQUERY name="u_commGrp" datasource="#application.bhs_inventory1#">
            UPDATE tb_commGrp
            SET commGrp_desc = '#comGroup_name#'
            WHERE commGrp_id = '#comGroup_number#'
        </CFQUERY>
        <DIV style="background-color:yellow">
             updated tb_commGrp
        </DIV>
    <CFELSE>
        <CFQUERY NAME="i_commGrp" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_commGrp(
                commGrp_id,
                commGrp_desc
                )
            VALUES(
                '#comGroup_number#',
                '#comGroup_name#'
                )
        </CFQUERY>
        <DIV style="background-color:red">
             inserted into tb_commGrp
        </DIV>
    </CFIF>
    <CFQUERY NAME="q_exists_merchCls" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 merchCls_id
        FROM tb_merchCls
        WHERE merchCls_id = '#merchClass_number#'
    </CFQUERY>
    <CFIF q_exists_merchCls.RecordCount GT 0>
        <CFQUERY name="u_merchCls" datasource="#application.bhs_inventory1#">
            UPDATE tb_merchCls
            SET merchCls_desc = '#merchClass_name#'
            WHERE merchCls_id = '#merchClass_number#'
        </CFQUERY>
        <DIV style="background-color:yellow">
             updated tb_merchCls
        </DIV>
    <CFELSE>
        <CFQUERY NAME="i_merchCls" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_merchCls(
                merchCls_id,
                merchCls_desc
                )
            VALUES(
                '#merchClass_number#',
                '#merchClass_name#'
                )
        </CFQUERY>
        <DIV style="background-color:red">
             inserted into tb_merchCls
        </DIV>
    </CFIF>
    <CFQUERY NAME="q_exists_prodGrp" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 prodGrp_id
        FROM tb_prodGrp
        WHERE merchCls_id = '#merchClass_number#'
        AND prodGrp_id = '#prodGroup_number#'
    </CFQUERY>
    <CFIF q_exists_prodGrp.RecordCount GT 0>
        <CFQUERY name="u_prodGrp" datasource="#application.bhs_inventory1#">
            UPDATE tb_prodGrp
            SET prodGrp_desc = '#prodGroup_name#'
            WHERE merchCls_id = '#merchClass_number#'
                AND prodGrp_id = '#prodGroup_number#'
        </CFQUERY>
        <DIV style="background-color:yellow">
             updated tb_prodGrp
        </DIV>
    <CFELSE>
        <CFQUERY NAME="i_prodGrp" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_prodGrp(
                merchCls_id,
                prodGrp_id,
                prodGrp_desc
                )
            VALUES(
                '#merchClass_number#',
                '#prodGroup_number#',
                '#prodGroup_name#'
                )
        </CFQUERY>
        <DIV style="background-color:red">
             inserted into tb_prodGrp
        </DIV>
    </CFIF>
    <!--- 5of5 tb_canceledNew_admin (always an update?)------------------------>
    <CFQUERY NAME="q_exists_canceledNew" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 in_aceNumber
        FROM  tb_canceledNew_admin
        WHERE in_aceNumber = '#exctractedSKU#'
    </CFQUERY>
    <CFIF FORM.radio_shipToCustomer IS "no">
        <CFSET thisStatus = "Hs">
    <CFELSEIF isDefined("FORM.checkbox_hazmat")>
        <CFSET thisStatus = "Hh">
    <CFELSE>
        <!--- <CFSET thisStatus = "Hl"> --->
        <!--- else it's CFPARAM or what's coming from CFSWITCH --->
    </CFIF>
    <CFIF q_exists_canceledNew.RecordCount GT 0>
        <CFQUERY NAME="u_canceledNew" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_canceledNew_admin
                SET
                    dt_dateUpdated = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                    in_qty = #totalRSCs#,
                    ch_status = '#thisStatus#',
                    vc_reasonDeleted = 'admin2.0 update'
                WHERE in_aceNumber = #exctractedSKU#
        </CFQUERY>
        <DIV style="background-color:orange">
             updated tb_canceledNew_admin
        </DIV>
    <CFELSE>
        <CFQUERY NAME="i_canceledNew" DATASOURCE="#application.bhs_inventory1#">
            INSERT INTO tb_canceledNew_admin(
                in_aceNumber,
                dt_dateUpdated         ,
                in_qty                 ,
                ch_status              ,
                vc_reasonDeleted       ,
                vc_lastHOTstatus_reason
                )
            VALUES(
                '#exctractedSKU#',
                <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                #totalRSCs#,
                '#thisStatus#',
                'admin2.0 insert',
                '   '<!--- huh?? --->
                )
        </CFQUERY>
        <DIV style="background-color:red">
             inserted into tb_canceledNew_admin
        </DIV>
    </CFIF>
    <CFOUTPUT>
        <table>
            <tr><td class="okMessage" colspan="2">OK! <SPAN class="grayedOut">#thisStatus#</SPAN><BR></td></tr>
            <tr><td>exctractedSKU</td><td>#exctractedSKU#</td></tr>
            <tr><td>skuIsOn</td><td>#skuIsOn#</td></tr>
            <tr><td>sku</td><td>#sku#</td></tr>
            <tr class=><td></td><td></td></tr>

            <!--- for tb_qty --->
            <tr><td>qtyL_rscX</td><td>#qtyL_rscX#</td></tr>
            <tr><td>qtyW_rscE</td><td>#qtyW_rscE#</td></tr>
            <tr><td>qtyP_rscI</th><td>#qtyP_rscI#</th></tr>
            <tr><td>qtyS_rscS</td><td>#qtyS_rscS#</td></tr>
            <tr><td>qtyT_rscF</td><td>#qtyT_rscF#</td></tr>
            <tr class="dividingCell"><td></td><td></td></tr>

            <!--- for tb_detail2 --->
            <tr><td>longTitle</td><td><!--- #longTitle# --->skipped</td></tr>
            <tr><td>imageDefault</td><td>#imageDefault#</td></tr>
            <tr><td>imageGT1</td><td>#imageGT1#</td></tr>
            <tr><td>rscFill</td><td>#rscFill#</td></tr>
            <tr><td>casePack</td><td>#casePack#</td></tr>
            <tr><td>omCost</td><td>#omCost#</td></tr>
            <tr><td>uom</td><td>#uom#</td></tr>
            <tr class="dividingCell"><td></td><td></td></tr>

            <!--- for tb_GTINmfg --->
            <tr><td>mfg</td><td>#mfg#</td></tr>
            <tr class="dividingCell"><td></td><td></td></tr>

            <!--- for tb_prod, merch, comm --->
            <tr><td>comGroup, ##</td><td>#comGroup_name#, #comGroup_number#</td></tr>
            <tr><td>merchClass, ##</td><td>#merchClass_name#, #merchClass_number#</td></tr>
            <tr><td>prodGroup, ##</td><td>#prodGroup_name#, #prodGroup_number#</td></tr>



            <!--- not used--> yes, for validation --->
            <tr class="dividingCell"><td></td><td></td></tr>
            <tr class="grayedOut"><td>shortDesc</td><td>#shortDesc#</td></tr>


        </table>
	</CFOUTPUT>
    <!--- end   qtys, etc ================================================================================= --->
    <!--- start desc ====================================================================================== --->
    <CFSET array_bullets = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <cfdump var="#array_bullets#" />
    <CFSET counter = 0>
    <CFLOOP FROM="1" TO="#ArrayLen(array_bullets)#" INDEX="i">

        <CFSET thisSequenceNumber = i><!--- mess with this to manipulate order of bullets (longest desc on top, obscure bullets on bottom, etc. NO..do that in the output) --->
        <CFSET thisBullet = Trim(array_bullets[i])>

        <!--- block the bullshit --->
        <CFSCRIPT>
            listOfBullshit = "'CANCELLED'|'REASON'|'NO REPLACEMENT'|'Discovery'|'CLOSE-OUT'|'RELATED DOCUMENTS'";
            if(
                ListContains(listOfBullshit, Left(thisBullet,6), "|") GT 0
                AND
                thisSequenceNumber NEQ 1 //because some names start with "REPLACEMENT" ...whatever (but bullets aren't all caps)
                ){
                skipThisOne = true ;
            }
        </CFSCRIPT>
        <CFIF skipThisOne EQ false AND Len(thisBullet) GT 0>
            <CFQUERY name="q_exists_longDesc2" DATASOURCE="#application.bhs_inventory1#">
                SELECT TOP 1 *
                FROM tb_longDesc2
                WHERE vc_sku = '#FORM.hidden_aceNumber#'
                AND ti_sequenceNumber = '#thisSequenceNumber#'
            </CFQUERY>
            <!--- insert or update? --->
            <CFIF q_exists_longDesc2.RecordCount IS 0>
                <CFQUERY name="q_i_longDesc2" DATASOURCE="#application.bhs_inventory1#">
                    INSERT INTO tb_longDesc2(
                        vc_sku,
                        ti_sequenceNumber,
                        vc_bulletText
                    )
                    VALUES(
                        '#FORM.hidden_aceNumber#',
                        '#thisSequenceNumber#',
                        '#thisBullet#'
                    )
                </CFQUERY>
            <CFELSE>
                <CFQUERY name="q_u_longDesc2" DATASOURCE="#application.bhs_inventory1#">
                    UPDATE tb_longDesc2
                    SET vc_bulletText = '#thisBullet#'
                    WHERE vc_sku = '#FORM.hidden_aceNumber#'
                    AND ti_sequenceNumber = '#thisSequenceNumber#'
                </CFQUERY>
            </CFIF>
            <CFSET counter = counter + 1>
        </CFIF>
    </CFLOOP>
    <!---now delete leftover rows--->
    <CFQUERY name="d_leftOver" DATASOURCE="#application.bhs_inventory1#">
        DELETE
        FROM tb_longDesc2
        WHERE vc_sku = '#FORM.hidden_aceNumber#'
        AND ti_sequenceNumber > #counter#
    </CFQUERY>
    <!--- end   desc ====================================================================================== --->
    <!--- finally delete from tb5a ======================================================================== --->
    <CFQUERY name="d_tb5a" DATASOURCE="#application.bhs_inventory1#">
        DELETE
        FROM tb_detail5_admin
        WHERE vc_sku = '#FORM.hidden_aceNumber#'
    </CFQUERY>

    <CFIF SESSION.personloggedin NEQ "tillie">
        <CFLOCATION URL="updateFrom_qtysDesc.cfm" ADDTOKEN="no">
    </CFIF>
<!--- 333333333333333 --->
<CFELSE>
    <!--- coming back to same SKU from error messages --->
    <CFIF IsDefined("URL.backFromError") EQ true>
        <CFSET q_getNextSKU.in_aceNumber = URL.backFromError>
        <CFSET q_getNextSKU.RecordCount = ":-(">
    <!--- changed number --->
    <CFELSEIF IsDefined("FORM.text_changedNumber") EQ false>
        <!--- main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~
        ~!~!~!main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~
        ~!~!~!main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~
        ~!~!~!main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~
        ~!~!~!main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~main query with next sku to process ~!~!~!~!~!~--->
        <!--- see dropCreate_tb_detail5_admin.cfm first ---><!--- 
        <CFQUERY NAME="q_getNextSKU" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 1 vc_sku AS in_aceNumber
            FROM tb_detail5_admin
            WHERE vc_sku NOT IN (
                SELECT in_aceNumber
                FROM tb_canceledNew_admin
                WHERE
                -- vc_reasonDeleted = 'admin2.0 qtys'
                -- AND
                dt_dateUpdated > #DateAdd("D",-7 ,Now())#
            )--and ch_status <>'l2'
             --and ch_status <>'v2'

            AND vc_sku NOT IN (#APPLICATION.otherPeoplesSKUs#)

            ORDER BY CASE ch_status
                        WHEN 'v2' THEN 2
                        WHEN 'cd' THEN 3
                        WHEN 'll' THEN 4
                        WHEN 'n2' THEN 1
                        WHEN 'nn' THEN 6
                        WHEN 'nw' THEN 7
                        WHEN 'l2' THEN 8
                        WHEN NULL THEN 9 --not working
                     ELSE 10 --when sku isn't even in canceledNew (and also other off chance status)
                     END
        </CFQUERY> --->
        <CFQUERY NAME="q_getNextSKU" DATASOURCE="#application.bhs_inventory1#">
            SELECT TOP 1 vc_sku AS in_aceNumber, ch_status
            FROM tb_detail5_admin<!--- 
                        WHERE ch_status <> 'l2'
                        AND   ch_status <> 'v2' --->

            ORDER BY CASE ch_status
                        WHEN 'l2' THEN 1
                        WHEN 'Hh' THEN 2
                        WHEN 'sp' THEN 4
                        WHEN 'pk' THEN 10
                        WHEN 'Hs' THEN 11
                        WHEN 'c2' THEN 12
                        WHEN 'v2' THEN 13
                        WHEN 'n2' THEN 14
                        WHEN 'll' THEN 15
                        WHEN 'nw' THEN 16
                        WHEN 'nn' THEN 17
                        WHEN 'cw' THEN 18
                        --WHEN 'cd' THEN 9 --why do I care about canceleds?
                        WHEN NULL THEN 20 --not working, so added removed l2 and added second query below (VIRGINS)
                     ELSE 20 --when sku isn't even in canceledNew (NULL) (and also other off-chance status)
                     END
                     DESC 
             <!--- moved date filter to dropCreate_tb_detail5_admin.cfm  --->
        </CFQUERY>


            <CFIF q_getNextSKU.RecordCount EQ 0>
                v2 and l2 only ones left
                <CFQUERY NAME="q_getNextSKU2" DATASOURCE="#application.bhs_inventory1#">
                    SELECT TOP 1 vc_sku AS in_aceNumber, ch_status
                    FROM tb_detail5_admin
                    ORDER BY CASE ch_status
                                WHEN 'v2' THEN 1
                             END
                </CFQUERY>
                <CFIF q_getNextSKU2.RecordCount EQ 0>
                    <DIV STYLE="background-Color:#FF99CC;font-size:40px;padding:40px">WE FINISHED!</DIV>
                    <CFEXIT METHOD="EXITTEMPLATE" />
                </CFIF>
            </CFIF>


    <CFELSE>
        <CFSET q_getNextSKU.in_aceNumber = FORM.text_changedNumber>
        <CFSET q_getNextSKU.RecordCount = "?">
    </CFIF>
    <!--- as soon we have a number, put it in the bowl --->
    <CFIF q_getNextSKU.RecordCount EQ "">
        <CFSET Evaluate("APPLICATION.#SESSION.personLoggedIn# = '9'")>
    <CFELSE>
        <CFSET Evaluate("APPLICATION.#SESSION.personLoggedIn# = '#q_getNextSKU.in_aceNumber#'")>
    </CFIF>
    <!--- record count going up of tb_detail3 since it takes so long to see how many left --->
    <CFQUERY NAME="q_howManyDoneToday" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(in_aceNumber) AS 'doneToday'
        FROM  tb_canceledNew_admin
        WHERE dt_dateUpdated > '#DateFormat(Now(),"mm/dd/yy")#'
    </CFQUERY>

    <CFOUTPUT>
        <TABLE>
            <TR>
                <TD CLASS="grayedOut"><!---
                    left to go: #q_getNextSKU.RecordCount# --->
                    #q_howManyDoneToday.doneToday# done today<!--- |ltg:#q_getNextSKU.RecordCount# --->
                    <SPAN CLASS="class_login" ID="id_divLogin">asdf</SPAN>
            <TR>
                <TD CLASS="stepsHeader">STEPS:
                    <CFIF isDefined("q_getNextSKU.ch_status")>
                        <CFIF IsNull(q_getNextSKU.ch_status) OR q_getNextSKU.ch_status EQ "">
                            <TD CLASS="stepsHeader" align="center">virgin
                        <CFELSE>
                            <TD CLASS="stepsHeader" align="center">#q_getNextSKU.ch_status#
                        </CFIF>    
                    </CFIF>    
            <TR>
                    <FORM NAME="form_changeNumber" METHOD="post">
                <TD CLASS="instructions">1.) lookup this number in acenet:
                        <INPUT
                            NAME="text_changedNumber"
                            VALUE="#q_getNextSKU.in_aceNumber#"
                            ONCLICK="select(this);this.style.backgroundColor = 'FFFFCC';"
                            CLASS="skuBox"
                            MAXLENGTH="7">
                        <SPAN class="grayedOut"> (<A HREF=?skuOfSkipped=#q_getNextSKU.in_aceNumber# CLASS="grayedOut">skip</A> this one)</SPAN>
                    </FORM></TD>
                <TD CLASS="tdImage">
                    acenet:<BR>
                    <IMG src="https://images.aceservices.com/#Left(q_getNextSKU.in_aceNumber,2)#/#Mid(q_getNextSKU.in_aceNumber,3,2)#/#q_getNextSKU.in_aceNumber#_A.eps_High.jpg" 
                    width="50"  onerror="this.onerror=null;this.src='http://assets.buyhardwaresupplies.com/images/blank.gif';this.width='1'"><BR>
                    <IMG src="https://images.aceservices.com/#Left(q_getNextSKU.in_aceNumber,2)#/#Mid(q_getNextSKU.in_aceNumber,3,2)#/#RTrim(q_getNextSKU.in_aceNumber)#_LA.eps_High.jpg" width="50"  onerror="this.onerror=null;this.src='http://assets.buyhardwaresupplies.com/images/blank.gif';this.width='1'"></TD>
            <FORM NAME="form_getQytsDesc" METHOD="post">
            <TR>
                <TD CLASS="instructions">2.) can select "Ship to Customer"?
                    <INPUT TYPE="radio" NAME="radio_shipToCustomer" VALUE="yes"><SPAN onclick="document.form_getQytsDesc.radio_shipToCustomer[0].checked = true">yes</SPAN>&nbsp;&nbsp;
                    <INPUT TYPE="radio" NAME="radio_shipToCustomer" VALUE="no" ><SPAN onclick="document.form_getQytsDesc.radio_shipToCustomer[1].checked = true">no</SPAN><BR>&nbsp;<!---
                    <INPUT TYPE="hidden" NAME="radio_shipToCustomer_required" VALUE="you skipped step 2!" --->
            </CFOUTPUT>
                <TD CLASS="tdImage" ROWSPAN="5">
                    bhs:<BR>
                    <CFQUERY NAME="q_imagesList" DATASOURCE="#application.bhs_inventory1#">
                        SELECT * FROM tb_liveImages
                        WHERE vc_sku = '#q_getNextSKU.in_aceNumber#'
                    </CFQUERY>
                    <CFOUTPUT query=q_imagesList>
                        <IMG src="http://assets.zuhof.com/#vc_name#" width="50" alt="#Right(vc_name,4)#"><BR><BR>
                    </CFOUTPUT>
                    <BR><BR>
                    image<BR>mismatch!<BR>
                    <INPUT TYPE="checkbox" NAME="checkbox_imageMistmatch" ID="id_imageMismatch"><BR>
                    (or bhs<BR>missing<BR>image)</TD>
            <CFOUTPUT>
            <TR>
                <TD CLASS="instructions">3.) which appear?<BR><BR>
                    <INPUT TYPE="checkbox" NAME="checkbox_aceHouse"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_aceHouse.gif" CLASS="icons"   ONCLICK="document.form_getQytsDesc.checkbox_aceHouse.checked  = true">
                    <INPUT TYPE="checkbox" NAME="checkbox_madeInUSA"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_madeInUSA.gif" CLASS="icons" ONCLICK="document.form_getQytsDesc.checkbox_madeInUSA.checked = true">
                    <INPUT TYPE="checkbox" NAME="checkbox_hazmat"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_hazmat.gif" CLASS="icons"       ONCLICK="document.form_getQytsDesc.checkbox_hazmat.checked    = true">
                    <INPUT TYPE="checkbox" NAME="checkbox_emergency"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_emergency.gif" CLASS="icons" ONCLICK="document.form_getQytsDesc.checkbox_emergency.checked = true">
                    <INPUT TYPE="checkbox" NAME="checkbox_eco"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_eco.gif"                           ONCLICK="document.form_getQytsDesc.checkbox_eco.checked = true">

            <TR>
                <TD CLASS="instructions">4.) click "See Other RSC Quantities", then ctrl+A, <BR>
                then copy and paste below:<BR><BR>
                <TEXTAREA
                    NAME="textArea_qtysPlusAll"
                    CLASS="textAreaa"
                    ONCLICK="javascript:this.select()" <!---
                    ONPASTE="var e=this; setTimeout(function(){form_getQytsDesc.submit();}, 4);" --->></TEXTAREA><BR>

            <TR>
                <TD CLASS="instructions">5.) click anywhere on the description, then ctrl+A, <BR>
                then copy and paste below:<BR><BR>
                    <TEXTAREA
                        NAME="textArea_longDesc"
                        CLASS="textAreaa"
                        ONCLICK="javascript:this.select()"
                        ONPASTE="var e=this; setTimeout(function(){form_getQytsDesc.submit();}, 4);"></TEXTAREA><BR>



                <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#q_getNextSKU.in_aceNumber#">

            </FORM>
            <TR  height="350">
                <TD>
                    </TD>
        </TABLE>
    </CFOUTPUT>
</CFIF>
<!---
<CFOUTPUT>#SESSION.list_skiptheseskus#</CFOUTPUT> --->
<CFIF SESSION.personloggedin EQ "gloria">
    <CFSETTING enableCFoutputOnly = "no" requestTimeOut = "1200" showDebugOutput = "yes">
</CFIF>

<A HREF="updateFrom_qtysDesc_stats.cfm" TARGET="_blank">stats</A>