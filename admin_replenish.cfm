<!--- ==========================================================================

Template:       admin_replenish.cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           Tony 10/26/14 7:23P Sunday 

Description:    ***scan.aceopa.com***
                goto this after scanning a barcode

Notes:          see onenote zxing

=========================================================================== ---><!--- 
<CFINCLUDE TEMPLATE="notPublic.inc"> --->
<TITLE>scan.aceopa.com</TITLE>
<STYLE>
    .buttons_number {width:100px;height:100px;font-size:80px;}
    .buttons_number2{width:150px;height:150px;font-size:100px}
    .select_aholes  {width:670px;height:150px;font-size:100px}
    .link,TD{font-size:60px}
    .ahole  {font-size:30px}
</STYLE>

<CFPARAM NAME="URL.thisAhole" DEFAULT="nobody">
<CFPARAM NAME="URL.u"         DEFAULT="none">

<CFINCLUDE TEMPLATE="opa/nextTuesday.inc">
<CFSET currentTuesday = nextTuesday>

<DIV ID="divWait" style="background-color:beige;font-size:60px;position:absolute;width:900px;height:500px;visibility:hidden">one sec...</DIV>

<!--- url for scanning --->
<cfscript>
    url1 = 'binaryeye://scan/?ret=';
    url2 = 'http://wof.aceopa.com/admin_replenish.cfm?u={CODE}&thisAhole=';
    url3 = URL.thisAhole;
    url4 = url2 & url3;
    url5 = urlEncodedFormat(url4);
    url6 = url1 & url5;
    // writeOutput(url6);
</cfscript>

<CFIF URL.thisAhole IS "nobody" or URL.thisAhole IS 'no_one'>
    <SPAN CLASS=link>select your name below:</SPAN><BR>
    <SELECT NAME="select_ahole"    
            ONCHANGE="location.href='?thisAhole=' + this.options[this.selectedIndex].value;this.disable = true"
            CLASS="select_aholes">
            <OPTION <CFIF URL.thisAhole IS "no_one"> SELECTED </CFIF>VALUE="no_one">(tap here)</OPTION>
            <OPTION <CFIF URL.thisAhole IS "Eduardo">SELECTED </CFIF>VALUE="Eduardo">Eduardo</OPTION>
            <OPTION <CFIF URL.thisAhole IS "Robert"> SELECTED </CFIF>VALUE="Robert">Robert</OPTION>
            <OPTION <CFIF URL.thisAhole IS "Ele">    SELECTED </CFIF>VALUE="Ele">Ele</OPTION>
            <OPTION <CFIF URL.thisAhole IS "Alex">   SELECTED </CFIF>VALUE="Alex">Alex</OPTION>
            <OPTION <CFIF URL.thisAhole IS "AlexJr"> SELECTED </CFIF>VALUE="AlexJr">AlexJr</OPTION>
            <OPTION <CFIF URL.thisAhole IS "Boss">   SELECTED </CFIF>VALUE="Boss">Boss</OPTION>
            <OPTION <CFIF URL.thisAhole IS "Tony">   SELECTED </CFIF>VALUE="Tony">Tony</OPTION>
            <OPTION <CFIF URL.thisAhole IS "trainee">SELECTED </CFIF>VALUE="trainee">trainee</OPTION>
    </SELECT>
    
<!--- ahole but no upc======================================================================== --->
 <CFELSEIF URL.u IS "none">
    <DIV class=link ALIGN=CENTER><BR>
        <CFOUTPUT>
            #URL.thisAhole# is signed in<BR><BR>
            <A href="#url6#" class=link>start scanning</a><BR><BR>
            <A href="?thisAhole=nobody">sign out</A>
        </CFOUTPUT>
    </DIV>
<!--- when upc is scanned ======================================================================--->
<CFELSEIF IsDefined("URL.u")>

    <!--- bad scan --->
    <CFIF Len(URL.u) LT 9>
        <CFOUTPUT>
            <DIV class="link" align=center>
                UPC came back as:
                <DIV style="color: red;">#URL.u#</DIV>
                <DIV style="font-size: 30;">(too short!)</DIV>
                <BR>
            </DIV>
            <A href="#url6#" class=link>go back, try again</a>
        </CFOUTPUT>
        <cfexit>
    </CFIF>    


    <FORM method='POST'>
    <DIV class=link ALIGN=CENTER>
        <table border="1"><TR><TD>
            <A href="?thisAhole=nobody"><SPAN CLASS="ahole"><CFOUTPUT>#URL.thisAhole#</CFOUTPUT></SPAN></A><BR>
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
                <BUTTON type="submit" value="9"  ID="name_QOH" NAME="name_QOH" class="buttons_number"  onclick="this.submit;getElementById('divWait').style.visibility='visible'">9</BUTTON>
                <BUTTON type="submit" value="777" ID="name_QOH" NAME="name_QOH" class="buttons_number" onclick="this.submit;getElementById('divWait').style.visibility='visible'" 
                style="
                font-size: 22px; 
                font-weight:bold;
                line-height: 1; 
                text-align: center;">BIN<BR>TAG<BR>ONLY</BUTTON><br />
                <DIV align="center">
            <BUTTON type="button" onclick='document.getElementById("zen").value --;' class="buttons_number2">-</BUTTON>

            <INPUT  type="submit" value="10" ID="zen" 
                    name="name_QOH" class="buttons_number2" 
                    onclick="this.submit;getElementById('divWait').style.visibility='visible'">

            <BUTTON type="button" onclick='document.getElementById("zen").value ++;' class="buttons_number2">+</BUTTON>
        </DIV>
        <CFOUTPUT>
            <INPUT type="hidden" name="hidden_upc" value=#URL.u#>
            <A href="#url6#" class=link>cancel, scan again</a>
        </CFOUTPUT>
    </FORM> 


</CFIF>  

<!--- when QOH is submitted====================================================================================== UPC INCOMING =====================--->
<CFIF IsDefined("FORM.name_QOH")><!--- 
    why the fuck are we doing this if both tb4 and wof have multi-len upcs? 2of2 
    this must've been when upcs printed as integers and were missing the leading zeros--->
    <CFSCRIPT>
        if(LEN(FORM.hidden_upc) EQ 11){
            upc12 = "0" & FORM.hidden_upc;
        }
        else if (LEN(FORM.hidden_upc) EQ 10){
            upc12 = "00" & FORM.hidden_upc;
        }
        else if (LEN(FORM.hidden_upc) EQ 9){
            upc12 = "000" & FORM.hidden_upc;
        }
        else {
            upc12 = Right(FORM.hidden_upc, 12);
        }    
    </CFSCRIPT>


         ------------------------------------------------------------------------------------------------already in this weeks WOF via UPC?
    <CFQUERY NAME="q_checkFirst_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT TOP 1 1
        FROM tb_opaWOF
        WHERE vc_gtin = '#FORM.hidden_upc#'
        AND dt_tuesdayOrder = '#currentTuesday#'
    </CFQUERY>

         -------------------------------------------------------------------------------not in this week's WOF via UPC, so insert (if not found already there by SKU)
    <CFIF q_checkFirst_WOF.RecordCount EQ 0>
                            <!--- first get sku and details with upc, cascading the source (for old UPCs) --->
                            
                             -------------------------------------------------------------------------------------------------found in tb4?
                            <!--- checkFirst tb_detail4 rsc-F--->
                            <CFQUERY NAME="q_checkFirst_tbDetail4_rscF" DATASOURCE="#application.bhs_inventory1#">
                                SELECT TOP 1 *
                                FROM tb_detail4
                                WHERE Right(vc_GTIN,12) = '#upc12#'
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
                                    // this_rscF             = q_checkFirst_tbDetail4_rscF.si_maxRscQty;//-!-!_!_--!-!-!_!_--!-!-!_!_--!-!-!_!_--!-!-

                                    this_articleStatus    = q_checkFirst_tbDetail4_rscF.ch_articleStatus;
                                    this_lastPurchaseDate = q_checkFirst_tbDetail4_rscF.ch_lastPurchaseDate;

                                    this_aceRetail        = q_checkFirst_tbDetail4_rscF.sm_level2;
                                    this_eachCost         = q_checkFirst_tbDetail4_rscF.sm_eachCost;          
                                </CFSCRIPT>
                             -------------------------------------------------------------------------------------------------not in tb4, so data from older WOFs, tb6, tb3, tb2, tb1, tbg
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
                                            Right(vc_GTIN,12) = '#upc12#'
                                        AND 
                                            vc_desc NOT LIKE 'not found:%'
                                        AND 
                                            Len(vc_sku) >= 5

                                    UNION 
                                      
                                    SELECT
                                            vc_sku,
                                            vc_desc,
                                            dt_tuesdayOrder,
                                            2 as rowOrder
                                        FROM 
                                            tb_opaWOF_backup
                                        WHERE 
                                            Right(vc_GTIN,12) = '#upc12#'
                                        AND 
                                            vc_desc NOT LIKE 'not found:%'
                                        AND 
                                            Len(vc_sku) >= 5
                                      
                                    ORDER BY rowOrder ASC, dt_tuesdayOrder DESC
                                </CFQUERY>


                                --drei: tb6--------------------------------------------------------------
                                <CFQUERY name="q_tb6" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        vc_sku, 
                                        vc_shortDesc
                                    FROM tb_detail6
                                    WHERE 
                                        Right(vc_GTIN,12) = '#upc12#'
                                </CFQUERY>

                                --fier: tb3--------------------------------------------------------------
                                <CFQUERY name="q_tb3" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        vc_sku, 
                                        vc_shortDesc
                                    FROM tb_detail3
                                    WHERE 
                                        Right(vc_GTIN,12) = '#upc12#'
                                </CFQUERY>

                                --funf: tb1--------------------------------------------------------------
                                <CFQUERY name="q_tb1" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        stk_num, 
                                        description
                                    FROM tb_detail
                                    WHERE upc = '#FORM.hidden_upc#'
                                </CFQUERY>

                                --sechs: tbg--------------------------------------------------------------
                                <CFQUERY name="q_tbg" datasource="#application.bhs_inventory1#">
                                    SELECT 
                                        tbg.vc_sku       as tbgSKU, 
                                        tb4.vc_shortDesc as tbgDesc
                                    FROM 
                                        tb_GTINmfg tbg
                                    LEFT JOIN                   -- https://claude.ai/chat/7cecb974-3b4f-4211-9329-d6a8a7e0f7d7
                                        tb_detail4 tb4          
                                    ON                          
                                        tbg.vc_sku = tb4.vc_sku 
                                    WHERE
                                        Right(tbg.vc_GTIN,12) = '#upc12#'
                                </CFQUERY>

                                <CFIF q_wof.RecordCount GT 0>
                                    <CFSCRIPT>
                                        this_sku    = q_wof.vc_sku;
                                        this_desc   = REPLACE(REPLACE(q_wof.vc_desc,'""', '"'), " tbw", "") & " tbw";
                                    </CFSCRIPT>
                                <CFELSE>
                                    <CFIF q_tb6.RecordCount GT 0>
                                        <CFSCRIPT>
                                            this_sku    = q_tb6.vc_sku;
                                            this_desc   = REPLACE(q_tb6.vc_shortDesc,'""', '"') & " tb6";
                                        </CFSCRIPT>
                                    <CFELSE>
                                        <CFIF q_tb3.RecordCount GT 0>
                                            <CFSCRIPT>
                                                this_sku    = q_tb3.vc_sku;
                                                this_desc   = REPLACE(q_tb3.vc_shortDesc,'""', '"') & " tb3";
                                            </CFSCRIPT>
                                        <CFELSE>
                                            <CFIF q_tb1.RecordCount GT 0>
                                                <CFSCRIPT>
                                                    this_sku    = q_tb1.stk_num;
                                                    this_desc   = REPLACE(q_tb1.description,'""', '"') & " tb1";
                                                </CFSCRIPT>
                                            <CFELSE>
                                                <CFIF q_tbg.RecordCount GT 0>
                                                    <CFSCRIPT>
                                                        this_sku    = q_tbg.tbgSKU;
                                                        this_desc = Len(Trim(q_tbg.tbgDesc))
                                                                    ? REPLACE(q_tbg.tbgDesc,'""', '"') & " (tbg)"
                                                                    : "no longer available (tbg)"; //https://claude.ai/chat/7cecb974-3b4f-4211-9329-d6a8a7e0f7d7
                                                    </CFSCRIPT>
                                                <CFELSE>    
                                                    <CFSCRIPT>
                                                        this_sku  = "8888888";
                                                        this_desc = "not found: " & 
                                                                    FORM.hidden_upc & 
                                                                    "; search: <A HREF=https://acenet.aceservices.com/search/product?q=%7B%22QueryText%22%3A%22" & 
                                                                    FORM.hidden_upc & 
                                                                    "%22%7D target=_blank>acenet</A>, <A HREF=https://www.google.com/search?q=" & 
                                                                    FORM.hidden_upc & 
                                                                    " target=_blank>google</A>";
                                                    </CFSCRIPT>
                                                </CFIF>    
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



                            <!--- now that there's a value for sku, check if it had already been entered manually --->
                            <CFQUERY NAME="q_checkFirst" DATASOURCE="#application.bhsOrderInfo1#" MAXROWS="1">
                                SELECT TOP 1 *
                                FROM 
                                    tb_opaWOF
                                WHERE 
                                    vc_sku = '#this_sku#'
                                AND 
                                    vc_sku <> '8888888'
                                AND 
                                    dt_tuesdayOrder = '#currentTuesday#'
                            </CFQUERY>
                            <!--- had already been entered manually, so update QOH and ahole only --->
                            <CFIF q_checkFirst.RecordCount NEQ 0>fwertwert
                                <CFQUERY NAME="u_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
                                    UPDATE 
                                        tb_opaWOF
                                    SET 
                                        vc_ahole = '#URL.thisAhole#',

                                        in_QOH = CASE 
                                                    WHEN #FORM.name_QOH# = 777 THEN 
                                                        CASE 
                                                            WHEN b_moved = 1 THEN 777      -- was moved out: allow 777 to overwrite
                                                            ELSE in_QOH                    -- not moved: keep existing QOH
                                                        END
                                                    ELSE #FORM.name_QOH#                   -- real QOH: always overwrite
                                                END,

                                        dt_lineInserted = #CreateODBCDateTime(Now())#,
                                        b_moved = 0,
                                    -- in_qty = NULL
                                    
                                    in_qty = CASE 
                                                WHEN #FORM.name_QOH# = 777 THEN 
                                                    CASE 
                                                        WHEN b_moved = 1 THEN 777      -- was moved out: allow 777 to overwrite
                                                    END
                                                ELSE  NULL               -- empty it every time it's scanned
                                            END
                                    WHERE 
                                        vc_sku = '#this_sku#'
                                    AND 
                                        dt_tuesdayOrder = '#currentTuesday#'
                                </CFQUERY>
                            <!--- does NOT exist in this week's wof neither by sku nor upc so insert --->
                            <CFELSE>sdgf
                                <!--- get a value for min first --->
                                <CFQUERY NAME="q_min" DATASOURCE="#application.bhsOrderInfo1#" cachedwithin="#CreateTimeSpan(5, 0, 0, 0)#">
                                    SELECT 
                                        TOP 1 vc_min
                                    FROM 
                                        tb_opaWOF
                                    WHERE 
                                        vc_sku = '#this_sku#'
                                    AND 
                                        vc_min IS NOT NULL
                                    AND
                                        vc_min <> '0'
                                    AND
                                        vc_min <> ''
                                    ORDER BY dt_lineInserted DESC        
                                </CFQUERY>  
                                <CFIF q_min.RecordCount EQ 0><!--- 
                                    <CFSET this_vcMin = "N"> --->
                                    <CFSET this_vcMin = "">
                                <CFELSE>
                                    <CFSET this_vcMin = q_min.vc_min>
                                </CFIF>
                                <CFQUERY NAME="i_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
                                    -- remember, this is inserting after a scan
                                    INSERT INTO tb_opaWOF(            
                                        vc_sku,
                                        vc_desc,
                                        in_OM,
                                        sm_OMcost,

                                        ch_articleStatus,
                                        ch_lastPurchaseDate,

                                        sm_aceRetail,
                                        sm_eachCost,

                                        vc_ahole,
                                        vc_gtin,
                                        dt_lineInserted,
                                        dt_tuesdayOrder,

                                        in_QOH,
                                        in_qty,
                                        b_moved,
                                        vc_min
                                    )VALUES(
                                        '#this_sku#',
                                        '#this_desc#',
                                         #this_OM#,
                                         #this_OMcost#,

                                        '#this_articleStatus#',
                                        '#this_lastPurchaseDate#',

                                         #this_aceRetail#,--sm_level1 is coming in here
                                         #this_eachCost#, 

                                        '#URL.thisAhole#',
                                        '#FORM.hidden_upc#',               
                                        #CreateODBCDateTime(Now())#,
                                        '#currentTuesday#',

                                        #FORM.name_QOH#,
                                        CASE WHEN #FORM.name_QOH# = 777 THEN 777 END,
                                        0,
                                        '#this_vcMin#'
                                        )
                                </CFQUERY>                                
                            </CFIF>    
         ------------------------------------------------yes in this weeks WOF via UPC, so update qty and date and ahole only
    <CFELSE>
                            FIER
                            <CFQUERY NAME="u_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
                                UPDATE 
                                    tb_opaWOF
                                SET 
                                    vc_ahole = '#URL.thisAhole#',
                                    -- in_QOH = CASE 
                                    --             WHEN #FORM.name_QOH# = 777 THEN in_QOH   -- when trying to update existing with 777, keep existing QOH...
                                    --             ELSE #FORM.name_QOH#                     -- ...unless real QOH
                                    --         END,

                                    in_QOH = CASE 
                                                WHEN #FORM.name_QOH# = 777 THEN 
                                                    CASE 
                                                        WHEN b_moved = 1 THEN 777      -- was moved out: allow 777 to overwrite
                                                        ELSE in_QOH                    -- not moved: keep existing QOH
                                                    END
                                                ELSE #FORM.name_QOH#                   -- real QOH: always overwrite
                                            END,

                                    dt_lineInserted = #CreateODBCDateTime(Now())#,
                                    b_moved = 0,
                                    -- in_qty = NULL
                                    
                                    
                                    in_qty = CASE 
                                                WHEN #FORM.name_QOH# = 777 THEN 
                                                    CASE 
                                                        WHEN b_moved = 1 THEN 777      -- was moved out: allow 777 to overwrite
                                                    END
                                                ELSE  NULL               -- empty it every time it's scanned
                                            END
                                WHERE 
                                    vc_gtin = '#FORM.hidden_upc#'
                                AND 
                                    dt_tuesdayOrder = '#currentTuesday#'
                            </CFQUERY>
    </CFIF>
    <!--- since came here after scanning, send them back to scan another --->
    <CFLOCATION URL="#url6#">
</CFIF>
