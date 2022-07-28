<!--- ==========================================================================

Template:           admin_item_WOF_bottom.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               opa
Date:               2/22/2009

Description:

Notes:

=========================================================================== --->


<CFINCLUDE TEMPLATE="notPublic.inc"> <!---
<CFDUMP VAR="#URL#"> --->
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFPARAM NAME="insertQ" DEFAULT="no">
<CFPARAM NAME="alreadyInserted" DEFAULT="no">
<!---
<CFSET tuesdayOrder = "8/25/09"> ---><!---
this was supposed to be "1/4/11"!--update database
<CFSET tuesdayOrder = "1/4/10"> --->
<CFIF IsDefined("URL.thisTuesdayOrder")>
    <CFSET application.nextWeeksWOFdueDate = URL.thisTuesdayOrder>
</CFIF>
<CFSET tuesdayOrder = "#application.nextWeeksWOFdueDate#">

    <CFIF NOT IsDefined("SESSION.desiredSorder")>
        <CFSET SESSION.desiredSorder = "dt_lineInserted DESC">
    </CFIF>
    <CFIF IsDefined("sortDateA")>
        <CFSET SESSION.desiredSorder = "dt_lineInserted ASC">
    <CFELSEIF IsDefined("sortDateD")>
        <CFSET SESSION.desiredSorder = "dt_lineInserted DESC">
    <CFELSEIF IsDefined("sortSKU")>
        <CFSET SESSION.desiredSorder = "vc_sku ASC">
    </CFIF>
<TITLE>WOF NEW</TITLE>
<STYLE>
    BODY{10 10 10 10;font-family:tahoma;font-size:11px}
    TD      {padding:4;font-family:tahoma;font-size:11px;xtext-align:center}
    .TDmoney{padding:4;font-family:tahoma;font-size:11px;text-align:right}
    .textBox_small{font-size:10px;font-family:tahoma;text-align:right;
                            border-left:1px solid black;
                            border-top:1px solid black;
                            border-right:1px solid #cccccc;
                            border-bottom:1px solid #cccccc}
</STYLE>
<SCRIPT>

function print(whichOne){
    if(whichOne ==  "current"){

        document.getElementById("id_iframe_printMoved").style.display = 'none';
    }else{
        document.getElementById("id_iframe_printCurrent").style.display = 'none';
        //document.getElementById("id_iframe_printMoved").focus();
        //document.getElementById("id_iframe_printMoved").print();
    }
    //window.print();
}
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="printThisPage.js"></SCRIPT>
<BODY>

<!--- when 'add' is attempted --->
<CFIF IsDefined("FORM.hidden_sku_add")>
    <CFQUERY NAME="q_checkFirst" DATASOURCE="#application.bhsOrderInfo1#" MAXROWS="1">
        SELECT *
        FROM tb_opaWOF
        WHERE vc_sku = '#Trim(FORM.hidden_sku_add)#'
        <!--- to get most recent addition --->
        ORDER BY dt_lineInserted DESC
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
            <DIV ID="pmBox" ALIGN="center" STYLE="color:white;padding:10;font-size:13px;font-weight:bold">
                #FORM.hidden_sku_add# was already inserted on #DateFormat(dt_lineInserted,"mm/dd/yy")# at #TimeFormat(dt_lineInserted,"H:MM:tt")#!<BR><!---
                <SPAN STYLE="color:black">Disply <A HREF="admin_item_WOF_bottom.cfm?moveItToTheTop=#FORM.hidden_sku_add#">#FORM.hidden_sku_add#</A> only.<BR>
                Disply  ---><A HREF="admin_item_WOF_bottom.cfm">go back</A></SPAN><BR></DIV>
                <BODY BGCOLOR="red">
        </CFOUTPUT>        <!---
        <CFEXIT> --->
    <!--- if does exist, but is NOT this tuesdayOrder, insert --->
    <CFELSEIF q_checkFirst.RecordCount GT 0<!---  AND tuesday_database NEQ tuesday_thisWeek **logically redundant** --->>
        <CFOUTPUT QUERY="q_checkFirst">
            <DIV ALIGN="center" STYLE="color:green;padding:10;font-size:13px;font-weight:bold">
                #FORM.hidden_sku_add# was found in a previous order:<BR>
                #DateFormat(dt_lineInserted,"mm/dd/yy")# #TimeFormat(dt_lineInserted,"H:MM:ss:tt")#<BR>It was inserted below.</DIV>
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
        WHERE pk_orderLineID = #FORM.hidden_qtyNew#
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
</CFIF> --->
<CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_opaWOF
    WHERE dt_tuesdayOrder = '#tuesdayOrder#'
    AND (b_moved <> 1 OR b_moved IS NULL)
    <!--- where view a SKU that was already inserted --->
    <CFIF IsDefined("URL.moveItToTheTop") OR alreadyInserted IS "yes">
        AND vc_sku = '#moveItToTheTop#'
    </CFIF>
    ORDER BY #SESSION.desiredSorder#
</CFQUERY>
<!--- default: display this week's order MOVED OUT--->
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

<CFQUERY NAME="q_WOF_math" DATASOURCE="#application.bhsOrderInfo1#">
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
</CFSCRIPT>

<CFQUERY NAME="q_tuesdays" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT dt_tuesdayOrder
    FROM tb_opaWOF
    ORDER BY dt_tuesdayOrder DESC
</CFQUERY>
<CFQUERY NAME="q_tuesdayNew" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT DISTINCT TOP 1 dt_tuesdayOrder
    FROM tb_opaWOF
    ORDER BY dt_tuesdayOrder DESC
</CFQUERY>

    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="560" BGCOLOR="White">
        <TR>
            <TD <!--- STYLE="color:charcoal;font-weight:bold;padding-right:20;font-size:13px --->;">
                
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
                          <TD style="padding:0;padding-left:2">
                            <Span style="position:absolute;left:156px;top:52px"><IMG src=/images/WOFcover.gif></Span>
                            <SELECT NAME="select_tuesdays" STYLE="font-family:tahoma;font-size:11px;border:0px solid white;background-color:yellow" 
                                       ONCHANGE="location.href='?thisTuesdayOrder=' + this.options[this.selectedIndex].value;this.disable = true">
                                
                                <!---and this one not yet--->
                                <CFOUTPUT QUERY="q_tuesdayNew">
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
                <CFIF NOT IsDefined("URL.other")>
                    #DollarFormat(orderSubTotal)# + <A HREF="?other" TITLE="&quot;Other&quot;">#cleanFormat(other)#</A>  = <B>#DollarFormat(orderTotal)#</B>
                    <DIV align=center>(max: $?)</DIV>
                </CFIF></TD>
            <TD ALIGN="right" WIDTH="1%" NOWRAP>
                go down to: <A HREF="##movedOut">Moved Out</A>, <A HREF="##_print">Print</A></TD>
            </CFOUTPUT>
        </TR>
    </TABLE>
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

<DIV ID="id_iframe_printCurrent">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" BGCOLOR="White">
<TR>
    <TD>update<BR>retail</TD>
    <TD>qty</TD>
    <TD>om</TD>
    <TD><A HREF="?sortSKU">sku</A></TD>
    <TD>desc</TD>
    <TD ALIGN="center">
        date<BR>inserted<BR>
        <A HREF="?sortDateA">asc</A>
        <A HREF="admin_item_WOF_bottom.cfm?sortDateD">desc</A></TD>
    <TD>OM cost</TD>
    <TD>total cost</TD>
    <TD NOWRAP><SPAN STYLE="color:red">delete</SPAN>/<BR><SPAN STYLE="color:orange"><U>M</U></SPAN>ove out</TD>
    <TD ALIGN="center">line<BR>#</TD>
</TR>
<CFLOOP QUERY="q_WOF">
    <CFQUERY NAME="q_detail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1,0,0,0)#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#vc_sku#'
    </CFQUERY>
    <CFSET total_line = in_qty / in_OM * sm_OMcost>
    <CFOUTPUT>
        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
        <FORM>
            <TD><INPUT TYPE="Text" VALUE="" CLASS="textBox_small" STYLE="width:32" ONCLICK="this.select()"></TD></FORM>

        <FORM METHOD="post">
            <TD>
                <INPUT TYPE="Text" NAME="text_qtyNew" VALUE="#in_qty#" CLASS="textBox_small" STYLE="width:28" ONCLICK="this.select();this.style.border='2px solid red'">
                <INPUT TYPE="Hidden" NAME="hidden_qtyNew" VALUE="#pk_orderLineID#">
                <INPUT TYPE="Hidden" NAME="hidden_position" VALUE="#CurrentRow#">
            </TD></FORM>

            <TD STYLE="color:gray">#in_OM#</TD>
            <TD><A HREF="admin_item_WOF_top.cfm?lookup=#vc_sku#" TARGET="frame_top" STYLE="color:black">#vc_sku#</A></TD>
            <TD>#vc_desc#</TD>
            <TD STYLE="text-align:center;font-size:10px;color:gray">#DateFormat(dt_lineInserted,"m/d")# #TimeFormat(dt_lineInserted,"h:MMt")#</SPAN></TD>
            <TD CLASS="TDmoney">#cleanFormat(sm_OMcost)#</TD>
            <TD CLASS="TDmoney">#cleanFormat(total_line)#</TD>
            <TD ALIGN="center">
                <A NAME="currentOrder#CurrentRow#">
                <A HREF="?delete=#pk_orderLineID###currentOrder#CurrentRow#" STYLE="font-weight:bold;color:red" TITLE="Delete from database.">X</A>&nbsp;
                <A HREF="?moveOut=#pk_orderLineID###currentOrder#CurrentRow#" STYLE="font-weight:bold;color:orange" TITLE="Move out of this week's order, but don't delete from database">M</A></TD>
            <TD ALIGN="center">#CurrentRow#</TD>
        </TR>
    </CFOUTPUT>

</CFLOOP>
</TABLE>
</DIV>

<BR><BR><BR><A NAME="movedOut">
<DIV ID="id_iframe_printMoved">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc" BGCOLOR="Silver">
<TR><TD COLSPAN="9">


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="510" BGCOLOR="silver">
    <TR>
        <TD STYLE="color:charcoal;font-weight:bold;font-size:13px;">
            Moved Out</TD>
        <TD>
            <CFIF NOT IsDefined("URL.other")>
                <B STYLE="color:gray"><CFOUTPUT>#DollarFormat(orderTotal_movedOut)#</CFOUTPUT>  </B>
            </CFIF></TD>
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
<CFLOOP QUERY="q_WOF_movedOut">
    <CFQUERY NAME="q_detail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1,0,0,0)#">
        SELECT *
        FROM tb_detail
        WHERE stk_num = '#vc_sku#'
    </CFQUERY>
    <CFSET total_line = in_qty / in_OM * sm_OMcost>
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
            <TD STYLE="text-align:center;font-size:10px;color:gray">#DateFormat(dt_lineInserted,"m/d")#<BR>#TimeFormat(dt_lineInserted,"h:MMt")#</SPAN></TD>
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
</TABLE>
</DIV>
<BR>
go to top of: <A HREF="admin_item_WOF_bottom.cfm#top">Current Order</A>&nbsp; <A HREF="admin_item_WOF_bottom.cfm#movedOut">Moved Out</A><BR><BR>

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




2.) Click
<a href="#" onclick="top.frame_bottom.focus(); top.frame_bottom.print();return false">Print This Page</a>

here</A> to print.
<BR><BR><BR>
</BODY>