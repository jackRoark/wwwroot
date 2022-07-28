<!--- ==========================================================================

Template:       updateFrom_otherRSCqtys.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 8/16/15 3:37A Sunday

Description:    update dB with total quantity from 5 RSCs quantities as well as
                other data gotten from main item page

Notes:          see "bhs 2.0 column headers tb_detail3" and "admin 2.0" google 
                docs
                see also: 
                updateFrom_otherRSCqtys.cfm (this one)
                updateFrom_desc.cfm
                updateFrom_vendorInfoCode.cfm

                getting this from qtys and main page:

                1of5~~~~~~for tb_qty~~~~~~~~~~~~~~~~
                qty_rscE
                qtyS_rscS
                qtyP_rscI
                qtyL_rscX
                qtyT_rscF

                2od5~~~~~~for tb_detail2~~~~~~~~~~~~
                longTitle
                imageDefault
                imageGT1
                rscFill
                casePack
                omCost
                uom

                3of5~~~~~~for tb_GTINmfg~~~~~~~~~~~~
                mfg

                4of5~~~~~~for tb_prod, merch, comm~~
                prodGroup  name, number
                merchClass name, number
                commGroup  name, number

                5of5~~~~~~for tb_canceledNew_admin~~
                status
                date
                totalQty
                etc


                see also outline.txt

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>

<!--- include login stuff whether logged in or not --->
<CFINCLUDE TEMPLATE="login.inc" RUNONCE="false">
<!--- but if not, only show the form --->
<CFIF IsDefined("SESSION.personloggedin") EQ false>
    <CFEXIT METHOD="EXITTEMPLATE">
</CFIF>

<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin2.0.css">
<BODY>
<CFPARAM NAME="aceNumber" DEFAULT="1398213">
<CFPARAM NAME="qtyL_rscX" DEFAULT="0">
<CFPARAM NAME="qtyP_rscI" DEFAULT="0">
<CFPARAM NAME="qtyS_rscS" DEFAULT="0">
<CFPARAM NAME="qtyW_rscE" DEFAULT="0">
<CFPARAM NAME="qtyT_rscF" DEFAULT="0">
<CFPARAM NAME="skuIsOn" DEFAULT="6">
<CFPARAM NAME="imageDefault" DEFAULT="a">
<CFPARAM NAME="exctractedSKU" DEFAULT="0">
<CFPARAM NAME="imageGT1" DEFAULT="0">
<CFSET theRegex = "(\b\d{7}\b|\b\d{5}\b)">
<CFINCLUDE template="/udf_getValueZwischenPhrases.inc">
<CFIF IsDefined("SESSION.list_skipTheseSKUs") EQ false>
    <CFSET SESSION.list_skipTheseSKUs = "00000">
</CFIF>
<CFIF IsDefined("URL.skipThisSKU")>
    <CFSET SESSION.list_skipTheseSKUs = ListAppend(SESSION.list_skipTheseSKUs, URL.skipThisSKU)>
    <CFSET SESSION.list_skipTheseSKUs = ListDeleteAt(SESSION.list_skipTheseSKUs, "2")>
    <CFSET Evaluate("APPLICATION.#SESSION.personLoggedIn# = '61615'")>
</CFIF>


<CFIF IsDefined("FORM.textArea_qtysPlusAll")>
    <CFIF IsDefined("FORM.radio_shipToCustomer") EQ false>
        <DIV CLASS="errorDiv">
            you skipped step 2!<BR>
            <a href="javascript:history.back()">go back</A>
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
            <a href="javascript:history.back()">go back</A>
        </DIV>
        <CFEXIT METHOD="EXITTEMPLATE" />
    </CFIF>    
    <CFSET array_lines = ListToArray(FORM.textArea_qtysPlusAll,#chr(13)#)>
    <CFLOOP FROM="1" TO="#ArrayLen(array_lines)#" INDEX="i">
        <CFSET thisLine = Trim(array_lines[i])>

        <!--- find 5- or 7-digit number (that's by itself) to get sku --->
        <!--- this works when even "Replacement:" sku appears because the SKU comes after --->
        <CFSCRIPT>
            if(REFind(theRegex, thisLine, 1) GT 0 AND Len(thisLine) LTE 7 ){
                sku_posLen = REFind(theRegex,  thisLine, 1, True);
                exctractedSKU = Mid(thisLine, sku_posLen.pos[1], sku_posLen.len[1]);
            }            
        </CFSCRIPT>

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
			<!--- 4 - 10 should probably be done like the cfscript below...and do something different with restricted, closeout, --->
            <CFCASE value="4">
                <!--- everything gets pushed down two rows, when "replaced sku" exists --->
                <CFIF thisLine EQ "Replaced SKU:"><CFSET skuIsOn = 8></CFIF>
                <CFIF thisLine EQ "Restricted"><CFSET status = "Hc"></CFIF>
                <CFIF thisLine EQ "Cancelled" OR thisLine EQ "Closeout"><CFSET status = "Hc"></CFIF>
            </CFCASE>
            <CFCASE value="5">
                <!--- everything gets pushed down three rows, when "future" AND "replaced sku" exists --->
                <CFIF thisLine EQ "Replaced SKU:" OR thisLine EQ "Replacement:"><CFSET skuIsOn = 9></CFIF>
                <CFIF thisLine EQ "Restricted"><CFSET status = "Hc"></CFIF>
            </CFCASE>
            <CFCASE value="6">
                <CFIF skuIsOn EQ 6><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="7">
                <!--- not used? --->
                <CFIF skuIsOn EQ 6><CFSET shortDesc = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="8">
                <CFIF skuIsOn EQ 8><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="9">
                <!--- not used --->
                <CFIF skuIsOn EQ 8><CFSET shortDesc = thisLine></CFIF>
                <CFIF skuIsOn EQ 9><CFSET sku = thisLine></CFIF>
            </CFCASE>
            <CFCASE value="10">
                <!--- not used --->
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
                <CFSET qtyW_rscE = fn_getValueZwischenPhrases(thisLine,"Wilton (E)")>
            </CFCASE>
            <CFCASE value="Tampa (">
                <CFSET qtyT_rscF = fn_getValueZwischenPhrases(thisLine,"Tampa (F)")>
            </CFCASE>
			<CFDEFAULTCASE>
			</CFDEFAULTCASE>
		</CFSWITCH>

		<CFSCRIPT>
            switch(Left(thisLine,15)){
                case "RSC Fill: Loxle": rscFill = "X"; break;
                case "RSC Fill: Tampa": rscFill = "F"; break;
                case "RSC Fill: Sacra": rscFill = "S"; break;
                case "RSC Fill: Presc": rscFill = "A"; break;
                case "RSC Fill: Princ": rscFill = "I"; break;
            }
            if(Left(thisLine,31) IS "https://images.aceservices.com/" AND FindNoCase("v", thisLine, 31) GT 0){
                imageGT1 = 1;
                imageDefault = "z";
            }
            switch(Left(thisLine,4)){
                case "MFG ": mfg      = Replace(thisLine,"MFG Number:",""); break;
                case "Case": casePack = Replace(thisLine,"Case Pack:",""); break;
                case "OM C": omCost   = Replace(thisLine,"OM Cost:$", ""); break;
                case "UOM:": uom      = Replace(thisLine,"UOM:",""); break;
            }
            totalRSCs = qtyL_rscX + qtyW_rscE + qtyP_rscI + qtyS_rscS;
		</CFSCRIPT>
    </CFLOOP>

<cfdump  
    var = "#VARIABLES#"
    output = "browser"
    format = "html"
    abort = "true">


    <!--- before anything, make sure what's coming in is from the expected sku --->
    <CFIF FORM.hidden_aceNumber NEQ exctractedSKU>
        <cfabort showerror="That's NOT the description for #FORM.hidden_aceNumber#! It's for #exctractedSKU#" />
    </CFIF>    
    <!--- 1of5 tb_qtys --->    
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
    <!--- 2of5 tb_detail2 --->
    <CFQUERY NAME="q_exists_detail2" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 1 pk_detail2
        FROM  tb_detail2
        WHERE vc_AceStockNumber = '#exctractedSKU#'
    </CFQUERY>
    <CFIF q_exists_detail2.RecordCount GT 0>
        <CFQUERY name="u_detail2" datasource="#application.bhs_inventory1#">
            UPDATE tb_detail2      
            SET vc_longTitle      = '#longTitle#',
                ch_imageDefault   = '#imageDefault#',
                b_imageGT1        =  #imageGT1#,
                ch_rscFill        = '#rscFill#',
                si_casePack       =  #casePack#,
                sm_omCost         =  #omCost#,
                vc_uom            = '#uom#',
                dt_updatedAdmin20 = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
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
                '#longTitle#',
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
    <!--- 3of5 tb_GTINmfg (always an infsert)--->
    <CFQUERY NAME="i_GTINmfg" DATASOURCE="#application.bhs_inventory1#"> 
        INSERT INTO tb_GTINmfg(                
            vc_sku,
            vc_mfg,
            dt_updated
            )
        VALUES(
            '#exctractedSKU#',
            '#mfg#',
            <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">
            )
    </CFQUERY>
    <DIV style="background-color:pink">
             inserted into tb_GTINmfg
    </DIV>

    <!--- 4of5 tb_prod, merch, comm --->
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
        AND prodGrp_id = '#prodGroup_number #'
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
    <!--- 5of5 tb_canceledNew_admin (always an update)--->
    <CFQUERY NAME="u_status" DATASOURCE="#application.bhs_inventory1#">
            UPDATE tb_canceledNew_admin
            SET 
                dt_dateUpdated = <cfqueryparam cfsqltype="cf_sql_timestamp" value="#Now()#">,
                in_qty = #totalRSCs#,
                <CFIF FORM.radio_shipToCustomer IS "no">
                    <CFSET thisStatus = "Hs">
                <CFELSEIF isDefined("FORM.checkbox_hazmat")>
                    <CFSET thisStatus = "Hh">
                <CFELSE>
                    <CFSET thisStatus = "Hl">
                </CFIF>    
                ch_status = '#thisStatus#',
                vc_reasonDeleted = 'admin2.0 qtys'
            WHERE in_aceNumber = #exctractedSKU#
    </CFQUERY>
    <DIV style="background-color:orange">
         updated tb_canceledNew_admin
    </DIV>
    <CFOUTPUT>
        <table>
            <tr><td class="okMessage" colspan="2">OK! <SPAN class="grayedOut">#thisStatus#</SPAN></td></tr>
            <tr><td>exctractedSKU</td><td>#exctractedSKU#</td></tr>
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
            <tr><td>longTitle</td><td>#longTitle#</td></tr>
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



            <!--- not used --->
            <tr class="dividingCell"><td></td><td></td></tr>
            <tr class="grayedOut"><td>shortDesc</td><td>#shortDesc#</td></tr>


        </table>
	</CFOUTPUT>
<CFELSE>
    <!--- virgins --->
    <CFQUERY NAME="q_getNextSKU" DATASOURCE="#application.bhs_inventory1#">
        SELECT in_aceNumber
        FROM  tb_canceledNew_admin
        WHERE in_qty IS NULL
        AND (ch_status = 'nw')<!--- 
        AND in_aceNumber NOT IN (
                                SELECT stk_num
                                FROM tb_detail_newDeleted
                                WHERE merch_cls_code IN(
                                                        SELECT ch_classID
                                                        FROM tb_classesNotUsed
                                                        )
                                ) --->
        AND in_aceNumber NOT IN (#SESSION.list_skipTheseSKUs#)
        AND in_aceNumber NOT IN (#APPLICATION.otherPeoplesSKUs#)
        ORDER BY dt_dateUpdated ASC
    </CFQUERY>
    <!--- changed number --->
    <CFIF IsDefined("FORM.text_changedNumber") EQ true>
        <!--- this only works if query recordcount GT 0 !!! --->
        <CFSET q_getNextSKU.in_aceNumber = #FORM.text_changedNumber#>
        <cfdump var="#FORM.text_changedNumber#" /><BR>
        <cfdump var="#q_getNextSKU.in_aceNumber#" />
    </CFIF>
    <!--- as soon we have a number, put it in the bowl --->
    <CFSET Evaluate("APPLICATION.#SESSION.personLoggedIn# = '#q_getNextSKU.in_aceNumber#'")><!--- 
    <CFSET APPLICATION.gloria = "213">
    <cfdump var="#Evaluate("APPLICATION.#SESSION.personLoggedIn#")#" /> --->

    <CFOUTPUT>
        <TABLE>
            <TR>
                <TD CLASS="grayedOut">
                    left to go: #q_getNextSKU.RecordCount#
                    <SPAN CLASS="class_login" ID="id_divLogin">asdf</SPAN>
            <TR>
                <TD CLASS="stepsHeader">STEPS:
            <TR>
                    <FORM NAME="form_changeNumber" METHOD="post">
                <TD CLASS="instructions">1.) lookup this number in acenet: 
                        <INPUT 
                            NAME="text_changedNumber" 
                            VALUE="#q_getNextSKU.in_aceNumber#"
                            ONCLICK="select(this);this.style.backgroundColor = 'FFFFCC';" 
                            CLASS="skuBox">
                        <SPAN class="grayedOut"> (<A HREF=?skipThisSKU=#q_getNextSKU.in_aceNumber# CLASS="grayedOut">skip</A> this one)</SPAN>
                    </FORM></TD>
                <TD>
                    <IMG src="https://images.aceservices.com/#Left(q_getNextSKU.in_aceNumber,2)#/#Mid(q_getNextSKU.in_aceNumber,3,2)#/#q_getNextSKU.in_aceNumber#_A.eps_High.jpg" 
                        width="50" alt="q_getNextSKU.in_aceNumber"></TD>
            <FORM NAME="form_getQyts" METHOD="post">
            <TR>
                <TD CLASS="instructions">2.) can select "Ship to Customer"? 
                    <INPUT TYPE="radio" NAME="radio_shipToCustomer" VALUE="yes">yes&nbsp;&nbsp;
                    <INPUT TYPE="radio" NAME="radio_shipToCustomer" VALUE="no">no<BR>&nbsp;
                    <INPUT TYPE="hidden" NAME="radio_shipToCustomer_required" VALUE="you skipped step 2!"
            <TR>
            <TR>
                <TD CLASS="instructions">3.) which appear?<BR><BR>
                    <INPUT TYPE="checkbox" NAME="checkbox_aceHouse"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_aceHouse.gif" CLASS="icons">
                    <INPUT TYPE="checkbox" NAME="checkbox_madeInUSA"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_madeInUSA.gif" CLASS="icons">
                    <INPUT TYPE="checkbox" NAME="checkbox_hazmat"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_hazmat.gif" CLASS="icons">
                    <INPUT TYPE="checkbox" NAME="checkbox_emergency"><IMG src="http://assets.buyhardwaresupplies.com/images/icon_emergency.gif" CLASS="icons">
                    
            <TR>
                <TD CLASS="instructions">4.) click "See Other RSC Quantities", then ctrl+A, <BR>
                then copy and paste below:<BR><BR>
                <TEXTAREA 
                    NAME="textArea_qtysPlusAll" 
                    CLASS="textAreaa" 
                    ONCLICK="javascript:this.select()" 
                    ONPASTE="var e=this; setTimeout(function(){form_getQyts.submit();}, 4);"></TEXTAREA><BR>
                <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#q_getNextSKU.in_aceNumber#"><!--- 
                <INPUT TYPE="Submit" VALUE="save"> --->
            </FORM>
        </TABLE>
    </CFOUTPUT>

</CFIF>


