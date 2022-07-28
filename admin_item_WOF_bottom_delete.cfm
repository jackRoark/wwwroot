<!--- ==========================================================================

Template:           admin_item_WOF_bottom.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               opa
Date:               2/22/2009
 

Notes: 

=========================================================================== --->
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
<!---
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF NOT IsDefined("SESSION.papLoggedIn")>
    <CFSET SESSION.papLoggedIn = false>
</CFIF>
<CFIF CGI.REMOTE_ADDR NEQ "71.229.98.160">
    <CFIF SESSION.papLoggedIn EQ false>
        <CFLOCATION url="admin_item_WOF_login.cfm" addtoken="no">
    </CFIF>
</CFIF> ---><!---
<CFDUMP VAR="#URL#"> --->

<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFPARAM NAME="insertQ" DEFAULT="no">
<CFPARAM NAME="alreadyInserted" DEFAULT="no">
<CFPARAM NAME="SESSION.desiredSorder" DEFAULT="dt_lineInserted DESC">
<CFPARAM NAME="SESSION.showWhatLines" DEFAULT="all">
<!---
<CFSET tuesdayOrder = "8/25/09"> ---><!---
this was supposed to be "1/4/11"!--update database
<CFSET tuesdayOrder = "1/4/10"> --->
<CFIF IsDefined("URL.thisTuesdayOrder")>
    <CFSET application.nextWeeksWOFdueDate = URL.thisTuesdayOrder>
</CFIF>
<CFSET tuesdayOrder = "#application.nextWeeksWOFdueDate#">

<CFIF IsDefined("URL.sortDateA")>
    <CFSET SESSION.desiredSorder = "dt_lineInserted ASC">
<CFELSEIF IsDefined("URL.sortDateD")>
    <CFSET SESSION.desiredSorder = "dt_lineInserted DESC">
<CFELSEIF IsDefined("URL.sortSKU")>
    <CFSET SESSION.desiredSorder = "vc_sku ASC">
<CFELSEIF IsDefined("URL.sortDesc")>
    <CFSET SESSION.desiredSorder = "vc_desc ASC">
<CFELSEIF IsDefined("URL.sortQOO")>
    <CFSET SESSION.desiredSorder = "in_qty ASC">
<CFELSEIF IsDefined("URL.sortEachCost")>
    <CFSET SESSION.desiredSorder = "sm_eachCost ASC">
<CFELSE>
    <!--- NO! or else it'll set this on each page load! ---><!--- 
    <CFSET SESSION.desiredSorder = "dt_lineInserted DESC"> --->
</CFIF>

<CFIF IsDefined("URL.showWhatLines")>
    <CFSET SESSION.showWhatLines = "#URL.showWhatLines#">
</CFIF>

<TITLE>WOF NEW</TITLE>
<STYLE>
    BODY{10 10 10 10;font-family:tahoma;font-size:11px}
    TABLE{border-collapse: collapse;}
    TD  {padding:4;font-family:tahoma;font-size:11px;xtext-align:center;
            border:1px solid gray}
    .TDmoney{padding:4;font-family:tahoma;font-size:11px;text-align:right}
    .textBox_small{font-size:11px;font-family:tahoma;text-align:right;
                            border-left:1px solid black;
                            border-top:1px solid black;
                            border-right:1px solid #cccccc;
                            border-bottom:1px solid #cccccc}.tooltip {
    position: relative;
    display: inline-block;
    border-bottom: 1px dotted black;
}

.tooltip .tooltiptext {
    visibility: hidden;
    width: 120px;
    background-color: black;
    color: #fff;
    text-align: center;
    border-radius: 6px;
    padding: 5px 0;

    /* Position the tooltip */
    position: absolute;
    z-index: 1;
}

.tooltip:hover .tooltiptext {
    visibility: visible;
}
</STYLE>
<script type = "text/javascript" src = "https://ajax.googleapis.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
<BODY>
<!--- when 'add' is attempted ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    
ADD      ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    
ADD      ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    --->
<CFIF IsDefined("FORM.hidden_sku_add")>        
    
    <CFQUERY NAME="q_checkFirst" DATASOURCE="#application.bhsOrderInfo1#" MAXROWS="1">
        SELECT TOP 1 *
        FROM tb_opaWOF
        WHERE vc_sku = '#Trim(FORM.hidden_sku_add)#'
        <!--- to get most recent addition --->
        ORDER BY dt_tuesdayOrder DESC
    </CFQUERY><!---
    <CFSET inserted = DateFormat(q_checkFirst.dt_lineInserted,"mm/dd/yy")>
    <CFSET daysAgo7 = DateFormat(DateAdd("D",-7 ,Now()),"mm/dd/yy")> --->
    <CFSET tuesday_thisWeek = DateFormat(tuesdayOrder,"mm/dd/yy")>
    <CFSET tuesday_database = DateFormat(q_checkFirst.dt_tuesdayOrder,"mm/dd/yy")>
    <!--- if does exist, and IS this tuesday order or is moved out, do NOT insert  --->
    <CFIF q_checkFirst.RecordCount GT 0 AND (tuesday_database EQ tuesday_thisWeek OR q_checkFirst.b_moved EQ 1)>
        <CFOUTPUT QUERY="q_checkFirst">
            <CFSET alreadyInserted = "yes">
            <CFSET moveItToTheTop = "#FORM.hidden_sku_add#">
            <DIV ID="pmBox" ALIGN="left" STYLE="color:black;padding:10;font-size:13px;font-weight:bold;background-color:yellow">
                #FORM.hidden_sku_add# was already inserted on #DateFormat(dt_lineInserted,"mm/dd/yy")# at #TimeFormat(dt_lineInserted,"H:MM:tt")#!<BR>
                <CFIF q_checkFirst.b_moved EQ 1>
                    It's in Moved Out items --> <A HREF="?showMovedOut##movedOut" style="font-color:white">show Moved Out items</A><BR>
                </CFIF>

                <!---
                <SPAN STYLE="color:black">Disply <A HREF="admin_item_WOF_bottom.cfm?moveItToTheTop=#FORM.hidden_sku_add#">#FORM.hidden_sku_add#</A> only.<BR>
                Disply  ---><A HREF="admin_item_WOF_bottom.cfm">go back</A></SPAN><BR></DIV>
                <BODY BGCOLOR="red">
        </CFOUTPUT>        <!---
        <CFEXIT> --->
    <!--- if does exist, but is NOT this tuesdayOrder, insert --->
    <CFELSEIF q_checkFirst.RecordCount GT 0<!---  AND tuesday_database NEQ tuesday_thisWeek **logically redundant** --->>
        <CFOUTPUT QUERY="q_checkFirst">
            <DIV ALIGN="left" STYLE="color:green;padding:10;font-size:13px;font-weight:bold"><!---
                this <cfdump var="#tuesday_thisWeek#"><br />
                data <cfdump var="#tuesday_database#"><br />
                <cfdump var="#DateDiff("d", tuesday_database,tuesday_thisWeek)#"><br /> --->1
                <CFIF DateDiff("d", tuesday_database,tuesday_thisWeek) EQ 7>
                    <SPAN STYLE="color:red;font-size:24px;">ORDERED LAST WEEK!</SPAN><br />
                </CFIF>
                #FORM.hidden_sku_add# was found in a previous order:<BR>
                #DateFormat(dt_tuesdayOrder,"mm/dd/yy")#<br />
                <Span style=font-size:9px;font-weight:normal>(#DateFormat(dt_lineInserted,"mm/dd/yy")# #TimeFormat(dt_lineInserted,"H:MM:ss:tt")#)</Span><BR>
                It was inserted below.</DIV>
        </CFOUTPUT>
        <CFSET insertQ = "yes">
    <!--- if does NOT exist, insert --->
    <CFELSE>
        <CFSET insertQ = "yes">
    </CFIF>
    <CFIF insertQ EQ "yes">
        <CFQUERY NAME="i_opaWOF" DATASOURCE="#application.bhsOrderInfo1#">
            INSERT INTO tb_opaWOF(
                 vc_sku,
                 in_qty,
                 vc_desc,
                 dt_lineInserted,
                 dt_tuesdayOrder,
                 in_OM,
                 sm_OMcost
                )VALUES(
                 '#FORM.hidden_sku_add#',
                 #FORM.text_qty#,
                 '#FORM.hidden_desc_add#',
                 #CreateODBCDateTime(Now())#,
                 '#tuesdayOrder#',
                 #FORM.hidden_OM_add#,
                 #FORM.hidden_OMcost_add#
                )
        </CFQUERY>
    </CFIF>
</CFIF>


<!--- 
other action-----other action-----other action-----other action-----other action-----other action-----other action-----other action 
other action-----other action-----other action-----other action-----other action-----other action-----other action-----other action  --->

<!--- when "X" is clicked to delete--->
<CFIF IsDefined("delete")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        DELETE
        FROM tb_opaWOF
        WHERE pk_orderLineID = #URL.delete#
    </CFQUERY>
</CFIF>

<!--- when "M" is clicked to moveOUt--->
<CFIF IsDefined("moveOut")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET b_moved = 1
        WHERE pk_orderLineID = #URL.moveOut#
    </CFQUERY><!---
    <CFLOCATION URL="admin_item_WOF_bottom.cfm##movedOut" ADDTOKEN="No"> --->
</CFIF>
<!--- when "U" is clicked to moveBackUp --->
<CFIF IsDefined("moveBackUp")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET
            b_moved         = 0,
            dt_lineInserted = #CreateODBCDateTime(Now())#,
            dt_tuesdayOrder = '#tuesdayOrder#'
        WHERE pk_orderLineID = #URL.moveBackUp#
    </CFQUERY>
</CFIF>

<!--- when quantity is changed --->
<CFIF IsDefined("FORM.text_qtyNew")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET in_qty = #FORM.text_qtyNew#
        WHERE pk_orderLineID = #FORM.hidden_pk#
    </CFQUERY>
    <CFLOCATION URL="admin_item_WOF_bottom.cfm?##currentOrder#FORM.hidden_position#" ADDTOKEN="No">
</CFIF>

<!--- when opaRetail & min is changed --->
<CFIF IsDefined("FORM.text_opaRetail")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET vc_opaRetail = '#FORM.text_opaRetail#',
            vc_min       = '#FORM.text_min#'
        WHERE pk_orderLineID = #FORM.hidden_pk#
    </CFQUERY>
    <CFLOCATION URL="admin_item_WOF_bottom.cfm?##currentOrder#FORM.hidden_position#" ADDTOKEN="No">
</CFIF>

<!--- default: display this week's order*********************************** --->
<!---
<CFQUERY NAME="q_tuesdays" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT dt_tuesdayOrder
    FROM tb_opaWOF
    ORDER BY dt_tuesdayOrder
</CFQUERY>
if today is greater that the max dt_tuesdayOrder, add next tuesday to select list
<CFSET tuesdayOrder = DateFormat(DateAdd("D",7,q_tuesdays.dt_tuesdayOrder),"mm/dd/yy")>
<CFIF IsDefined("URL.thisTuesdayOrder")>
    <CFSET tuesdayOrder = "#FORM.hidden_tuesdayOrder#">
<CFELSE><!---
    if today is not tues.. --->
    <CFSET tuesdayOrder = "3/31/09">
</CFIF> ---><!--- 
DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    
DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    
DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY    DEFAULT QUERY     --->
<CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_opaWOF
    WHERE dt_tuesdayOrder = '#tuesdayOrder#'
    AND (b_moved <> 1 OR b_moved IS NULL)
    <!--- where view a SKU that was already inserted --->
    <CFIF IsDefined("URL.moveItToTheTop") OR alreadyInserted IS "yes">
        AND vc_sku = '#moveItToTheTop#'
    </CFIF>
    -- ace items only
    AND vc_sku IS NOT NULL
    --omit old upcs
    AND vc_sku <> 0
    --AND vc_desc IS NOT NULL

    -- only ones needing boss's input
    <CFIF SESSION.showWhatLines EQ "qtyNull">
         AND in_qty IS NULL
    </CFIF>
    <CFIF SESSION.showWhatLines EQ "opaRetailNull">
        AND vc_opaRetail IS NULL
    </CFIF>
     
    ORDER BY #SESSION.desiredSorder#
</CFQUERY>
<!--- default: display this week's order MOVED OUT----------------------------->
<CFIF IsDefined("URL.showMovedOut")>
	<CFQUERY NAME="q_WOF_movedOut" DATASOURCE="#application.bhsOrderInfo1#">
	    SELECT *
	    FROM tb_opaWOF<!---
	    WHERE dt_tuesdayOrder = '#tuesdayOrder#' --->
	    WHERE 1 = 1
	    AND b_moved = 1
	    <!--- where view a SKU that was already inserted --->
	    <CFIF IsDefined("URL.moveItToTheTop") OR alreadyInserted IS "yes">
	        AND vc_sku = '#moveItToTheTop#'
	    </CFIF>
	    ORDER BY #SESSION.desiredSorder#
	</CFQUERY>
</CFIF>
<!--- <CFQUERY NAME="q_WOF_math" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(in_qty / in_om * sm_OMcost) AS orderTotal
    FROM tb_opaWOF
    WHERE dt_tuesdayOrder = '#tuesdayOrder#'
    AND (b_moved <> 1 OR b_moved IS NULL)
</CFQUERY>
<CFQUERY NAME="q_WOF_math_movedOut" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(in_qty / in_om * sm_OMcost) AS orderTotal
    FROM tb_opaWOF<!---
    WHERE dt_tuesdayOrder = '#tuesdayOrder#' --->
    WHERE 1 = 1
    AND b_moved= 1
</CFQUERY>
<CFIF q_WOF_math.orderTotal EQ "">
    <CFSET orderTotal = 0>
<CFELSE>
    <CFSET orderTotal = q_WOF_math.orderTotal>
</CFIF>
<CFIF q_WOF_math_movedOut.orderTotal EQ "">
    <CFSET orderTotal_movedOut = 0>
<CFELSE>
    <CFSET orderTotal_movedOut = q_WOF_math_movedOut.orderTotal>
</CFIF>
<CFSCRIPT>
    orderSubTotal   = orderTotal;
    stockReserve  = 0;
    quikrete        = 0;
    aljoma          = 0;
    danco           = 0;
    primeSource     = 0;
    bluelinx        = 0;
    lastWeekOverage = 0;
    other           = stockReserve + quikrete + aljoma + danco + primeSource + bluelinx + lastWeekOverage;
    orderTotal      = orderSubTotal + other;
</CFSCRIPT> --->

<!--- dates table---------------------------------------------------------- --->
<CFQUERY NAME="q_tuesdays" DATASOURCE="#application.bhsOrderInfo1#" CACHEDWITHIN="#CreateTimeSpan(1,0,0,0)#">
    SELECT DISTINCT dt_tuesdayOrder
    FROM tb_opaWOF
    ORDER BY dt_tuesdayOrder DESC
</CFQUERY>
<CFQUERY NAME="q_lastTuesday" dbtype="query">
    SELECT MAX(dt_tuesdayOrder) AS dt_tuesdayOrder
    FROM q_tuesdays
</CFQUERY>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="560" BGCOLOR="White">
    <TR>
        <TD <!--- STYLE="color:charcoal;font-weight:bold;padding-right:20;font-size:13px;" --->>

            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                <TR>
                    <TD ALIGN=right style="padding:2">
                        <CFOUTPUT>
                        Today is #DateFormat(Now(),'dddd')#,</TD>
                    <TD style="padding:2;padding-left:7">
                        #DateFormat(now(),"mm/dd/yy")#</TD>
                </TR>
                <TR>
                    <TD ALIGN=right nowrap style="padding:2;padding-bottom:1">
                        Next order due on Tuesday,</TD>
                    <TD style="padding:2;padding-left:7;padding-bottom:1">
                        <CFSET today = DateAdd("d",0,Now())>
                        <CFSET today = "10/12/16">
                        <CFSET diff = DayOfWeek(DateAdd("d",-3,today))>
                        <CFIF diff LT 0>
                            <CFSET adder = 7 + diff>
                        <CFELSE>
                            <CFSET adder = 7 - diff>
                        </CFIF>
                        <CFSET nextTuesday = DateFormat((DateAdd("d",adder,today)),"mm/dd/yy")>
                        #DateFormat(nextTuesday,"mm/dd/yy")#
                        </CFOUTPUT></TD>
                  <TR>
                      <TD ALIGN=right style="padding:2">
                        Displaying order due on:</TD>
                      <TD style="padding:0;padding-left:2"><!---
                        <Span style="position:absolute;left:146px;top:37px"><IMG src=/images/WOFcover.gif></Span> --->
                        <SELECT NAME="select_tuesdays" STYLE="font-family:tahoma;font-size:11px;border:0px solid white;background-color:yellow"
                                   ONCHANGE="location.href='?thisTuesdayOrder=' + this.options[this.selectedIndex].value;this.disable = true">

                            <!---and this one not yet--->
                            <CFOUTPUT QUERY="q_lastTuesday">
                                <CFSET tuesdayOrder_new = DateFormat(DateAdd("D",7,dt_tuesdayOrder),"mm/dd/yy")>
                                <OPTION VALUE="#tuesdayOrder_new#"<CFIF tuesdayOrder_new IS tuesdayOrder>SELECTED</CFIF> STYLE="color:gray">#tuesdayOrder_new#</OPTION>
                            </CFOUTPUT>
                            <!---these are in db--->
                            <CFOUTPUT QUERY="q_tuesdays">
                                <OPTION STYLE="border:solid 1px white" VALUE="#DateFormat(dt_tuesdayOrder,"mm/dd/yy")#"<CFIF dt_tuesdayOrder IS tuesdayOrder> SELECTED</CFIF>>#DateFormat(dt_tuesdayOrder,"mm/dd/yy")#</OPTION>
                            </CFOUTPUT>
                        </SELECT></TD>
                      </TR>
                  </TABLE></TD>
        <CFOUTPUT>
        <TD nowrap>
            <CFIF NOT IsDefined("URL.other")><!--- 
                #DollarFormat(orderSubTotal)# + <A HREF="?other" TITLE="&quot;Other&quot;">#cleanFormat(other)#</A>  =  ---><!--- <B>#DollarFormat(orderTotal)#</B> ---><!--- 
                <DIV align=center>(max: $?)</DIV> --->
            </CFIF></TD>
        <TD WIDTH="1%" NOWRAP><!--- 
            go down to: <A HREF="##movedOut">Moved Out</A>, <A HREF="##_print">Print</A><br />
            <A HREF="admin_item_WOF_frameset.cfm" target="_top">show admin</A>&nbsp;&nbsp;&nbsp;<a href="http://www.buyhardwaresupplies.com/admin_item_WOF_bottom.cfm" target="_top">show list only</a> --->
            only show lines that need:&nbsp;
            <A HREF="?showWhatLines=qtyNull">QOO</A>&nbsp;&nbsp;
            <A HREF="?showWhatLines=opaRetailNull">opa retail</A><BR>
            <A HREF="?showWhatLines=all">show all lines</A><BR>
            <SPAN style="color:gray">
                current sort: <CFOUTPUT>#SESSION.desiredSorder#</CFOUTPUT><BR>
                show what lines: <CFOUTPUT>#SESSION.showWhatLines#</CFOUTPUT><BR>
            </SPAN>         
        </TD>
        </CFOUTPUT>
    </TR>
</TABLE>
<!--- dates table end------------------------------------------------------ --->

<CFOUTPUT>
    <CFIF IsDefined("URL.other")>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
            <TR>
                <TD COLSPAN="2"><B>"other"</B></TD>
            </TR>
            <TR>
                <TD STYLE="color:blue">orderSubTotal</TD>
                <TD CLASS="TDmoney" STYLE="color:blue">#cleanFormat(orderSubTotal)#</TD>
            <TR>
                <TD>stock reserve</TD>
                <TD CLASS="TDmoney">#cleanFormat(stockReserve)#</TD>
            </TR>
            <TR>
                <TD>quikrete</TD>
                <TD CLASS="TDmoney">#cleanFormat(quikrete)#</TD>
            </TR>
            <TR>
                <TD>aljoma</TD>
                <TD CLASS="TDmoney">#cleanFormat(aljoma)#</TD>
            </TR>
            <TR>
                <TD>danco</TD>
                <TD CLASS="TDmoney">#cleanFormat(danco)#</TD>
            </TR>
            <TR>
                <TD>primeSource</TD>
                <TD CLASS="TDmoney">#cleanFormat(primeSource)#</TD>
            </TR>
            <TR>
                <TD>bluelinx</TD>
                <TD CLASS="TDmoney">#cleanFormat(bluelinx)#</TD>
            </TR>
            <TR>
                <TD>last Week's Overage</TD>
                <TD CLASS="TDmoney">#cleanFormat(lastWeekOverage)#</TD>
            </TR>
            <TR>
                <TD STYLE="color:blue">orderTotal</TD>
                <TD CLASS="TDmoney" STYLE="color:blue">#cleanFormat(orderTotal)#</TD>
            </TR>
        </TABLE>
        <A HREF="admin_item_WOF_bottom.cfm?" STYLE="font-weight:normal;font-size:11px">(hide "other")</A>
        <BR><BR><BR><BR>
    </CFIF>
</CFOUTPUT>
<!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
table   table   table   table   table   table   table   table   table   table   table   table   
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->
<BR>
<DIV ID="id_iframe_printCurrent">
<TABLE CELLPADDING="0" CELLSPACING="0" ID="id_table_main">
<TR>
    <TD><A HREF="?sortSKU">sku</A></TD>
    <TD>min</TD>
    <TD TITLE="Quantity On Hand">QOH</TD>
    <TD>om</TD>
    <TD TITLE="Quantity On Order"><A HREF="?sortQOO">QOO</A></TD>
    <TD><A HREF="?sortDesc">desc</A></TD>
    <TD ALIGN="center">
        date<BR>inserted<BR>
        <A HREF="?sortDateA">asc</A>
        <A HREF="admin_item_WOF_bottom.cfm?sortDateD">desc</A></TD>
    <TD>opa<BR>retail</TD>
    <TD>min</TD>
    <TD>ace<BR>retail</TD>
    <TD><A HREF="?sortEachCost">each cost</A></TD>
    <TD>OM cost</TD>
    <TD>total cost</TD>
    <TD NOWRAP><!--- <SPAN STYLE="color:red">delete</SPAN>/<BR><SPAN STYLE="color:orange"><U>M</U></SPAN>ove out ---></TD>
    <TD>ahole</TD>
    <TD ALIGN="center">line<BR>#</TD><!--- 
    <TD>canceled?</TD> --->
</TR>
<CFLOOP QUERY="q_WOF"><!--- 
    <CFQUERY NAME="q_detail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1,0,0,0)#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#vc_sku#'
    </CFQUERY> --->

    <!--- if min doesn't exist yet for this week's entry, get it from most current historical entry --->
    <CFIF Trim(vc_min) EQ "">
        <CFQUERY NAME="q_min" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT TOP 1 vc_min
            FROM tb_opaWOF
            WHERE vc_sku = '#vc_sku#'
            AND vc_min IS NOT NULL
            ORDER BY dt_lineInserted DESC        
        </CFQUERY>
        <CFSET this_vcMin = q_min.vc_min>
    <cfelse>
        <CFSET this_vcMin = vc_min>
    </CFIF>    

    <!--- 
    <CFSET total_line = in_qty / in_OM * sm_OMcost> --->
    <CFSET total_line = 0>
    <CFSET thisTabIndex_opaRetail = "100" & CurrentRow & "1">
    <CFSET thisTabIndex_min       = "100" & CurrentRow & "2">
    <CFSET thisTabIndex_sku       = CurrentRow & "1">
    <CFSET thisTabIndex_QOO       = CurrentRow & "2">

    <CFOUTPUT>
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
            <!--- SKU ----------------------------- --->
            <TD ID="id_sku#CurrentRow#"><A HREF="admin_item_WOF_top.cfm?lookup=#vc_sku#" TARGET="frame_top" STYLE="color:black" 
            Xtabindex="#thisTabIndex_sku#">#vc_sku#</A></TD>

            <!--- min ---------------------------- --->
            <TD align=center>#this_vcMin#</TD>
            <!--- QOH ---------------------------- --->
            <TD align=center>#in_QOH#</TD>

            <!--- OM ---------------------------- --->            
            <TD STYLE="color:gray" align=center>#in_OM#</TD>



            <!--- QOO ---------------------------- --->
            <xFORM>
            <TD ID="id_cellWithTextbox">
                <INPUT TYPE="Text" NAME="text_qtyNew" VALUE="#in_qty#" CLASS="textBox_small" 
                STYLE="width:28"
                TABINDEX="#thisTabIndex_QOO#"
                ID="id_QOO#currentRow#">
            </TD>
                <INPUT TYPE="Hidden" NAME="hidden_pk" VALUE="#pk_orderLineID#">
                <INPUT TYPE="Hidden" NAME="hidden_position" VALUE="#CurrentRow#">
            </xFORM>
            <SCRIPT>
                $( "##id_QOO#CurrentRow#" ).focus(function() {
                    $("##id_QOO#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    $("##id_sku#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    $(window.parent.frames["frame_top"].document.location).attr("href","admin_item_WOF_top.cfm?lookup=#vc_sku#");
                });
                $( "##id_QOO#CurrentRow#" ).blur(function() {
                    var thisQOO = $("##id_QOO#CurrentRow#").val();
                    var thisPk  = $("##id_hidden_pk#CurrentRow#").val();
                    //how do I do this without the "stage"?
                    $("##stage#CurrentRow#").load('admin_WOF_ajax_insertUpdate.cfm', {
                        "json_QOO":thisQOO,
                        "json_pk":thisPk
                    } );
                    
                    $("##id_QOO#CurrentRow#").css({"border":"1px solid green", "background-color":"lightgreen"});
                    $("##id_sku#CurrentRow#").css({"border":"1px solid green", "background-color":"lightgreen"});
                });
            </SCRIPT>



            <!--- desc ----------------------------- --->
            <TD STYLE="white-space: nowrap;">#vc_desc#</TD>

            <!--- date inserted ----------------------------- --->
            <TD STYLE="text-align:center;font-size:10px;color:gray;white-space: nowrap;">
                #DateFormat(dt_lineInserted,"m/d")#
                #TimeFormat(dt_lineInserted,"h:MMt")#</SPAN></TD>




            <!--- opaRetail ---------------------------- --->
            <xFORM>
            <TD>
                <INPUT TYPE="Text" VALUE="#vc_opaRetail#" CLASS="textBox_small" 
                STYLE="width:70"
                MAXLENGTH="12"
                TABINDEX="#thisTabIndex_opaRetail#"
                ID="id_opaRetail#CurrentRow#">
            </TD>
            <!--- min ---------------------------- --->
             <TD>
                <INPUT TYPE="Text" VALUE="#vc_min#" CLASS="textBox_small" 
                STYLE="width:18;text-align:center"                 
                MAXLENGTH="2"
                TABINDEX="#thisTabIndex_min#"
                ID="id_min#CurrentRow#">
            </TD>
                <INPUT TYPE="Hidden" NAME="hidden_pk" VALUE="#pk_orderLineID#"
                ID="id_hidden_pk#CurrentRow#">                
                <INPUT TYPE="Hidden" NAME="hidden_position" VALUE="#CurrentRow#">
            </xFORM>
            <!--- ace retail ----------------------------- --->
            <TD CLASS="TDmoney"><SPAN ID="id_aceRetail#CurrentRow#">#cleanFormat(sm_aceRetail)#</SPAN><DIV ID=stage#CurrentRow# style="position:absolute;left:-1000px"></SPAN></TD>
           
            <!--- send to admin_WOF_ajax_insertUpdate.cfm$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$ --->
            <SCRIPT>
                $( "##id_opaRetail#CurrentRow#" ).focus(function() {
                    $("##id_opaRetail#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    $("##id_min#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    var thisAceRetail =  $("##id_aceRetail#CurrentRow#").html();
                    //alert(thisAceRetail);
                    //id_opaRetail#CurrentRow#.val() = thisAceRetail;
                    $("##id_opaRetail#CurrentRow#").val(thisAceRetail)  ;
                    $("##id_opaRetail#CurrentRow#").select(); //has to go before focus
                    $(window.parent.frames["frame_top"].document.location).attr("href","admin_item_WOF_top.cfm?lookup=#vc_sku#");
                });
                $( "##id_min#CurrentRow#" ).focus(function() {
                    $("##id_min#CurrentRow#").select();
                });
                $( "##id_min#CurrentRow#" ).blur(function() {
                    var thisOpaRetail = $("##id_opaRetail#CurrentRow#").val();
                    var thisMin       = $("##id_min#CurrentRow#").val();
                    var thisPk        = $("##id_hidden_pk#CurrentRow#").val();
                    //how do I do this without the "stage"?
                    $("##stage#CurrentRow#").load('admin_WOF_ajax_insertUpdate.cfm', {
                        "json_opaRetail":thisOpaRetail,
                        "json_min":thisMin,
                        "json_pk":thisPk
                    } );
                    
                    $("##id_opaRetail#CurrentRow#").css({"border":"1px solid green", "background-color":"lightgreen"});
                    $("##id_min#CurrentRow#").css({"border":"1px solid green", "background-color":"lightgreen"});
                });
            </SCRIPT>

            <!--- make aceRetail the opaRetail ````````````````````````````````````````````````````````````` --->
            <SCRIPT>
                $("##id_aceRetail#CurrentRow#").click(function () {
                    var thisAceRetail =  $(this).html();
                    //alert(thisAceRetail);
                    //id_opaRetail#CurrentRow#.val() = thisAceRetail;
                    $("##id_opaRetail#CurrentRow#").val(thisAceRetail)  ;
                    $("##id_opaRetail#CurrentRow#").css({"border":"1px solid green", "background-color":"lightgreen"});
                    $("##id_min#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    $("##id_min#CurrentRow#").select(); //has to go before focus
                    $("##id_min#CurrentRow#").focus();
                });
            </SCRIPT>

            <!--- make past orders read-only ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->
            <CFIF IsDefined("thisOrderIsPast")>
                $()
            </CFIF>    
           


            <!--- eachCost ----------------------------- --->
            <TD CLASS="TDmoney">#cleanFormat(sm_eachCost)#</TD>

            <!--- OMcost ----------------------------- --->
            <TD CLASS="TDmoney">#cleanFormat(sm_OMcost)#</TD> 

            <!--- total cost ----------------------------- --->
            <TD CLASS="TDmoney">#cleanFormat(total_line)#</TD>

            <!--- delete/move ----------------------------- --->
            <TD ALIGN="center"><!--- 
                <A NAME="currentOrder#CurrentRow#">
                <A HREF="?delete=#pk_orderLineID###currentOrder#CurrentRow#" STYLE="font-weight:bold;color:red" 
                TITLE="Delete from database.">X</A>&nbsp; --->

                <!--- keeped deletes for now, to go back and fix bad SKUs, like 1501949 --->
                <A HREF="?moveOut=#pk_orderLineID###currentOrder#CurrentRow#" STYLE="font-weight:bold;color:orange" 
                TITLE="Move out of this week's order, but don't delete from database" ID="id_M">M</A></TD>

            <!--- ahole ----------------------------- --->
            <TD>#vc_ahole#</TD>

            <!--- line # ----------------------------- --->
            <TD ALIGN="center">#CurrentRow#</TD><!--- 
            <TD><CFIF ch_articleStatus NEQ "A" AND ch_articleStatus NEQ "A">#ch_articleStatus#</CFIF></TD> --->
        </TR>
    </CFOUTPUT>

</CFLOOP>
</TABLE>
</DIV><!--- 
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~moved out~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ --->
<BR><BR><BR><A NAME="movedOut">
<DIV ID="id_iframe_printMoved">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" BGCOLOR="Silver">
<TR><TD COLSPAN="9">


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="510" BGCOLOR="silver">
    <TR>
        <TD STYLE="color:charcoal;font-weight:bold;font-size:13px;">
            Moved Out</TD>
        <TD><!--- 
            <CFIF NOT IsDefined("URL.other")>
                <B STYLE="color:gray"><CFOUTPUT>#DollarFormat(orderTotal_movedOut)#</CFOUTPUT>  </B>
            </CFIF> ---></TD>
        <TD ALIGN="right" NOWRAP>
            go up to <A HREF="#top">Current Order</A></TD>
    </TR>
</TABLE>

</TD></TR>
<TR><!---
    <TD>update<BR>retail</TD> --->
    <TD>qty</TD>
    <TD>om</TD>
    <TD><A HREF="?sortSKU#movedOut">sku</A></TD>
    <TD>desc</TD>
    <TD ALIGN="center">
        date<BR>inserted<BR>
        <A HREF="?sortDateA#movedOut">asc</A>
        <A HREF="admin_item_WOF_bottom.cfm?sortDateD#movedOut">desc</A></TD>
    <TD>OM cost</TD>
    <TD>total cost</TD>
    <TD NOWRAP ONMOUSEOVER="this.title='Delete or move back up to this week\'s order.'"><SPAN STYLE="color:red">delete</SPAN>/<BR>move <SPAN STYLE="color:green"><U>U</U></SPAN>p</TD>
    <TD ALIGN="center">line<BR>#</TD>
</TR>
<CFIF IsDefined("URL.showMovedOut")>
<CFLOOP QUERY="q_WOF_movedOut">
    <CFQUERY NAME="q_detail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1,0,0,0)#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#vc_sku#'
    </CFQUERY><!--- 
    <CFSET total_line = in_qty / in_OM * sm_OMcost> --->
    <CFSET total_line = 1>
    <CFOUTPUT>
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'silver'">   <!---
        <FORM>
            <TD><INPUT TYPE="Text" VALUE="" CLASS="textBox_small" STYLE="width:32" ONCLICK="this.select()"></TD></FORM>   --->

        <FORM METHOD="post">
            <TD>
                <INPUT TYPE="Text" NAME="text_qtyNew" VALUE="#in_qty#" CLASS="textBox_small" STYLE="width:28" ONCLICK="this.select();this.style.border='2px solid red'">
                <INPUT TYPE="Hidden" NAME="hidden_qtyNew" VALUE="#pk_orderLineID#">
            </TD></FORM>

            <TD STYLE="color:gray">#in_OM#</TD>
            <TD><A HREF="admin_item_WOF_top.cfm?lookup=#vc_sku#" TARGET="frame_top" STYLE="color:black">#vc_sku#</A></TD>
            <TD>#vc_desc#</TD>
            <TD STYLE="text-align:center;font-size:10px;color:gray">#DateFormat(dt_lineInserted,"m/d/yy")#<BR>#TimeFormat(dt_lineInserted,"h:MMt")#</SPAN></TD>
            <TD CLASS="TDmoney">#cleanFormat(sm_OMcost)#</TD>
            <TD CLASS="TDmoney">#cleanFormat(total_line)#</TD>
            <TD ALIGN="center">
                <A NAME="movedOut#CurrentRow#">
                <A HREF="?delete=#pk_orderLineID###movedOut#CurrentRow#" STYLE="font-weight:bold;color:red" TITLE="Delete from database.">X</A>&nbsp;
                <A HREF="?moveBackUp=#pk_orderLineID###movedOut#CurrentRow#" STYLE="font-weight:bold;color:green" TITLE="Move back up to this weeks order.">U</A></TD>
            <TD>#CurrentRow#</TD>
        </TR>
    </CFOUTPUT>

</CFLOOP>
<CFELSE>
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'silver'">
            <TD colspan=15 align=center>
                <A HREF="?showMovedOut#movedOut"><br /><B>show Moved Out items</B><br />&nbsp;</A></TD>
        </TR>
</CFIF>
</TABLE>
</DIV>
<BR>
go to top of: <A HREF="<!--- admin_item_WOF_bottom.cfm --->#top">Current Order</A>&nbsp; <A HREF="<!--- admin_item_WOF_bottom.cfm --->#movedOut">Moved Out</A><BR><BR>

<A NAME="_print">
<B>Printing:</B><BR>
1.) Hide the table you don't want to print:<BR>
&nbsp; Current Order
&nbsp; &nbsp; <A HREF="#" ONCLICK="javascript:document.getElementById('id_iframe_printCurrent').style.display = 'none';">Hide</A>
&nbsp; &nbsp; <A HREF="#" ONCLICK="javascript:document.getElementById('id_iframe_printCurrent').style.display = 'inline';">Show</A> <BR>
&nbsp; Moved Out
&nbsp; &nbsp; <A HREF="#" ONCLICK="javascript:document.getElementById('id_iframe_printMoved').style.display = 'none';">Hide</A>
&nbsp; &nbsp; <A HREF="#" ONCLICK="javascript:document.getElementById('id_iframe_printMoved').style.display = 'inline';">Show</A> <BR>

&nbsp; display <A HREF="admin_item_WOF_bottom.cfm">everything</A><BR><BR>



2.) Click here to
<a href="http://www.buyhardwaresupplies.com/admin_item_WOF_bottom.cfm" target="_top">show list only</a> before printing.
<BR><BR>

                <A HREF="admin_item_WOF_frameset.cfm" target="_top">show admin</A> again<BR>
</BODY>


<SCRIPT>
    // $('#id_table_main'                                       ).click(function () {
    //    alert("YO! You can't edit a past order!");
    // });
    //$('input[type="text"], input[type="checkbox"], select').prop("disabled", true);
    //$('input[type="text"]'                                ).prop("readonly", true);
    //$("A").click(function() { return false; });
      $('input[type="text"]').prop("disabled", true);
    $('#id_M','#id_cellWithTextbox').click(function(){ 
        alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
        return false; 
    });
// $('input[type="text"]').click(function () {
//         alert("asdas");};
</SCRIPT>