\<!--- ==========================================================================

Template:       admin_replenish.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 10/26/14 7:23P Sunday 

Description:    goto this after scanning a barcode

Notes:          onclick="location.href='zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D';"

=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="notPublic.inc"> --->
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<STYLE>
.buttons_number {width:100px;height:100px;font-size:80px;}
.buttons_number2{width:150px;height:150px;font-size:100px}
.select_aholes  {width:670px;height:150px;font-size:100px}
.link,TD{font-size:60px}
.ahole  {font-size:30px}
</STYLE>
<CFPARAM NAME="SESSION.ahole" DEFAULT="no_one">
<CFINCLUDE TEMPLATE="opa/nextTuesday.inc">
<CFSET currentTuesday = nextTuesday><!--- 
<CFSET currentTuesday = '2016-10-11 00:00:00.000'> --->

<DIV ID="divWait" style="background-color:beige;font-size:60px;position:absolute;width:900px;height:500px;visibility:hidden">one sec...</DIV>

<CFIF IsDefined("URL.thisAhole")>
    <CFSET SESSION.ahole = "#URL.thisAhole#">
</CFIF>

<CFIF SESSION.ahole IS "no one" OR SESSION.ahole IS "no_one" OR IsDefined("URL.thisAhole")>
    <SPAN CLASS=link>select your name below:</SPAN><BR>
    <SELECT NAME="select_ahole"    
            ONCHANGE="location.href='?thisAhole=' + this.options[this.selectedIndex].value;this.disable = true"
            CLASS="select_aholes">

            <OPTION <CFIF SESSION.ahole IS "no_one"> SELECTED </CFIF>VALUE="no_one">(tap here)</OPTION>
            <OPTION <CFIF SESSION.ahole IS "T">   SELECTED </CFIF>VALUE="T">T</OPTION>
            <OPTION <CFIF SESSION.ahole IS "KK">  SELECTED </CFIF>VALUE="KK">KK</OPTION>
            <OPTION <CFIF SESSION.ahole IS "Robert"> SELECTED </CFIF>VALUE="Robert">Robert</OPTION>
            <OPTION <CFIF SESSION.ahole IS "Ele">    SELECTED </CFIF>VALUE="Ele">ele</OPTION>
            <OPTION <CFIF SESSION.ahole IS "Alex">   SELECTED </CFIF>VALUE="Alex">Alex</OPTION>
            <OPTION <CFIF SESSION.ahole IS "Boss">  SELECTED </CFIF>VALUE="Boss">Boss</OPTION>
            <OPTION <CFIF SESSION.ahole IS "Tony">   SELECTED </CFIF>VALUE="Tony">Tony</OPTION>
            <OPTION <CFIF SESSION.ahole IS "trainee">SELECTED </CFIF>VALUE="trainee">trainee</OPTION>
    </SELECT><BR>    <BR><BR>
    <A href="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D" class=link>START</a><!--- 
    <cfdump var="#FORM#">        
    </cfdump>
    <cfdump var="#SESSION#">        
    </cfdump> --->
    <CFEXIT>
</CFIF>

<SCRIPT>
    function submitAndBlock(){

    }
</SCRIPT>
<!--- when upc is scanned --->
<CFIF IsDefined("URL.u")>
    <FORM method='POST' xonsubmit="location.href='zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D'">
    <DIV class=link ALIGN=CENTER>
        <table border="1"><TR><TD>
            <A href="?thisAhole=no one"><SPAN CLASS="ahole"><CFOUTPUT>#SESSION.ahole#</CFOUTPUT></SPAN></A><BR>
            <CFOUTPUT>#URL.u#</CFOUTPUT></TD>
    <TD>
        <BUTTON type="submit" value="0"  ID="name_QOH" NAME="name_QOH" class="buttons_number2" onclick="this.submit;getElementById('divWait').style.visibility='visible'">0</BUTTON>
        <BUTTON type="submit" value="1"  ID="name_QOH" NAME="name_QOH" class="buttons_number2" onclick="this.submit;getElementById('divWait').style.visibility='visible'">1</BUTTON>
        <BUTTON type="submit" value="2"  ID="name_QOH" NAME="name_QOH" class="buttons_number2" onclick="this.submit;getElementById('divWait').style.visibility='visible'">2</BUTTON><BR></TD>
     <TR><TD colspan=2>
        <BUTTON type="submit" value="3"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">3</BUTTON>
        <BUTTON type="submit" value="4"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">4</BUTTON>
        <BUTTON type="submit" value="5"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">5</BUTTON>
        <BUTTON type="submit" value="6"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">6</BUTTON>
        <BUTTON type="submit" value="7"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">7</BUTTON>
        <BUTTON type="submit" value="8"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">8</BUTTON>
        <BUTTON type="submit" value="9"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">9</BUTTON><br />
        <!--- 
        <BUTTON type="submit" value="11" ID="eleven" class="buttons_number">11</BUTTON>
        <BUTTON type="submit" value="12" ID="zwolf" class="buttons_number">12</BUTTON>
        <BUTTON type="submit" value="13" ID="dreisen" class="buttons_number">13</BUTTON>
        <BUTTON type="submit" value="14" ID="fiersen" class="buttons_number">14</BUTTON>
        <INPUT type="submit" value="15" ID="funfsen" class="buttons_number"> --->
        <DIV align="center">
            <BUTTON type="button" onclick='document.getElementById("zen").value --;' class="buttons_number2">-</BUTTON>

            <INPUT  type="submit" value="10" ID="zen" 
                    name="name_QOH" class="buttons_number2" 
                    Xonclick="location.href='zxing://scan/?ret=http%3A%2F%2F52.7.2.148%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D';"
                    onclick="this.submit;getElementById('divWait').style.visibility='visible'">

            <BUTTON type="button" onclick='document.getElementById("zen").value ++;' class="buttons_number2">+</BUTTON>
        </DIV>
        <INPUT type="hidden" name="hidden_upc" value=<CFOUTPUT>#URL.u#</CFOUTPUT>>
        <A href="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D" class=link>cancel, scan again</a>
    </FORM>                           <!--- 
    <A href="zxing://scan/?ret=http%3A%2F%2Ffoo.com%2Fproducts%2F%7BCODE%7D%2Fdescription&SCAN_FORMATS=UPC_A,EAN_13">654</a>
    <A href="http%3A%2F%2Fzxing.appspot.com%2Fscan%3Fret%3Dhttp%3A%2F%2Fwww.buyhardwaresupplies.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D" class=link>222</a>
     --->    
 <CFELSE>
    <DIV class=link ALIGN=CENTER>
    <CFOUTPUT>#SESSION.ahole#</CFOUTPUT>    <BR><BR>
            <A href="?thisAhole=no one">sign out</A><BR><BR><!--- 
            <A href="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com      %2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D" class=link>start scanning</a> --->
            <A href="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D" class=link>start scanning</a>
</CFIF>  

<!--- when QOH is submitted X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X
   X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X
   X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X    X--->
<CFIF IsDefined("FORM.name_QOH")>
    <CFSCRIPT>
        originalScannedUPC = FORM.hidden_upc;
        if(LEN(FORM.hidden_upc) EQ 11){
            FORM.hidden_upc = "0" & FORM.hidden_upc;
        }
        if (LEN(FORM.hidden_upc) EQ 10){
            FORM.hidden_upc = "00" & FORM.hidden_upc;
        }
        if (LEN(FORM.hidden_upc) EQ 9){
            FORM.hidden_upc = "000" & FORM.hidden_upc;
        }
    </CFSCRIPT> 


         ----------------------------------------------------------------------------------------------------------------------------------already in this weeks WOF?
    <CFQUERY NAME="q_checkFirst_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT TOP 1 1
        FROM tb_opaWOF
        WHERE vc_gtin = '#FORM.hidden_upc#'
        AND dt_tuesdayOrder = '#currentTuesday#'
    </CFQUERY>

         ----------------------------------------------------------------------------------------------------------------------------------not in this weeks WOF, so insert
    <CFIF q_checkFirst_WOF.RecordCount EQ 0>
                            <!--- first get sku and details with upc, cascading the source (for old UPCs) --->
                            
                             -------------------------------------------------------------------------------------------------found in tb4?
                            <!--- checkFirst tb_detail4 rsc-F--->
                            <CFQUERY NAME="q_checkFirst_tbDetail4_rscF" DATASOURCE="#application.bhs_inventory1#">
                                SELECT TOP 1 *
                                FROM tb_detail4
                                WHERE vc_gtin = '#FORM.hidden_upc#'
                                AND vc_shortDesc NOT LIKE 'NS%' --block displays, like 038398001040
                            </CFQUERY>

                             -------------------------------------------------------------------------------------------------yes in tb4, so data from tb4
                            <CFIF q_checkFirst_tbDetail4_rscF.RecordCount GT 0>
                                EINS
                                <CFSCRIPT>
                                    this_sku              = q_checkFirst_tbDetail4_rscF.vc_sku;
                                    this_desc     = REPLACE(q_checkFirst_tbDetail4_rscF.vc_shortDesc,'""', '"');
                                    this_OM               = q_checkFirst_tbDetail4_rscF.si_om;
                                    this_OMcost           = q_checkFirst_tbDetail4_rscF.sm_eachCost * q_checkFirst_tbDetail4_rscF.si_om;
                                    this_rscF             = q_checkFirst_tbDetail4_rscF.si_maxRscQty;//-!-!_!_--!-!-!_!_--!-!-!_!_--!-!-!_!_--!-!-

                                    this_articleStatus    = q_checkFirst_tbDetail4_rscF.ch_articleStatus;
                                    this_lastPurchaseDate = q_checkFirst_tbDetail4_rscF.ch_lastPurchaseDate;

                                 // this_aceRetail        = q_checkFirst_tbDetail4_rscF.sm_aceRetail;
                                    this_aceRetail        = q_checkFirst_tbDetail4_rscF.sm_level1;
                                    this_eachCost         = q_checkFirst_tbDetail4_rscF.sm_eachCost;          
                                </CFSCRIPT>








                             -------------------------------------------------------------------------------------------------not in tb4, so data from older WOFs, tb6, tb3, tb2, tb1
                            <CFELSE>    

                                zwei: older WOF--------------------------------------------------------------
                                <!--- from D:\_\gitRepos\sqlCode\opa\wof.v.2.0\1_mon\UPCs_in_WOFs.sql --->
                                <CFQUERY name="q_wof" datasource="#application.bhsOrderInfo1#">
                                    SELECT
                                            vc_sku,
                                            vc_desc,
                                            dt_tuesdayOrder,
                                            1 as rowOrder
                                        FROM 
                                            tb_opaWOF
                                        WHERE 
                                            vc_gtin = '#FORM.hidden_upc#'
                                        AND 
                                            vc_desc NOT LIKE 'not found:%'

                                    UNION 
                                      
                                    SELECT
                                            vc_sku,
                                            vc_desc,
                                            dt_tuesdayOrder,
                                            2 as rowOrder
                                        FROM 
                                            tb_opaWOF_backup
                                        WHERE 
                                            vc_gtin = '#FORM.hidden_upc#'
                                        AND 
                                            vc_desc NOT LIKE 'not found:%'
                                      
                                    ORDER BY rowOrder ASC, dt_tuesdayOrder DESC
                                </CFQUERY>


                                --drei: tb6--------------------------------------------------------------
                                <CFQUERY name="q_tb6" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        vc_sku, 
                                        vc_shortDesc
                                    FROM tb_detail6
                                    WHERE vc_GTIN = '#FORM.hidden_upc#'
                                </CFQUERY>

                                --fier: tb3--------------------------------------------------------------
                                <CFQUERY name="q_tb3" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        vc_sku, 
                                        vc_shortDesc
                                    FROM tb_detail3
                                    WHERE vc_GTIN = '#FORM.hidden_upc#'
                                </CFQUERY>

                                --funf: tb1--------------------------------------------------------------
                                <CFQUERY name="q_tb1" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        stk_num, 
                                        description
                                    FROM tb_detail
                                    WHERE upc = '#FORM.hidden_upc#'
                                </CFQUERY>



                                <CFIF q_wof.RecordCount GT 0>
                                    <CFSCRIPT>
                                        this_sku    = ddd.vc_sku;
                                        this_desc   = REPLACE(ddd.vc_shortDesc,'""', '"') & "tbw";
                                    </CFSCRIPT>
                                <CFELSE>
                                    <CFIF q_tb6.RecordCount GT 0>
                                        <CFSCRIPT>
                                            this_sku    = ddd.vc_sku;
                                            this_desc   = REPLACE(ddd.vc_shortDesc,'""', '"') & "tb6";
                                        </CFSCRIPT>
                                    <CFELSE>
                                        <CFIF q_tb3.RecordCount GT 0>
                                            <CFSCRIPT>
                                                this_sku    = ddd.vc_sku;
                                                this_desc   = REPLACE(ddd.vc_shortDesc,'""', '"') & "tb3";
                                            </CFSCRIPT>
                                        <CFELSE>
                                            <CFIF q_tb1.RecordCount GT 0>
                                                <CFSCRIPT>
                                                    this_sku    = ddd.vc_sku;
                                                    this_desc   = REPLACE(ddd.vc_shortDesc,'""', '"') & "tb1";
                                                </CFSCRIPT>
                                            <CFELSE>
                                                <CFSCRIPT>
                                                    this_sku  = "8888888";
                                                    this_desc = "not found: " & 
                                                                FORM.hidden_upc & 
                                                                " ; search <A HREF=https://acenet.aceservices.com/item-detail-direct-sku?SKU=" & 
                                                                FORM.hidden_upc & 
                                                                " target=_blank>acenet</A>, <A HREF=https://www.google.com/search?q=" & 
                                                                FORM.hidden_upc & 
                                                                " target=_blank>google</A>";
                                                </CFSCRIPT>
                                                
                                            </CFIF>    
                                        </CFIF>    
                                    </CFIF>    
                                </CFIF>

                                <!--- the rest of them --->
                                <CFSCRIPT>
                                    this_OM               = 1;
                                    this_OMcost           = 0;
                                    this_rscF             = 0;

                                    this_articleStatus    = "?";
                                    this_lastPurchaseDate = "??????";

                                    this_aceRetail        = 0;
                                    this_eachCost         = 0;
                                </CFSCRIPT>

   
                            </CFIF>
                            <CFQUERY NAME="i_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
                                INSERT INTO tb_opaWOF(            
                                    vc_sku,
                                    vc_desc,
                                    in_OM,
                                    sm_OMcost,
                                    in_rscF,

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

                                    '#this_articleStatus#',
                                    '#this_lastPurchaseDate#',

                                     #this_aceRetail#,--sm_level1 is coming in here
                                     #this_eachCost#, 

                                    '#SESSION.ahole#',
                                    '#FORM.hidden_upc#',               
                                    #CreateODBCDateTime(Now())#,
                                    '#currentTuesday#',
                                    #FORM.name_QOH#
                                    )
                            </CFQUERY>





         ----------------------------------------------------------------------------------------------------------------------------------yes in this weeks WOF, so update qty and date only
    <CFELSE>
                            FIER
                            <CFQUERY NAME="u_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
                                UPDATE tb_opaWOF
                                SET 
                                    in_QOH = #FORM.name_QOH#,
                                    dt_lineInserted = #CreateODBCDateTime(Now())#

                                WHERE vc_gtin = '#FORM.hidden_upc#'
                                AND dt_tuesdayOrder = '#currentTuesday#'
                            </CFQUERY>
    </CFIF>
    <CFLOCATION URL="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D">
</CFIF>
<!--- 
    <cfdump var="#FORM#">        
    </cfdump>
    <cfdump var="#SESSION#">        
    </cfdump>
<BR><BR><BR><BR>
<A HREF="zxing://scan/?ret=http%3A%2F%2Fwof.aceopa.com%2Fadmin_replenish.cfm%3Fu%3D%7BCODE%7D">test iphone1 zxing</A><BR>
<A HREF="qrcode://">test iphone2</A>     --->