<!--- ==========================================================================

Template:           admin_item_WOF_bottom.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               opa
Date:               2/22/2009
 

Notes:              5/30/19 4:14A Thursday
                    level1 replacing aceRetail

=========================================================================== --->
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
<CFINCLUDE TEMPLATE="opa/nextTuesday.inc">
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
<CFELSEIF IsDefined("URL.sortAhole")>
    <CFSET SESSION.desiredSorder = "vc_ahole ASC">
<CFELSE>
    <!--- NO! or else it'll set this on each page load! ---><!--- 
    <CFSET SESSION.desiredSorder = "dt_lineInserted DESC"> --->
</CFIF>

<CFIF IsDefined("URL.showWhatLines")>
    <CFSET SESSION.showWhatLines = "#URL.showWhatLines#">
</CFIF>

<!--- closing WOF early on halloween to go to tillie's school --->
<CFIF Now() LT "11/1/17" AND tuesdayOrder EQ "10/31/17">
    <CFSET thisOrdersDeadline      = DateAdd("h",4,tuesdayOrder)><!--- 4a on tue --->
    <DIV ONCLICK="$(this).hide()" style="background-color:yellow;color:blue;padding:30;border:1px solid black;position:absolute;left:100;top:100;font-size:13px;font-weight:bold">
        Weekly order entry closed early today!<BR><BR>
        Please use Stock Reserve for any additions.<BR><BR><BR>
        (click to hide)
    </DIV>
<CFELSE>
    <CFSET thisOrdersDeadline      = DateAdd("h",11,tuesdayOrder)><!--- 11a on tue --->
</CFIF> 

<CFSET MDthursdayMorning_day   = DateAdd("d",2 ,tuesdayOrder)><!--- 2 days after tue: thu ---><!--- 
<CFSET MDthursdayMorning_day   = DateAdd("d",5 ,tuesdayOrder)> ---><!--- 4 days after tue: sat (christmas) --->
<CFSET MDthursdayMorning_hour  = DateAdd("h",8 ,MDthursdayMorning_day)><!--- 8a thu morning: print MD  --->
<CFSET thisOrdersDeadline1055  = DateAdd("n",-5,thisOrdersDeadline)><!--- 1055a on tue --->



<TITLE>WOF bottom</TITLE>
<STYLE>
    BODY{10 10 10 10;font-family:tahoma;font-size:11px}
    TABLE{border-collapse: collapse;}
    TD  {padding:4;font-family:tahoma;font-size:11px;xtext-align:center;border:1px solid gray}
    .TDmoney{padding:4;font-family:tahoma;font-size:11px;text-align:right}
    .textBox_small,.textBox_smallQOO{font-size:11px;font-family:tahoma;text-align:right;
                            border-left:1px solid black;
                            border-top:1px solid black;
                            border-right:1px solid #cccccc;
                            border-bottom:1px solid #cccccc}
</STYLE>
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
<SCRIPT><!--- 
    from http://stackoverflow.com/questions/1217929 --->
    function refreshAt(hours, minutes, seconds) {
        var now = new Date();
        var then = new Date();

        if(now.getHours() > hours ||
           (now.getHours() == hours && now.getMinutes() > minutes) ||
            now.getHours() == hours && now.getMinutes() == minutes && now.getSeconds() >= seconds) {
            then.setDate(now.getDate() + 1);
        }
        then.setHours(hours);
        then.setMinutes(minutes);
        then.setSeconds(seconds);

        var timeout = (then.getTime() - now.getTime());
        setTimeout(function() { window.location.reload(true); }, timeout);
    }
</SCRIPT>
<!--- 
refresh at appropriate times to trigger diabling for forms to prevent input on past orders
1055a on tue, to leave 5 min to send order
0800a on thu, when oa should print md --->
<CFSET tue = 3>
<CFSET thu = 5>
<CFIF DatePart("w", Now()) EQ tue>
    <BODY ONLOAD=refreshAt(10,55,0)>
</CFIF>    
<CFIF DatePart("w", Now()) EQ thu>
    <BODY ONLOAD=refreshAt(8,00,0)>
</CFIF>    

<!--- when 'add' is attempted ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    
ADD      ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    
ADD      ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    ADD    --->
<CFIF IsDefined("FORM.hidden_sku_add")>
    <CFIF Now() GT thisOrdersDeadline1055>
        <DIV style="background-color:yellow;padding:50;">
                <B>You're trying to add to a past order!<BR><BR>
                Change "Displaying order due on:" below, then try again.</B><BR><BR><BR>
                <SPAN style="font-size:smaller">(It's now<BR><CFOUTPUT>
                                #Now()#: and you were trying to add to the order whose deadline was:<BR>
                                #thisOrdersDeadline1055#)</CFOUTPUT>!</SPAN>
        </DIV>
    <CFELSE>        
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
                        It's in Moved Out items --> 
                        <A HREF="?moveBackUp=#pk_orderLineID###movedOut#CurrentRow#" STYLE="font-weight:bold;color:green" TITLE="Move #FORM.hidden_sku_add# to this weeks order.">Move 
                        #FORM.hidden_sku_add# to this weeks order now</A>
                        <BR>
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
            <!--- get a value for min first --->
            <CFQUERY NAME="q_min" DATASOURCE="#application.bhsOrderInfo1#" cachedwithin="#CreateTimeSpan(5, 0, 0, 0)#">
                SELECT 
                    TOP 1 vc_min
                FROM 
                    tb_opaWOF
                WHERE 
                    vc_sku = '#FORM.hidden_sku_add#'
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
                INSERT INTO tb_opaWOF(
                     vc_sku,
                     in_qty,
                     vc_desc,
                     dt_lineInserted,
                     dt_tuesdayOrder,
                     in_OM,
                     sm_OMcost,
                     sm_eachCost,
                     sm_aceRetail,
                     vc_min
                    )VALUES(
                     '#FORM.hidden_sku_add#',
                      #FORM.text_qty#,
                     '#FORM.hidden_desc_add#',
                      #CreateODBCDateTime(Now())#,
                     '#tuesdayOrder#',
                      #FORM.hidden_OM_add#,
                      #FORM.hidden_this_OMcost_add#,
                      #FORM.hidden_eachCost_add#,
                      <!--- level1 value was assigned to this var --->
                      #FORM.hidden_aceRetail_add#,
                      '#this_vcMin#'
                    )
            </CFQUERY>
        </CFIF>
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
    eins
</CFIF>

<!--- when "M" is clicked to moveOUt--->
<CFIF IsDefined("moveOut")>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        UPDATE tb_opaWOF
        SET b_moved = 1
        WHERE pk_orderLineID = #URL.moveOut#
    </CFQUERY><!---
    <CFLOCATION URL="admin_item_WOF_bottom.cfm##movedOut" ADDTOKEN="No"> --->
    zwei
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
    drei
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
<CFIF isDefined("URL.expiredBinTags") EQ true>
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        -- SELECT *
        -- FROM tb_opaWOF
        -- WHERE dt_tuesdayOrder = '#tuesdayOrder#'
        -- AND vc_sku IS NULL
        SELECT *
        FROM tb_opaWOF
        WHERE dt_tuesdayOrder = '#tuesdayOrder#'
        AND vc_gtin NOT LIKE '%)'
        AND (b_moved IS NUll OR b_moved <> 1)
        AND (vc_sku IS  NULL OR vc_sku = '0')
    </CFQUERY>
<CFELSEIF isDefined("URL.otherVendors") EQ false>
    <!--- DEFAULT QUERY  --->
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT <CFIF IsDefined("FORM.hidden_sku_add")>TOP 10 </CFIF>*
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
            AND (
                    (
                        vc_opaRetail IS NULL 
                        OR 
                        LTrim(RTrim(vc_opaRetail)) = '' 
                    )
                    OR 
                    (
                        LTrim(RTrim(vc_opaRetail)) = '0'
                        AND 
                        in_qty > 0
                    )
                )
        </CFIF>         
        ORDER BY #SESSION.desiredSorder#
    </CFQUERY>
<CFELSE>
    <!--- otherVendors --->
    <CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *, Right(vc_GTIN,5) AS vendor
        FROM tb_opaWOF
        WHERE dt_tuesdayOrder = '#tuesdayOrder#'
        AND (b_moved <> 1 OR b_moved IS NULL)
        AND vc_gtin LIKE '%)'
        ORDER BY vendor, #SESSION.desiredSorder#
    </CFQUERY>
</CFIF>    
<!--- default: display this week's order MOVED OUT-----------------------------><!--- 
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
</CFIF> --->


<!--- order total $$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$--->
<!--- <CFQUERY NAME="q_WOF_math" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(in_qty / in_om * sm_OMcost) AS orderTotal
    FROM tb_opaWOF
    WHERE dt_tuesdayOrder = '#tuesdayOrder#'
    AND (b_moved <> 1 OR b_moved IS NULL)
</CFQUERY>
<CFIF q_WOF_math.orderTotal EQ "">
    <CFSET orderTotal = 0>
<CFELSE>
    <CFSET orderTotal = q_WOF_math.orderTotal>
</CFIF> ---><!--- 
<CFQUERY NAME="q_WOF_math_movedOut" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT SUM(in_qty / in_om * sm_OMcost) AS orderTotal
    FROM tb_opaWOF<!---
    WHERE dt_tuesdayOrder = '#tuesdayOrder#' --->
    WHERE 1 = 1
    AND b_moved= 1
</CFQUERY>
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
    UNION 
    SELECT  '#nextTuesday#' AS dt_tuesdayOrder
    ORDER BY dt_tuesdayOrder DESC
</CFQUERY><!--- 
<CFDUMP VAR="#q_tuesdays#" EXPAND="yes"><CFEXIT> --->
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
                    <TD style="padding:2;padding-left:7;padding-bottom:1"><!--- 
                        <CFSET today =  DateAdd("d",0,Now())>
                        <CFSET today = "10/12/16">
                        <CFSET diff = DayOfWeek(DateAdd("d",-3,today))>
                        <CFIF diff LT 0>
                            <CFSET adder = 7 + diff>
                        <CFELSE>
                            <CFSET adder = 7 - diff>
                        </CFIF>
                        <CFSET nextTuesday = DateFormat((DateAdd("d",adder,today)),"mm/dd/yy")> --->
                        #DateFormat(nextTuesday,"mm/dd/yy")#
                        </CFOUTPUT></TD>
                  <TR>
                      <TD ALIGN=right style="padding:2">
                        Displaying order due on:</TD>
                      <TD style="padding:0;padding-left:2"><!---
                        <Span style="position:absolute;left:146px;top:37px"><IMG src=/images/WOFcover.gif></Span> --->
                        <SELECT NAME="select_tuesdays" STYLE="font-family:tahoma;font-size:11px;border:0px solid white;background-color:yellow"
                                   ONCHANGE="location.href='?thisTuesdayOrder=' + this.options[this.selectedIndex].value;this.disable = true">

                            <!---and this one not yet---><!--- 
                            <CFOUTPUT QUERY="q_lastTuesday">
                                <CFSET tuesdayOrder_new = DateFormat(DateAdd("D",7,dt_tuesdayOrder),"mm/dd/yy")>
                                <OPTION VALUE="#tuesdayOrder_new#"<CFIF tuesdayOrder_new IS tuesdayOrder>SELECTED</CFIF> STYLE="color:gray">#tuesdayOrder_new#</OPTION>
                            </CFOUTPUT>
                            moved above to q_tuesdays --->
                            <!---these are in db--->
                            <CFOUTPUT QUERY="q_tuesdays">
                                <OPTION STYLE="border:solid 1px white" VALUE="#DateFormat(dt_tuesdayOrder,"mm/dd/yy")#"<CFIF dt_tuesdayOrder IS tuesdayOrder> SELECTED</CFIF>>#DateFormat(dt_tuesdayOrder,"mm/dd/yy")#</OPTION>
                            </CFOUTPUT>
                        </SELECT><!--- 
                        <CFOUTPUT><BR>
                            tuesdayOrder_new  #tuesdayOrder_new#<BR>
                            tuesdayOrder  #tuesdayOrder#<BR>
                            nextTuesday  #nextTuesday#<BR>
                       </CFOUTPUT> ---></TD>
                      </TR>
                  </TABLE>

              </TD>
        <CFOUTPUT>
        <TD nowrap align=center>
            <CFIF NOT IsDefined("URL.other")><!--- 
                #DollarFormat(orderSubTotal)# + <A HREF="?other" TITLE="&quot;Other&quot;">#cleanFormat(other)#</A>  =  ---><!--- 
                order total:<BR><B>#DollarFormat(q_WOF_math.orderTotal)#</B> ---><!--- 
                <DIV align=center>(max: $?)</DIV> --->
            </CFIF>
            <!--- new: --->&nbsp;<BR><!--- 
            <A HREF=?expiredBinTags>expired bin tags</A> --->
            <BR><BR>
            <A HREF="?otherVendors">other vendors</A></TD>
        <TD WIDTH="1%" NOWRAP><!--- 
            go down to: <A HREF="##movedOut">Moved Out</A>, <A HREF="##_print">Print</A><br />
            <A HREF="admin_item_WOF_frameset.cfm" target="_top">show admin</A>&nbsp;&nbsp;&nbsp;<a href="http://www.buyhardwaresupplies.com/admin_item_WOF_bottom.cfm" target="_top">show list only</a> --->
            only show lines that need:&nbsp;
            <A HREF="?showWhatLines=qtyNull">QOO</A>&nbsp;&nbsp;
            <A HREF="?showWhatLines=opaRetailNull">opa retail</A><BR>
            <A HREF="?showWhatLines=all">show all lines</A><BR>
            <SPAN style="color:gray">
                current sort: <CFOUTPUT>#SESSION.desiredSorder#</CFOUTPUT><BR>
                show what lines: <SPAN 
            <CFIF SESSION.showWhatLines NEQ "all">
                STYLE="color:red"
            </CFIF>    ><CFOUTPUT>#SESSION.showWhatLines#</CFOUTPUT></SPAN><BR>
            </SPAN>         
        </TD>
        </CFOUTPUT>
    </TR><!--- 
        <CFIF tuesdayOrder NEQ nextTuesday>
            <TR>
                <TD colspan=3 align=center>            
                      <B style=color:red;font-size:17px>  Careful! You are NOT looking at this coming Tuesday's order!</B>
            </TR>
        </CFIF>    --->
</TABLE>
<!--- dates table end------------------------------------------------------ --->

<CFOUTPUT>
    <CFIF IsDefined("URL.other")>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc"> </TABLE>
        <A HREF="admin_item_WOF_bottom.cfm?" STYLE="font-weight:normal;font-size:11px">(hide "other")</A>
        <BR><BR><BR><BR>
    </CFIF>
</CFOUTPUT>
<!--- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
table   table   table   table   table   table   table   table   table   table   table   table   
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ --->
<CFIF isDefined("URL.otherVendors") IS true OR isDefined("URL.expiredBinTags")><DIV STYLE="padding:10"><A HREF="admin_item_WOF_bottom.cfm">back to WOF</A></DIV></CFIF>
<BR>
<STYLE>.id_oneSec {
    height: 400px;
    width: 575px;
    background-color: powderblue;
    font-family:verdana;
    font-size:17px;
    font-weight:bold;
    text-align:center;
    vertical-align:middle;/*doesn't work*/
    padding-top: 100px;
    }
</STYLE>
<!--- lock past orders' tables-------------------------------------------------------------------------- --->
<!--- thisOrdersDeadline = tuesdayOrder + 11a --->
<!--- moved to top --->

<!--- only show this for past orders, to prevent editing before tney get switched off --->
<CFIF Now() GT thisOrdersDeadline1055>
    <DIV CLASS="id_oneSec" Xstyle="display:none;">one sec...</DIV>
</CFIF>
<TABLE CELLPADDING="0" CELLSPACING="0" ID="id_table_main" style="display:none;">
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
        <TD align="right">opa retail</TD>
        <TD>min</TD>
    <CFIF tuesdayOrder GT '05/30/19'>
        <TD  align="right" TITLE='formerly "ace retail"' bgcolor="aliceblue">level1</TD>
    <CFELSE>
        <TD  align="right" TITLE='chaged to level1 on 5/30/19' bgcolor="white">ace retail</TD>
    </CFIF>    
        <TD align="right"><A HREF="?sortEachCost">each cost</A></TD>
        <TD align="right">OM cost</TD>
        <TD>total cost</TD>
        <TD NOWRAP><!--- <SPAN STYLE="color:red">delete</SPAN>/<BR><SPAN STYLE="color:orange"><U>M</U></SPAN>ove out ---></TD>
        <TD><A HREF="?sortAhole">ahole</A></TD>
        <TD ALIGN="center">line<BR>#</TD><!--- 
        <TD>canceled?</TD> --->
    </TR>
    <CFLOOP QUERY="q_WOF">
        <CFSET total_line = 0>

        <CFSET thisTabIndex_opaRetail = "100" & CurrentRow & "1">
        <CFSET thisTabIndex_min       = "100" & CurrentRow & "2">
        <CFSET thisTabIndex_sku       = CurrentRow & "1">
        <CFSET thisTabIndex_QOO       = CurrentRow & "2">

        <CFOUTPUT>
            <!--- for otherVendors --->
            <CFIF isDefined("URL.otherVendors") IS true>
                <CFSET q_WOF.vc_sku = vc_GTIN>
            <CFELSEIF isDefined("URL.expiredBinTags")>                
                <CFSET q_WOF.vc_sku = "?">           
                <CFSET q_WOF.vc_desc = vc_GTIN>
            </CFIF>
            <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'" 
            <CFSET listOfSeconds = "188187,188223,188218,188219,188252,188254,188253,188222,188220,188221,188255,188256">
            <CFIF vc_ahole EQ "was in 12/20">
                STYLE = "background-color:rgb(247, 202, 235);"
            <CFELSEIF ListFind(listOfSeconds, PK_orderLineID) GT 0>
                STYLE = "color:red"
            <CFELSEIF IsDefined("FORM.hidden_sku_add") AND CurrentRow EQ 1>
                STYLE = "background-color:##ffffc0;"
            </CFIF>  
                >
            <!--- SKU ----------------------------- --->
            <TD ID="id_sku#CurrentRow#"<CFIF isDefined("URL.otherVendors") IS true> ALIGN="right"</CFIF>><<CFIF isDefined("URL.expiredBinTags")>x</CFIF>A HREF="admin_item_WOF_top.cfm?lookup=#vc_sku#" TARGET="frame_top" STYLE="color:black" 
            Xtabindex="#thisTabIndex_sku#">#vc_sku#</A></TD>

            <!--- min ---------------------------- ---><!--- 
            <CFIF vc_sku EQ "8888888" OR vc_min >
                <CFSET this_vcMin = "">
            <CFELSE>
                <CFSET this_vcMin = "#this_vcMin#">
            </CFIF>     --->
            <TD align=center <!--- 
                <CFIF this_vcMin EQ "N"> 
                    title="N means min has never been entered."
                <CFELSEIF this_vcMin EQ "B"> 
                    title="B means a blank was previously entered for min."
                <CFELSE>
                </CFIF> --->
                >
                #vc_min#</TD>
            <!--- QOH ---------------------------- --->
            <TD align=center>#in_QOH#</TD>

            <!--- OM ---------------------------- --->            
            <TD STYLE="color:gray" align=center>#in_OM#</TD>

            <!--- QOO ---------------------------- --->
            <xFORM>
            <TD ID="id_cellWithQOO" CLASS="class_cellWithQOO">
                <INPUT TYPE="Text" NAME="text_qtyNew" VALUE="#in_qty#" CLASS="textBox_smallQOO" ####################################################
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
                #TimeFormat(dt_lineInserted,"hMMt")#</SPAN></TD>

            <!--- opaRetail ---------------------------- --->
            <xFORM>
            <TD ID="id_cellWithOpaRetail" CLASS="class_opaRetailAndMin">
                <INPUT TYPE="Text" VALUE="#vc_opaRetail#" CLASS="textBox_small" ####################################################
                STYLE="width:70"
                MAXLENGTH="12"
                TABINDEX="#thisTabIndex_opaRetail#"
                ID="id_opaRetail#CurrentRow#">
            </TD>
            <!--- min ---------------------------- --->
             <TD ID="id_cellWithMin" CLASS="class_opaRetailAndMin"><!--- 
                <CFIF vc_min EQ "0" OR vc_sku EQ "8888888" OR vc_min EQ "N">
                    <CFSET vc_min2 = "">
                <CFELSE>
                    <CFSET vc_min2 = "#vc_min#">
                </CFIF>     --->
                <INPUT TYPE="Text" 
                VALUE="#vc_min#" 
                CLASS="textBox_small" ####################################################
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
            <CFIF tuesdayOrder GT '05/30/19'>
                <TD CLASS="TDmoney" TITLE="Click to accept 'level1' as opa retail."     bgcolor="aliceblue"><SPAN 
            <CFELSE>
                <TD CLASS="TDmoney" TITLE="Click to accept 'ace retail' as opa retail." bgcolor="white"><SPAN 
            </CFIF>    
                ID="id_aceRetail#CurrentRow#">#DecimalFormat(sm_aceRetail)#</SPAN><DIV 
                ID=stage#CurrentRow# style="position:absolute;left:-1000px"></DIV></TD>
           
            <!--- send to admin_WOF_ajax_insertUpdate.cfm$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$ --->
            <SCRIPT>
                $( "##id_opaRetail#CurrentRow#" ).focus(function() {
                    $("##id_opaRetail#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    $("##id_min#CurrentRow#").css({"border":"1px solid red", "background-color":"yellow"});
                    var thisAceRetail =  $("##id_aceRetail#CurrentRow#").html();
                    //alert(thisAceRetail);
                    //id_opaRetail#CurrentRow#.val() = thisAceRetail;
                    //turning off $("##id_opaRetail#CurrentRow#").val(thisAceRetail)  ;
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
                TITLE="Move out of this week's order, but don't delete from database" ID="id_M" CLASS="class_M">M</A></TD>

            <!--- ahole ----------------------------- --->
            <TD>#vc_ahole#</TD>

            <!--- line # ----------------------------- --->
            <TD ALIGN="center">#CurrentRow#</TD><!--- 
            <TD><CFIF ch_articleStatus NEQ "A" AND ch_articleStatus NEQ "A">#ch_articleStatus#</CFIF></TD> --->
        </TR>
        <DIV  CLASS="id_11thRow" ID="id_11thRow" style="position:absolute;left:100px;top:450;color:blue;background-color:white;z-index:2">
            the rest of the table will load shortly....
        </DIV>
        </CFOUTPUT>
        <CFIF CurrentRow EQ 10>
            <CFIF Now() GT MDthursdayMorning_hour>    
                <SCRIPT>
                    $('input[type="text"]').prop("disabled", true);
                    $('.class_cellWithQOO,.class_opaRetailAndMin,.class_M').click(function(){ 
                        alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   "
                               + "YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
                        return false; //for link only
                    });
                </SCRIPT>
            <CFELSEIF Now() GT thisOrdersDeadline1055>
                <SCRIPT>
                    $('.textBox_smallQOO').prop("disabled", true);
                    $('.class_cellWithQOO,.class_M').click(function(){ 
                        alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   "
                               + "YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
                        return false; //for link only
                    });
                </SCRIPT>
            </CFIF>    
            <SCRIPT>
                $('.id_oneSec').hide();
                $('#id_table_main').show();
            </SCRIPT>
            <CFFLUSH>
        </CFIF>    <!--- 
                <CFIF CurrentRow EQ 25>
                    <SCRIPT>
                        //neither is working when currentRow is 20
                        $('#id_11thRow').hide();//this one doesn't seem to work
                        $('.id_11thRow').hide();
                    </SCRIPT>
                    <CFFLUSH>
                </CFIF>     --->
    </CFLOOP>

    <CFIF IsDefined("FORM.hidden_sku_add")>
        <CFQUERY NAME="q_count" DATASOURCE="#application.bhsOrderInfo1#">
            SELECT COUNT(*) thisCount FROM tb_opaWOF 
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
                AND (
                        (
                            vc_opaRetail IS NULL 
                            OR 
                            LTrim(RTrim(vc_opaRetail)) = '' 
                        )
                        OR 
                        (
                            LTrim(RTrim(vc_opaRetail)) = '0'
                            AND 
                            in_qty > 0
                        )
                    )
            </CFIF>         
        </CFQUERY>
        <CFIF q_count.thisCount GT 10>
            <TR>
                <TD colspan=16 align=center>            
                      <B style=color:blue;font-size:bigger><A HREF="?thisTuesdayOrder=<CFOUTPUT>#tuesdayOrder#</CFOUTPUT>">show all <CFOUTPUT>#q_count.thisCount#</CFOUTPUT> lines </A></B>
            </TR>
        <CFELSE><!--- 
            <TR>
                <TD colspan=16 align=center>            
                      <B style=color:blue;font-size:bigger><A HREF="?thisTuesdayOrder=<CFOUTPUT>#tuesdayOrder#</CFOUTPUT>">wtf happened</A></B>
                      <CFOUTPUT>#q_count.RecordCount#</CFOUTPUT>
            </TR> --->
        </CFIF>
    </CFIF> 
</TABLE>

<CFIF isDefined("URL.otherVendors") IS true>
    AC1 - AC1 Supply<BR>
    AF1 - Anchor Fence wholesal<BR>
    AL1 - Altocraft<BR>
    AS1 - All States Distributors, Inc<BR>
    BK1 - bartonKramer<BR>
    BT1 - BonToolCo<BR>
    CE1 - City Electric Supply (CES)<BR>
    DC1 - Deako Coating & Chemical<BR>
    DC2 - Daniel R Cutie<BR>
    DJ1 - Dajisali Corp.<BR>
    EB1 - ebay<BR>
    ES1 - El Sport Corporation<BR>
    FC1 - Flanderscorp.com<BR>
    FP1 - fpg wholesale<BR>
    HB1 - Howard Berger Co Inc (now WM1)<BR>
    HC1 - Huerta Chemical Corp<BR>
    JN1 - J.N.R. Tuma<BR>
    LP1 - Lion Plumbing<BR>
    MF1 - Midwest Fasteners<BR>
    MG1 - Manny's General Fasteners, Corp.<BR>
    MM1 - M & M Hardware Inc <BR>
    NI1 - Niagara Industries<BR>
    NT1 - Nebo Tools (Alliance Sports Group)<BR>
    OS1 - oscar self-adjusting knee pads<BR>
    PI1 - Patbest International Corp<BR>
    PS1 - PrimeSource Building Products Inc<BR>
    RC1 - rexChemical<BR>
    RM1 - Rosselle's Metals<BR>
    SD1 - Sky Distributors Inc<BR>
    TP1 - The Tile Place<BR>
    WB1 - Wholesale Building Products LLC <BR>
    WM1 - World and Main (formerly Howard Berger)<BR>
</CFIF>    
<!--- 
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~moved out~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ---><!--- 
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
</TR><!--- 
<CFIF IsDefined("URL.showMovedOut")>
<CFLOOP QUERY="q_WOF_movedOut">
    <CFQUERY NAME="q_detail" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(15,0,0,0)#">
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
</CFIF> --->
</TABLE>
</DIV>
<BR> --->
go to top of: <A HREF="<!--- admin_item_WOF_bottom.cfm --->#top">Current Order</A><BR><BR>
<!--- 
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

                <A HREF="admin_item_WOF_frameset.cfm" target="_top">show admin</A> again<BR> --->
</BODY>


<CFIF Now() GT MDthursdayMorning_hour>    
    <SCRIPT>
        $('input[type="text"]').prop("disabled", true);
        $('.class_cellWithQOO,.class_opaRetailAndMin,.class_M').click(function(){ 
            alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   "
                   + "YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
            return false; //for link only
        });
    </SCRIPT>
<CFELSEIF Now() GT thisOrdersDeadline1055>
    <SCRIPT>
        $('.textBox_smallQOO').prop("disabled", true);
        $('.class_cellWithQOO,.class_M').click(function(){ 
            alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   "
                   + "YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
            return false; //for link only
        });
    </SCRIPT>
</CFIF>    
<CFOUTPUT><PRE>
    now                      : #Now()#
    tuesdayOrder             : #tuesdayOrder#
    1 thisOrdersDeadline     : #thisOrdersDeadline#|11a on tue
    1 MDthursdayMorning_day  : #MDthursdayMorning_day#|2 days after tue: thu
    2 MDthursdayMorning_hour : #MDthursdayMorning_hour#|8a thu morning: print MD
    2 thisOrdersDeadline1055 : #thisOrdersDeadline1055#|1055a
</CFOUTPUT>
<SCRIPT>
    $('.id_oneSec').hide();
    $('#id_table_main').show();
    $('#id_11thRow').hide();//this one doesn't seem to work
    $('.id_11thRow').hide();
</SCRIPT>