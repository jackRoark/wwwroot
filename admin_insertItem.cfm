<!--- ==========================================================================

Template:           admin_insertItem.cfm  
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/9/2005  

Description:        for manually inserting new items 

Notes:              from admin_item.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSET databaseToUse = application.bhs_inventory1>



<!---if form was submitted, insert --->
<CFIF IsDefined("FORM.text_description")>

    <!---detail: -------------------------------------------------------------->
    <!---first check if it's already there--->
    <CFQUERY name="q_detail" datasource="#databaseToUse#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#FORM.text_STK_NUM#'
    </CFQUERY>
    <CFIF q_detail.RecordCount EQ 0>
        <CFQUERY name="i_detail" datasource="#databaseToUse#">
            INSERT tb_detail(
                description,
                stk_num,
                DOM_QTY,
                EACH_COST,
                ACE_RETAIL,
                UOM_TEXT,
                MFR_NUM,
                DEF_GDS_POLICY,
                ITM_GRAPH_NUM,
                
                COMDTYGRP_NUM,
                PROD_GRP_COD,
                MERCH_CLS_CODE,
                RSC,
                WGT,
                CUBIC_MEA,
                VENDOR_NO,
                UPC,
                ABB_CNTRY_NAME  
            )
            VALUES(        
                '#FORM.text_description#',
                '#FORM.text_STK_NUM#',
                '#FORM.text_DOM_QTY#',
                '#FORM.text_EACH_COST#',
                '#FORM.text_ACE_RETAIL#',
                '#FORM.text_UOM_TEXT#',
                '#FORM.text_MFR_NUM#',
                '#FORM.text_DEF_GDS_POLICY#',
                '#FORM.text_ITM_GRAPH_NUM#',
                '#FORM.text_COMDTYGRP_NUM#',
                '#FORM.text_PROD_GRP_COD#',
                '#FORM.text_MERCH_CLS_CODE#',
                '#FORM.text_RSC#',
                '#FORM.text_WGT#',
                '#FORM.text_CUBIC_MEA#',
                '#FORM.text_VENDOR_NO#',
                '#FORM.text_UPC#',
                '#FORM.text_ABB_CNTRY_NAME#'
            )
        </CFQUERY>
    <CFELSE>
        <CFOUTPUT>#FORM.text_STK_NUM#</CFOUTPUT> already in tb_detail<BR>
    </CFIF>
    
    <!---upsAble: ------------------------------------------------------------->
    <CFPARAM NAME="FORM.checkBox_hazardousMaterial" DEFAULT="N" TYPE="string">
    <CFPARAM NAME="FORM.checkBox_globalRestriction" DEFAULT="N" TYPE="string">
    <CFPARAM NAME="FORM.checkBox_localRestriction1" DEFAULT="N" TYPE="string">
    <CFPARAM NAME="FORM.checkBox_localRestriction2" DEFAULT="N" TYPE="string">
    <!---first check if it's already there--->
    <CFQUERY name="q_upsAble" datasource="#databaseToUse#">
        SELECT *
        FROM tb_upsAble
        WHERE ch_aceNumber = '#FORM.text_STK_NUM#'
    </CFQUERY>
    <CFIF q_upsAble.RecordCount EQ 0>
        <CFQUERY name="i_upsAble" datasource="#databaseToUse#">
            INSERT tb_upsAble(
                ch_aceNumber,
                ch_upsQualify,
                ch_hazardousMaterial,
                ch_globalRestriction,
                ch_localRestriction1,
                ch_localRestriction2
            )
            VALUES( 
                '#FORM.text_STK_NUM#',
                '#FORM.radio_upsQualify#',
                '#FORM.checkBox_hazardousMaterial#',
                '#FORM.checkBox_globalRestriction#',
                '#FORM.checkBox_localRestriction1#',
                '#FORM.checkBox_localRestriction2#'
            ) 
        </CFQUERY>
    <CFELSE>
        <CFOUTPUT>#FORM.text_STK_NUM#</CFOUTPUT> already in tb_upsAble<BR>
    </CFIF>
    
    <!---bullets: ------------------------------------------------------------->
    <!---first check if it's already there--->
    <CFQUERY name="q_longDesc" datasource="#databaseToUse#">
        SELECT *
        FROM tb_longDesc
        WHERE ace_sku = '#FORM.text_STK_NUM#'
    </CFQUERY>
    <CFIF q_longDesc.RecordCount EQ 0>
        <CFLOOP COLLECTION="#FORM#" ITEM="i">
            <CFIF FindNoCase("text_bulletText_",i) GT 0>
                <CFSET thisBullet = '#Evaluate("FORM.#i#")#'>
                <CFIF thisBullet NEQ "">
                    <CFQUERY name="i_longDesc" datasource="#databaseToUse#">
                        INSERT tb_longDesc(
                            ace_sku,
                            bullet_text,
                            sequence_number
                        )
                        VALUES(
                            '#FORM.text_STK_NUM#',
                            '#thisBullet#',
                            '#Right(i,2)#'                
                        )
                    </CFQUERY>
                </CFIF>
            </CFIF>
        </CFLOOP>
    <CFELSE>
        <CFOUTPUT>#FORM.text_STK_NUM#</CFOUTPUT> already in tb_longDesc<BR>
    </CFIF>

</CFIF>

<STYLE>TD,INPUT{font-family:tahoma;font-size:11px}</STYLE>
<FORM NAME="form_detailUPSableLongDesc" METHOD="post">
<TABLE BGCOLOR="ivory">
    <TR>
        <TD>
            <TABLE>
                <TR>
                    <TD COLSPAN="2">description<BR>
                    <INPUT TYPE="Text" NAME="text_description" VALUE="" STYLE="width:217" MAXLENGTH="24"></TD>
                </TR>
                <TR>
                    <TD>STK_NUM</TD>
                    <TD><INPUT TYPE="Text" NAME="text_STK_NUM" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>DOM_QTY</TD>
                    <TD><INPUT TYPE="Text" NAME="text_DOM_QTY" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>EACH_COST</TD>
                    <TD STYLE="color:red"><INPUT TYPE="Text" NAME="text_EACH_COST" VALUE="" MAXLENGTH="10"></TD>
                </TR>
                <TR>
                    <TD>ACE_RETAIL</TD>
                    <TD STYLE="color:green"><INPUT TYPE="Text" NAME="text_ACE_RETAIL" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>UOM_TEXT</TD>
                    <TD><INPUT TYPE="Text" NAME="text_UOM_TEXT" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>MFR_NUM</TD>
                    <TD><INPUT TYPE="Text" NAME="text_MFR_NUM" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>DEF_GDS_POLICY</TD>
                    <TD><INPUT TYPE="Text" NAME="text_DEF_GDS_POLICY" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>ITM_GRAPH_NUM</TD>  
                    <TD><INPUT TYPE="Text" NAME="text_ITM_GRAPH_NUM" VALUE="" MAXLENGTH="6"></TD>
                </TR>
            </TABLE></TD>
        <TD>
            <TABLE>
                <TR>
                    <TD>COMDTYGRP_NUM</TD>
                    <TD><INPUT TYPE="Text" NAME="text_COMDTYGRP_NUM" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>PROD_GRP_COD</TD>
                    <TD><INPUT TYPE="Text" NAME="text_PROD_GRP_COD" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>MERCH_CLS_CODE</TD>
                    <TD><INPUT TYPE="Text" NAME="text_MERCH_CLS_CODE" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>RSC</TD>
                    <TD><INPUT TYPE="Text" NAME="text_RSC" VALUE=""></TD>
                <TR>
                    <TD>WGT</TD>
                    <TD><INPUT TYPE="Text" NAME="text_WGT" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>CUBIC_MEA</TD>
                    <TD><INPUT TYPE="Text" NAME="text_CUBIC_MEA" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>VENDOR_NO</TD>
                    <TD><INPUT TYPE="Text" NAME="text_VENDOR_NO" VALUE=""></TD>
                </TR>
                <TR>
                    <TD>UPC</TD>
                    <TD><INPUT TYPE="Text" NAME="text_UPC" VALUE="" MAXLENGTH="12"></TD>
                </TR>
                <TR>
                    <TD>ABB_CNTRY_NAME</TD>
                    <TD><INPUT TYPE="Text" NAME="text_ABB_CNTRY_NAME" VALUE=""></TD>
                </TR>
            </TABLE></TD>
    </TR>
</TABLE>
<TABLE BGCOLOR="Mintcream">
<TR>
	<TD>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="Y" CHECKED>yes<BR>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="N">no<BR></TD>
	<TD>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="O">ovr<BR>
        <INPUT TYPE="radio" NAME="radio_upsQualify" VALUE="L">ltl<BR></TD>
	<TD>
        <INPUT TYPE="checkbox" NAME="checkBox_hazardousMaterial" VALUE="Y">hazardousMaterial<BR>
        <INPUT TYPE="checkbox" NAME="checkBox_globalRestriction" VALUE="Y">globalRestriction<BR></TD>
	<TD>
        <INPUT TYPE="checkbox" NAME="checkBox_localRestriction1" VALUE="Y">localRestriction1<BR>
        <INPUT TYPE="checkbox" NAME="checkBox_localRestriction2" VALUE="Y">localRestriction2 <B>(canceled item)</B><BR></TD>
	<TD></TD>
</TR>
</TABLE>
<DIV STYLE="background-color:mistyrose">
<CFLOOP INDEX="i" FROM="1" TO="20">
    <CFIF i LT 10>
        <CFSET sequence_number = "0" & i>
    <CFELSE>
        <CFSET sequence_number = i>
    </CFIF>
    <CFOUTPUT>
        #sequence_number#<INPUT TYPE="Text" NAME="text_bulletText_#sequence_number#" VALUE="" STYLE="width:400" MAXLENGTH="42"><BR>
    </CFOUTPUT>
</CFLOOP>
</DIV>

<INPUT TYPE="Submit">
</FORM>

<CFDUMP VAR="#form#">

</BODY>