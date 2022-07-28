<!--- ==========================================================================

Template:       updateFrom_desc.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 8/18/15 2:50P Tuesday

Description:    update dB with longDesc

Notes:          see "bhs 2.0 column headers tb_detail3" and "admin 2.0" google 
                docs
                see also: 
                updateFrom_otherRSCqtys.cfm
                updateFrom_desc.cfm (this one)
                updateFrom_vendorInfoCode.cfm

                getting this from description and rest of main page:

                ~~~~~~for tb_longDesc2~~~~~~~~~~~~~~~~
                vc_sku, 7
                ch_sequenceNUmber, 2
                ch_bulletText, 8000

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin2.0.css">
<BODY><!--- 
<CFPARAM NAME="aceNumber" DEFAULT="#Left(CreateUUID(),6)#"> --->
<CFPARAM NAME="aceNumber" DEFAULT="830769">
<CFPARAM NAME="skipThisOne" DEFAULT="false">

<CFIF IsDefined("FORM.textArea_longDesc")>
    <CFSET array_bullets = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <CFSET counter = 0>
   arrrayLen:<CFOUTPUT>#ArrayLen(array_bullets)#</CFOUTPUT><BR><BR>
    <CFLOOP FROM="1" TO="#ArrayLen(array_bullets)#" INDEX="i">

        <CFSET thisSequenceNumber = i><!--- mess with this to manipulate order of bullets (longest desc on top, obscure bullets on bottom, etc. NO..do that in the output) --->
        <CFSET thisBullet = Trim(array_bullets[i])>

        <!--- block the bullshit --->
        <CFSCRIPT>
            // skipThisOne = false;
            listOfBullshit = "'CANCELLED'|'REASON'|'NO REPLACEMENT'|'Discovery'|'CLOSE-OUT'|'RELATED DOCUMENTS'";
            if(ListContains(listOfBullshit, Left(thisBullet,6), "|") GT 0){
                skipThisOne = true ;
            }
            // if(Len(thisBullet) IS 0){
            //     skipThisOne = true ;
            // }
        </CFSCRIPT><!--- 
        <cfdump var="#Len(thisBullet)#" /> --->
        <CFIF skipThisOne EQ false AND Len(thisBullet) GT 0>
            <CFQUERY name="q_exists_longDesc2" DATASOURCE="#application.bhs_inventory1#">
                SELECT vc_sku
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
            <CFOUTPUT>
                counter:#counter#; thisSequenceNumber: #thisSequenceNumber#<BR>
                vc_bulletText: #thisBullet#<BR><BR>
            </CFOUTPUT>
        </CFIF>
    </CFLOOP>
gonna delete from > <CFOUTPUT>#counter#</CFOUTPUT>
    <!---now delete leftover rows--->
    <CFQUERY name="d_leftOver" DATASOURCE="#application.bhs_inventory1#">
        DELETE
        FROM tb_longDesc2
        WHERE vc_sku = '#FORM.hidden_aceNumber#'
        AND ti_sequenceNumber > #counter#
    </CFQUERY>
</CFIF>










    <CFOUTPUT><!---
        <CFIF firstBullet NEQ ""> --->

        <DIV CLASS="detailUsed">

        <SPAN class="stepsHeader">STEPS:</SPAN><!--- 
        <B STYLE="color:green">raw data hey! <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B> --->
        <BR>
        <OL><!--- 
            <li CLASS=instructions>click "Description" tab --->
            <li CLASS=instructions>click anywhere in the description
            <li CLASS=instructions>ctrl+A
            <li CLASS=instructions>copy and paste below
        </OL>


            <FORM NAME="form3_longDesc" METHOD="post">
                <TEXTAREA NAME="textArea_longDesc" CLASS="textAreaa" ONCLICK="javascript:this.select()" ONPASTE="var e=this; setTimeout(function(){form3_longDesc.submit();}, 4);"></TEXTAREA><BR>
                <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#"><!--- 
                <INPUT TYPE="Submit" VALUE="save"> --->
            </FORM>
        </DIV>
    </CFOUTPUT>ij
