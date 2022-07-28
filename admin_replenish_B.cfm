<!--- this was used to build these queries then it was copy-pasted into
admin_replenish.cfm
now it can keep being used for testing --->


<CFSET FORM.hidden_upc = "799385079021">
<CFSET FORM.name_QOH = 88>
<CFSET SESSION.ahole = "tony">
<CFSET currentTuesday = '2016-11-08 00:00:00.000'>

<CFIF IsDefined("FORM.hidden_upc")>
    <!--- first see if it's already in WOF --->
    <CFQUERY NAME="q_checkFirst_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT TOP 1 1
        FROM tb_opaWOF
        WHERE vc_gtin = '#FORM.hidden_upc#'
        AND dt_tuesdayOrder = '#currentTuesday#'
    </CFQUERY>

    <CFIF q_checkFirst_WOF.RecordCount EQ 0>
        <!--- first get sku and details with upc, cascading the source (for old UPCs) --->
        
        <!--- checkFirst tb_detail4 rsc-F--->
        <CFQUERY NAME="q_checkFirst_tbDetail4_rscF" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_detail4
            WHERE vc_gtin = '#FORM.hidden_upc#'
            AND ch_rsc = 'FL01'
            AND si_rscQty > 0
        </CFQUERY>
        <CFIF q_checkFirst_tbDetail4_rscF.RecordCount GT 0>
        EINS (in WOF, in tb_detail4--rsc-F)
            <CFSCRIPT>
                this_sku              = q_checkFirst_tbDetail4_rscF.vc_sku;
                this_desc     = REPLACE(q_checkFirst_tbDetail4_rscF.vc_shortDesc,'""', '"');
                this_OM               = q_checkFirst_tbDetail4_rscF.si_om;
                this_OMcost           = q_checkFirst_tbDetail4_rscF.sm_eachCost * q_checkFirst_tbDetail4_rscF.si_om;
                this_rscF             = q_checkFirst_tbDetail4_rscF.si_rscQty;//----------------------------
                this_rscX             = "?";

                this_articleStatus    = q_checkFirst_tbDetail4_rscF.ch_articleStatus;
                this_lastPurchaseDate = q_checkFirst_tbDetail4_rscF.ch_lastPurchaseDate;

                this_aceRetail        = q_checkFirst_tbDetail4_rscF.sm_aceRetail;
                this_eachCost         = q_checkFirst_tbDetail4_rscF.sm_eachCost;          
            </CFSCRIPT>
        <CFELSE>    
            <!--- if not in tb_detail4 rsc-F, check tb_detail4 rsc-X--->
            <CFQUERY NAME="q_checkFirst_tbDetail4_rscX" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_detail4
            WHERE vc_gtin = '#FORM.hidden_upc#'
            AND ch_rsc = 'AL01'
            </CFQUERY>
            <CFIF q_checkFirst_tbDetail4_rscX.RecordCount GT 0>
            ZWEI (in WOF, in tb_detail4--not rsc-F; yes rsc-C)
                <CFSCRIPT>
                    this_sku              = q_checkFirst_tbDetail4_rscX.vc_sku;
                    this_desc     = REPLACE(q_checkFirst_tbDetail4_rscX.vc_shortDesc,'""', '"');
                    this_OM               = q_checkFirst_tbDetail4_rscX.si_om;
                    this_OMcost           = q_checkFirst_tbDetail4_rscX.sm_eachCost * q_checkFirst_tbDetail4_rscX.si_om;
                    this_rscF             = "?";
                    this_rscX             = q_checkFirst_tbDetail4_rscX.si_rscQty;//----------------------------

                    this_articleStatus    = q_checkFirst_tbDetail4_rscX.ch_articleStatus;
                    this_lastPurchaseDate = q_checkFirst_tbDetail4_rscX.ch_lastPurchaseDate;

                    this_aceRetail        = q_checkFirst_tbDetail4_rscX.sm_aceRetail;
                    this_eachCost         = q_checkFirst_tbDetail4_rscX.sm_eachCost;          
                </CFSCRIPT>
            <CFELSE>
                <!--- if not in neither rsc --->
                DREI in tb_detail4--not rsc-F; not rsc-X)
                <CFSCRIPT>
                    this_sku              = "0";
                    this_desc             = "0";
                    this_OM               = 0;
                    this_OMcost           = 0;
                    this_rscF             = 0;
                    this_rscX             = 0;

                    this_articleStatus    = "0";
                    this_lastPurchaseDate = "00";

                    this_aceRetail        = 0;
                    this_eachCost         = 0;
                </CFSCRIPT>
            </CFIF>    
        </CFIF><!--- 
        <CFQUERY NAME="i_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
            INSERT INTO tb_opaWOF(            
                vc_sku,
                vc_desc,
                in_OM,
                sm_OMcost,
                in_rscF,
                in_rscX,

                ch_articleStatus,
                ch_lastPurchaseDate,

                sm_aceRetail,
                sm_eachCost,

                vc_ahole,
                vc_gtin,
                dt_lineInserted,
                dt_tuesdayOrder,
                in_QOH
            )VALUES(
                '#this_sku#',
                '#this_desc#',
                #this_OM#,
                #this_OMcost#,
                '#this_rscF#',
                '#this_rscX#',

                '#this_articleStatus#',
                '#this_lastPurchaseDate#',

                #this_aceRetail#,
                #this_eachCost#, 

                '#SESSION.ahole#',
                '#FORM.hidden_upc#',               
                #CreateODBCDateTime(Now())#,
                '#currentTuesday#',
                #FORM.name_QOH#
                )
        </CFQUERY> --->
        <CFOUTPUT>
            #this_sku#<BR>
            #this_desc#<BR>
            #this_OM#<BR>
            #this_OMcost#<BR>
            #this_rscF#<BR>
            #this_rscX#<BR>
            #this_articleStatus#<BR>
            #this_lastPurchaseDate#<BR>
            #this_aceRetail#<BR>
            #this_eachCost#<BR>
            #FORM.hidden_upc#
        </CFOUTPUT>
    <CFELSE>
        FIER<!--- 
        <CFQUERY NAME="u_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
            UPDATE tb_opaWOF
            SET 
                in_QOH = #FORM.name_QOH#,
                dt_lineInserted = #CreateODBCDateTime(Now())#

            WHERE vc_gtin = '#FORM.hidden_upc#'
            AND dt_tuesdayOrder = '#currentTuesday#'
        </CFQUERY> --->
        <CFOUTPUT>
            in_QOH = #FORM.name_QOH#,<BR>
            dt_lineInserted = #CreateODBCDateTime(Now())#        <BR>
            WHERE vc_gtin = '#FORM.hidden_upc#'<BR>
            AND dt_tuesdayOrder = '#currentTuesday#'
        </CFOUTPUT><BR>
    </CFIF>    
</CFIF>






<!--- 

    else checkSecond tb_detail
    else checkThird tb_detail_newDeleted
    else checkFourth tb_detail2 (for sku only, at least)--> if no longDEsc, "issue with bin tag--check acenet!"

    then check if it was already entered in this week's WOF

    if yes, update QOH, and spacetime only

    if not, insert
 --->

