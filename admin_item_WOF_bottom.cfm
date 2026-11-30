<!--- ==========================================================================

Template:           admin_item_WOF_bottom.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               opa
Date:               2/22/2009

Description:        bottom of ***wof.aceopa.com***
                    INSERT INTO tb_opaWOF

Notes:              5/30/19 4:14A Thursday
                    level1 replacing aceRetail

=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFINCLUDE TEMPLATE="opa/nextTuesday.inc">
<CFPARAM NAME="insertQ" DEFAULT="no">
<CFPARAM NAME="alreadyInserted" DEFAULT="no">
<CFPARAM NAME="SESSION.desiredSorder" DEFAULT="dt_lineInserted DESC">
<CFPARAM NAME="SESSION.showWhatLines" DEFAULT="all">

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
<CFIF Now() LT "11/1/17" AND tuesdayOrder EQ "10/31/17">A
    <CFSET thisOrdersDeadline      = DateAdd("h",4,tuesdayOrder)><!--- 4a on tue --->
    <DIV ONCLICK="$(this).hide()" style="background-color:yellow;color:blue;padding:30;border:1px solid black;position:absolute;left:100;top:100;font-size:13px;font-weight:bold">
        Weekly order entry closed early today!<BR><BR>
        Please use Stock Reserve for any additions.<BR><BR><BR>
        (click to hide)
    </DIV>
<CFELSE>
    <CFSET thisOrdersDeadline = DateAdd("h",11,tuesdayOrder)><!--- 11a on tue --->
</CFIF> 

<CFSET thisOrdersDeadline1055  = DateAdd("n", -5, thisOrdersDeadline)>   <!--- mon, 1055a --->
<CFSET MDthursdayMorning_day   = DateAdd("d",  2, tuesdayOrder)>         <!--- tue --->
<CFSET MDthursdayMorning_hour  = DateAdd("h",  4, MDthursdayMorning_day)><!--- tue, 500p --->

<TITLE>WOF bottom</TITLE>
<STYLE>
    BODY{100 10 10 10;font-family:tahoma;font-size:11px}
    TABLE{border-collapse: collapse;}
    TD  {padding:4;font-family:tahoma;font-size:11px;xtext-align:center;border:1px solid gray}
    .TDmoney{padding-left:10px; padding-right:4;font-family:tahoma;font-size:11px;text-align:right}
    .TDlastRetail{padding-left:5;padding-top:5;width:142px}
    .textBox_small,.textBox_smallQOO,.class_inputs{font-size:11px;font-family:tahoma;text-align:right;
                            border-left:1px solid black;
                            border-top:1px solid black;
                            border-right:1px solid #cccccc;
                            border-bottom:1px solid #cccccc}
    #error-banner {
        text-align: center;   /* centers text horizontally */
        position: fixed;       /* stays at top even when scrolling */
        top: 10;
        left: 50%;             /* start from middle */
        transform: translateX(-50%); /* center horizontally */
        background: #ffe6e6;
        border: 1px solid red;
        color: red;
        padding: 10px 20px;
        <!--- font-size: 1.5em; --->
        font-size: 18px;
        border-radius: 3px;
        z-index: 2000;         /* sits above everything */
    }
    .stickyHeader {
        position: sticky;
        top: -1;
        background-color: white;
        z-index: 100;
        box-shadow: inset 0 -1px 0 gray;
    }
    .backToTop {
        display: none;
        position: absolute;
        left: 100%;
        top: 4px;
        margin-left: 8px;
        white-space: nowrap;
        font-weight: bold;
        color: blue;
    }
    body.isFloating .backToTop {
        display: inline;
    }
</STYLE>
<!--- 
███████  ██████ ██████  ██ ██████  ████████ 
██      ██      ██   ██ ██ ██   ██    ██    
███████ ██      ██████  ██ ██████     ██    
     ██ ██      ██   ██ ██ ██         ██    
███████  ██████ ██   ██ ██ ██         ██     --->
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
<SCRIPT><!--- 
    from http://stackoverflow.com/questions/1217929 --->
    // see more here that I didn't implement: https://claude.ai/chat/61061b33-ef49-4361-920d-d5ad72c69d01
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
    $(document).ready(function() {
        // listen for ...
        $(".class_inputs")
            .on("focus", fn_focusActions)
            .on("blur" , fn_blurActions)
            .on("click", fn_clickActions);
        $("[data-field='field_level2']")
            .on("click", fn_clickActions);
    });
    $(window).on("scroll", function() {
        // header is floating once the table's top edge has scrolled above the frame
        const tableTop = document.getElementById("id_table_main").getBoundingClientRect().top;
        $("body").toggleClass("isFloating", tableTop < 0);
    });

    function fn_clickActions(){
        const $row = $(this).closest("tr.class_row[data-pk]");
        const thisSKU  = $row.data("sku");
        const thisField= $(this).data("field");
        console.log("fn_clickActions__thisSKU::", thisSKU, "thisField::", thisField);

        // update top frame from 3 inputs and level2 ---------------------------
        window.parent.frames["frame_top"].location.href = `blank.htm`; //loading...
        // Then navigate after fraction of second
        setTimeout(() => {
            window.parent.frames["frame_top"].location.href = `admin_item_WOF_top.cfm?lookup=${thisSKU}`;
        }, 80); // 1000ms = 1 second

        // only if level2 is clicked, copy to opaRetail-------------------------
        if (thisField === "field_level2") {
            const thisLevel2 = $row.find("[data-field='field_level2']").text().trim();
            console.log("fn_clickActions__thisLevel2::", thisLevel2);

            $row.find("[data-field='field_opaRetail']")
                .val(thisLevel2)
                .css({"border":"1px solid green", "background-color":"lightgreen"});

            $row.find("[data-field='field_min']")
                .css({"outline": "none", "background-color":"yellow"})
                .select()
                .focus();
        }
        
    }
    function fn_focusActions(){
        const $row = $(this).closest("tr.class_row[data-pk]");
        // const pk   = $row.data("pk");
        const thisSKU  = $row.data("sku");
        const thisField= $(this).data("field");

        console.log("fn_focusActions__sku::", thisSKU, "thisField::", thisField);



        if (thisField === "field_opaRetail" || thisField === "field_qoo") {
            window.parent.frames["frame_top"].location.href = `blank.htm`;
            // Then navigate after 1 second
            setTimeout(() => {
                window.parent.frames["frame_top"].location.href = `admin_item_WOF_top.cfm?lookup=${thisSKU}`;
            }, 100); // 1000ms = 1 second
        }


        $(this).select();                         // 2.) select all when clicked
        $(this).css({"outline": "none", "background-color":"yellow"});// 3.) change bg color

        if (thisField === "field_opaRetail" || thisField === "field_min" ) {
            $row.find("[data-field='field_opaRetail']").css("border-color", "red");
            $row.find("[data-field='field_min']").css("border-color", "red");
        }
    }
    function fn_blurActions(){
        const $row = $(this).closest("tr.class_row[data-pk]");
        const thisPK   = $row.data("pk");
        const thisSKU  = $row.data("sku");
        const thisField= $(this).data("field");

        if (thisField === "field_qoo") {
            const thisQOO = $(this).val().trim();
            const payload = {
                    json_pk: thisPK,
                    json_QOO: thisQOO
                }
            console.log("fn_blurActions__payload::", payload);
            $(this).css({"border":"1px solid green", "background-color":"lightgreen"});
            function_ajaxUpdate(payload)
        } else if (thisField === "field_opaRetail") {
            console.log("fn_blurActions__thisPK::, thisSKU::):", thisPK, thisSKU);
        } else if (thisField === "field_min") {
            const thisOpaRetail = $row.find("[data-field='field_opaRetail']").val();
            const thisMin       = $row.find("[data-field='field_min']").val();
            const payload = {
                    json_pk: thisPK,
                    json_opaRetail: thisOpaRetail,
                    json_min: thisMin
                }
            console.log("fn_blurActions__field_min, payload::", payload);
            $row.find("[data-field='field_opaRetail']").css({"border":"1px solid green", "background-color":"lightgreen"});
            $row.find("[data-field='field_min']").css({"border":"1px solid green", "background-color":"lightgreen"});
            function_ajaxUpdate(payload)
        } else {
            // default case
            console.log("ERROR: Blur on some other field:", thisField, thisPK, thisSKU);
        }        
    }
    function function_ajaxUpdate(payload) {
        $.ajax({
            url: "admin_WOF_ajax_insertUpdate.cfm",
            method: "POST",
            data: payload,
            success: resp => console.log("Update success:", resp),
            error: err => console.error("Update failed:", err)
        });
    }
    // when focus or blur is heard------------------------------------------
    function handleQOOFocusBlur(stage, thisElement) {
        /* var rowId = $(thisElement).data("rowid"); */
        const thisPk    = $(thisElement).data("pk");
        const thisSku   = $(thisElement).data("sku");
        const thisValue = $(thisElement).val();
        if (stage === "click") { 
            // 1.) alert if disabled
            if ($(thisElement).prop("disabled")) {
                alert("This field is locked and cannot be edited.");
                return false;
            }
            $(thisElement).select(); // select all when clicked
            // 2.) change bg color
            $(thisElement).css('background-color', "yellow");
            // 3.) load this sku in top frame
            window.top.frames["frame_top"].location.href = "admin_item_WOF_top.cfm?lookup=" + thisSku;
        }
        if (stage === "focus") {
            // 1.) alert if disabled
            if ($(thisElement).prop("disabled")) {
                alert("This field is locked and cannot be edited.");
                return false;
            }
            $(thisElement).select(); // select all when clicked
            // 2.) change bg color
            $(thisElement).css('background-color', "yellow");
            // 3.) load this sku in top frame
            window.top.frames["frame_top"].location.href = "admin_item_WOF_top.cfm?lookup=" + thisSku;
        }
        if (stage === "blur") {
            // Validation --------------------------------------
            const trimmedValue = thisValue.trim();
            // const qooInt = parseInt(qooVal, 10);
            // must be (whole number <= 9999) OR (spaces or empty string)
            if (trimmedValue !== "" && (!/^\d{1,4}$/.test(trimmedValue))) {
                $(thisElement).val(""); // clear invalid input
                $(thisElement).select(); // focus and select
                setTimeout(function() {
                   alert("You entered:\n         " + qooVal + "\nTry again or leave blank.")
                }, 100);
                setTimeout(function() {
                    $(thisElement).css("background-color", "pink"); // highlight invalid
                }, 100);
                return;
            }
            // turn green when leaving it
            // $(".qoo-input[data-rowid='" + rowId + "']").css("background-color", "lightgreen");
            $(thisElement).css("background-color", "lightgreen");

            // upsert QOO------------------------------------------
            var qooVal = $(thisElement).val();
            $.ajax({
                url: "admin_WOF_ajax_insertUpdate.cfm",
                type: "POST",
                data: {
                    json_pk: thisPk,
                    // sku: sku,
                    json_QOO: thisValue
                },
                success: function(response) {
                    console.log("7432 QOO " + json_QOO + "updated for pk " + thisPk + ", sku ");
                },
                error: function(xhr, status, error) {
                    console.error("7432 Error updating QOO for row " + thisValue + ": " + error);
                }
            });
        }
    }

</SCRIPT>
<!--- 
refresh at appropriate times to trigger diabling for forms to prevent input on past orders
1055a on tue, to leave 5 min to send order
0800a on thu, when oa should print md --->
<CFSET tue = 3>
<CFSET thu = 5>
<CFSET mon = 2>
<CFSET wed = 4>
<CFIF DatePart("w", Now()) EQ mon>
    <BODY ONLOAD=refreshAt(10,55,30)>
</CFIF>    
<CFIF DatePart("w", Now()) EQ wed>
    <BODY ONLOAD=refreshAt(4,00,30)>
</CFIF>    

<!--- when 'add' is attempted from admin_item_WOF_top.cfm
 █████  ██████  ██████  
██   ██ ██   ██ ██   ██ 
███████ ██   ██ ██   ██ 
██   ██ ██   ██ ██   ██ 
██   ██ ██████  ██████  
--->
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
                    #FORM.hidden_sku_add# had already inserted on 
                    #DateFormat(dt_lineInserted,"mm/dd/yy")# at 
                    #TimeFormat(dt_lineInserted,"h:MM:tt")# but was moved out.<BR>
                    <CFIF q_checkFirst.b_moved EQ 1>
                        <A HREF="?moveBackUp=#pk_orderLineID###movedOut#CurrentRow#" 
                        STYLE="font-weight:bold;color:green" TITLE="Move #FORM.hidden_sku_add# back
                        in to this weeks order.">Move 
                        #FORM.hidden_sku_add# back in to this weeks order</A>
                        <BR>
                        or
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
                -- remember, this is inserting after an add from the top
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
                      <!--- level2 value was assigned to this var --->
                      #FORM.hidden_aceRetail_add#,
                      '#this_vcMin#'
                    )
            </CFQUERY>
        </CFIF>
    </CFIF>
</CFIF>


<!--- 
 ██████  ████████ ██   ██ ███████ ██████       █████   ██████ ████████ ██  ██████  ███    ██ ███████ 
██    ██    ██    ██   ██ ██      ██   ██     ██   ██ ██         ██    ██ ██    ██ ████   ██ ██      
██    ██    ██    ███████ █████   ██████      ███████ ██         ██    ██ ██    ██ ██ ██  ██ ███████ 
██    ██    ██    ██   ██ ██      ██   ██     ██   ██ ██         ██    ██ ██    ██ ██  ██ ██      ██ 
 ██████     ██    ██   ██ ███████ ██   ██     ██   ██  ██████    ██    ██  ██████  ██   ████ ███████ 
 --->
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
    <CFLOCATION URL="admin_item_WOF_bottom.cfm##movedOut" ADDTOKEN="No"> ---><!--- 
    zwei --->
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
<!--- 
██████  ███████  █████  ███████ ██    ██ ██      ████████      ██████  ██    ██ ███████ ██████  ██    ██  
██   ██ ██      ██   ██ ██      ██    ██ ██         ██        ██    ██ ██    ██ ██      ██   ██  ██  ██   
██   ██ █████   ███████ █████   ██    ██ ██         ██        ██    ██ ██    ██ █████   ██████    ████    
██   ██ ██      ██   ██ ██      ██    ██ ██         ██        ██ ▄▄ ██ ██    ██ ██      ██   ██    ██     
██████  ███████ ██   ██ ██       ██████  ███████    ██         ██████   ██████  ███████ ██   ██    ██     
                                                                  ▀▀   
 --->

<!--- DEFAULT QUERY  --->
<CFQUERY NAME="q_WOF" DATASOURCE="#application.bhsOrderInfo1#">
    DECLARE @OrderDate DATETIME = '2025-11-11';

    SELECT TOP (2000)
        m.vc_sku,
        m.vc_min,
        m.in_QOH,
        m.in_OM,

        m.pk_orderLineID,
        m.in_qty, --QOO
        m.vc_desc,
        m.dt_lineInserted,
        m.vc_opaRetail,

        m.sm_aceRetail, -- level2,
        m.sm_eachCost,
  
        -- the 3: last opaRetail/cost (date)	
        lr.last_opaRetail,
        lr.last_eachCost,
        lr.last_tuesdayOrder,

        m.vc_ahole,
        m.ch_articleStatus

    FROM dbo.tb_opaWOF AS m
    OUTER APPLY (
        SELECT TOP (1)
            COALESCE(x.vc_min,'') AS last_min,
            CASE WHEN x.in_QOH IS NULL THEN ' ' ELSE CAST(x.in_QOH AS CHAR(20)) END AS last_QOH,
            x.in_qty        AS last_in_qty,
            x.vc_opaRetail  AS last_opaRetail,
            x.sm_eachCost   AS last_eachCost,
            x.dt_tuesdayOrder AS last_tuesdayOrder
        FROM bhs_orderInfo1.dbo.tb_opaWOF AS x
        WHERE x.vc_sku = m.vc_sku
        AND x.vc_opaRetail NOT IN ('raincheck',' ','0')
        AND x.dt_tuesdayOrder < '#tuesdayOrder#'
        ORDER BY x.dt_tuesdayOrder DESC
    ) AS lr
    WHERE m.dt_tuesdayOrder = '#tuesdayOrder#'
        <!--- where view a SKU that was already inserted --->
        <CFIF IsDefined("URL.moveItToTheTop") OR alreadyInserted IS "yes">
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
            AND vc_sku = '#moveItToTheTop#'
        </CFIF>
        -- ace items only
        AND m.vc_sku IS NOT NULL
        --omit old upcs
        AND m.vc_sku <> 0
        -- only ones needing boss's input
        <CFIF SESSION.showWhatLines EQ "qtyNull">
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
                AND in_qty IS NULL
        </CFIF>
        <CFIF SESSION.showWhatLines EQ "opaRetailNull">            
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
            AND (
                    (
                        vc_opaRetail IS NULL 
                        OR 
                        LTrim(RTrim(vc_opaRetail)) = '' 
                        OR
                        vc_opaRetail = 'ask ele'
                    )
                    -- OR 
                    -- (
                    --     LTrim(RTrim(vc_opaRetail)) = '0'
                    --     AND 
                    --     in_qty > 0
                    -- )
                )
        </CFIF>
        -- no history
        <CFIF SESSION.showWhatLines EQ "noHistory">            
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
            -- AND
            --     NULLIF(LTRIM(RTRIM(vc_opaRetail)), '') IS NULL
            AND
                last_tuesdayOrder IS  NULL
        </CFIF>         
        -- need case qty entered
        <CFIF SESSION.showWhatLines EQ "needCaseQty">            
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
            AND
                NULLIF(LTRIM(RTRIM(vc_opaRetail)), '') IS NULL
            AND
                last_opaRetail LIKE '%/%'
        </CFIF>         
        -- after entering case qty
        <CFIF SESSION.showWhatLines EQ "afterEnteringCaseQty">            
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
            AND 
                vc_opaRetail NOT LIKE '%.%'
            AND
                vc_opaRetail NOT IN ('raincheck', ' ', '0')
        </CFIF>
        -- b_moved
        <CFIF SESSION.showWhatLines EQ "b_moved">        
            AND
                b_moved = 1
        <CFELSE>
            AND (m.b_moved <> 1 OR m.b_moved IS NULL)   
        </CFIF>
        <CFIF SESSION.showWhatLines EQ "askEle">
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
                AND vc_opaRetail = 'ask ele'
        </CFIF>
    ORDER BY #SESSION.desiredSorder#
</CFQUERY>
  
<!--- 
██████   █████  ████████ ███████ ███████     ██████  ██████   ██████  ██████  ██████   ██████  ██     ██ ███    ██ 
██   ██ ██   ██    ██    ██      ██          ██   ██ ██   ██ ██    ██ ██   ██ ██   ██ ██    ██ ██     ██ ████   ██ 
██   ██ ███████    ██    █████   ███████     ██   ██ ██████  ██    ██ ██████  ██   ██ ██    ██ ██  █  ██ ██ ██  ██ 
██   ██ ██   ██    ██    ██           ██     ██   ██ ██   ██ ██    ██ ██      ██   ██ ██    ██ ██ ███ ██ ██  ██ ██ 
██████  ██   ██    ██    ███████ ███████     ██████  ██   ██  ██████  ██      ██████   ██████   ███ ███  ██   ████ 
 --->                                                                                                
<CFQUERY NAME="q_tuesdays" DATASOURCE="#application.bhsOrderInfo1#">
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
        <TD STYLE="color:charcoal;font-weight:bold;padding-right:20;font-size:13px;">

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
                        Next order due on Monday,</TD>
                    <TD style="padding:2;padding-left:7;padding-bottom:1">
                        #DateFormat(nextTuesday,"mm/dd/yy")#
                        </CFOUTPUT></TD>
                  <TR>
                      <TD ALIGN=right style="padding:2">
                        Displaying order due on:</TD>
                      <TD style="padding:0;padding-left:2"><!---
                        <Span style="position:absolute;left:146px;top:37px"><IMG src=/images/WOFcover.gif></Span> --->
                        <SELECT NAME="select_tuesdays" STYLE="font-family:tahoma;font-size:11px;border:0px solid white;background-color:yellow"
                                   ONCHANGE="location.href='?thisTuesdayOrder=' + this.options[this.selectedIndex].value;this.disable = true">
                            <CFOUTPUT QUERY="q_tuesdays">
                                <OPTION STYLE="border:solid 1px white" VALUE="#DateFormat(dt_tuesdayOrder,"mm/dd/yy")#"<CFIF dt_tuesdayOrder IS tuesdayOrder> SELECTED</CFIF>>#DateFormat(dt_tuesdayOrder,"mm/dd/yy")#</OPTION>
                            </CFOUTPUT>
                        </SELECT></TD>
                      </TR>
                  </TABLE>

              </TD>
        <CFOUTPUT><!--- 
        <TD style="padding: 0px 15px;">
            <!--- new: --->&nbsp;<BR><!--- 
            <A HREF=?expiredBinTags>expired bin tags</A> --->
            <BR><BR><!--- 
            <A HREF="##">other vendors</A> --->

            </TD> --->
        <TD WIDTH="1%" NOWRAP style="padding: 0px 15px;"><!--- 
            go down to: <A HREF="##movedOut">Moved Out</A>, <A HREF="##_print">Print</A><br />
            <A HREF="admin_item_WOF_frameset.cfm" target="_top">show admin</A>&nbsp;&nbsp;&nbsp;<a href="http://www.buyhardwaresupplies.com/admin_item_WOF_bottom.cfm" target="_top">show list only</a> --->
            only show lines that need:&nbsp;
            <A HREF="?showWhatLines=qtyNull">QOO</A>&nbsp;&nbsp;
            <A HREF="?showWhatLines=opaRetailNull">opa retail</A><BR>
            <A HREF="?showWhatLines=all">show all lines</A>&nbsp;&nbsp;
            <A HREF="?showWhatLines=askEle">ask ele</A><BR>
            <SPAN style="color:gray">
                current sort: <CFOUTPUT>#SESSION.desiredSorder#</CFOUTPUT><BR>
                show what lines: <SPAN 
            <CFIF SESSION.showWhatLines NEQ "all">
                STYLE="color:red"
            </CFIF>    ><CFOUTPUT>#SESSION.showWhatLines#</CFOUTPUT> (#q_WOF.RecordCount#)</SPAN><BR>
            </SPAN>         
        </TD>
        <TD style="padding: 0px 15px;">
            
            <TABLE CELLPADDING="0" CELLSPACING="0">
                <TR>
                    <TD style="white-space:nowrap; background-color:##DDE4FF;padding: 5px 4px;">
                        ACE OUT-OF-STOCK LAST WEEK
                    </TD>
                </TR>
                <TR>
                    <TD style="white-space:nowrap; background-color:mistyrose;padding: 5px 4px;">
                        CANCELED ITEM <span style="color:red">replacement sku</span></TD>
                    </TD>
                </TR>
            </TABLE>

        </TD>
        </CFOUTPUT>
    </TR>
</TABLE>
<!--- dates table end------------------------------------------------------ --->

<CFOUTPUT>
    <CFIF IsDefined("URL.other")>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc"> </TABLE>
        <A HREF="admin_item_WOF_bottom.cfm?" STYLE="font-weight:normal;font-size:11px">(hide "other")</A>
        <BR><BR><BR><BR>
    </CFIF>
</CFOUTPUT>
<!---
████████  █████  ██████  ██      ███████             ███████ ████████  █████  ██████  ████████ 
   ██    ██   ██ ██   ██ ██      ██                  ██         ██    ██   ██ ██   ██    ██    
   ██    ███████ ██████  ██      █████   █████ █████ ███████    ██    ███████ ██████     ██    
   ██    ██   ██ ██   ██ ██      ██                       ██    ██    ██   ██ ██   ██    ██    
   ██    ██   ██ ██████  ███████ ███████             ███████    ██    ██   ██ ██   ██    ██    
 ---><BR>
<TABLE CELLPADDING="0" CELLSPACING="0" ID="id_table_main" style="display:none;">
    <!--- start top row======================================================================== --->
    <TR>
        <TD  CLASS="stickyHeader"><A HREF="?sortSKU">sku</A></TD>
        <TD  CLASS="stickyHeader">min</TD>
        <TD  CLASS="stickyHeader" TITLE="Quantity On Hand">QOH</TD>
        <TD  CLASS="stickyHeader">om</TD>
        <TD  CLASS="stickyHeader" TITLE="Quantity On Order"><A HREF="?sortQOO">QOO</A></TD>
        <TD  CLASS="stickyHeader"><A HREF="?sortDesc">desc</A></TD>
        <TD  CLASS="stickyHeader" ALIGN="center">
            date<BR>inserted<BR>
            <A HREF="?sortDateA">asc</A>
            <A HREF="admin_item_WOF_bottom.cfm?sortDateD">desc</A></TD>
        <TD  CLASS="stickyHeader" align="right">opaRetail</TD>
        <TD  CLASS="stickyHeader">min</TD>
    <CFIF tuesdayOrder GT '05/30/19'>
        <TD  CLASS="stickyHeader"  align="right" bgcolor="#FDF2D3">level2</TD>
    <CFELSE>
        <TD  CLASS="stickyHeader"  align="right" TITLE='chaged to level1 on 5/30/19' bgcolor="white">ace retail</TD>
    </CFIF>    
        <TD  CLASS="stickyHeader" align="right"><A HREF="?sortEachCost">each cost</A></TD>
        <TD  CLASS="stickyHeader" NOWRAP>last opaRetail<span style=color:blue>/cost</span> (date)</TD>
        <TD  CLASS="stickyHeader" NOWRAP><!--- <SPAN STYLE="color:red">delete</SPAN>/<BR><SPAN 
        STYLE="color:orange"><U>M</U></SPAN>ove out ---></TD>
        <TD  CLASS="stickyHeader"><A HREF="?sortAhole">ahole</A></TD>
        <TD  CLASS="stickyHeader" ALIGN="center">line<BR>#<A HREF="#top" CLASS="backToTop">top</A></TD>
    </TR>
    <!--- end top row========================================================================== --->
    <CFLOOP QUERY="q_WOF">
        <CFSET total_line = 0>

        <CFSET thisTabIndex_opaRetail = "100" & CurrentRow & "1">
        <CFSET thisTabIndex_min       = "100" & CurrentRow & "2">
        <CFSET thisTabIndex_sku       = CurrentRow & "1">
        <CFSET thisTabIndex_QOO       = CurrentRow & "2">

        <CFOUTPUT>
    <!--- start subsequent rows================================================================ --->
            <!--- for outsAndExceptions.py --->
            <cfset out      = listFind("ö,†", ch_articleStatus)>
            <cfset canceled = listFind("ç", ch_articleStatus)>
            <cfif out>
                <cfset origColor = "##DDE4FF"><!--- DEF2FF --->
            <cfelseif canceled>
                <cfset origColor = "mistyrose"><!--- lightpink --->
            <cfelse>
                <cfset origColor = "white">
            </cfif>

            <TR ONCLICK   ="this.style.backgroundColor = '##ffffc0'" 
                ondblclick="this.style.backgroundColor=this.dataset.origcolor"
                class="class_row"
                data-pk="#pk_orderLineID#" 
                data-sku="#vc_sku#"
                data-origcolor="#origColor#"
                style="background-color:#origColor#;"
            >
            <!--- SKU ----------------------------------------------------- --->
            <TD ID="id_sku#CurrentRow#"><A HREF="admin_item_WOF_top.cfm?lookup=#vc_sku#" 
                TARGET="frame_top" STYLE="color:black" 
                Xtabindex="#thisTabIndex_sku#">#vc_sku#</A></TD>
            <!--- min ----------------------------------------------------- --->
            <TD align=center>#vc_min#</TD>
            <!--- QOH ----------------------------------------------------- --->
            <TD align=center>#in_QOH#</TD>
            <!--- OM ------------------------------------------------------ --->            
            <TD STYLE="color:gray" align=center>#in_OM#</TD>

            <!--- QOO (input 1of3)----------------------------------------- --->
            <!--- send QOO to admin_WOF_ajax_insertUpdate to UPDATE in_qty 
████████  █████  ██████  ██      ███████              ██████   ██████   ██████  
   ██    ██   ██ ██   ██ ██      ██                  ██    ██ ██    ██ ██    ██ 
   ██    ███████ ██████  ██      █████   █████ █████ ██    ██ ██    ██ ██    ██ 
   ██    ██   ██ ██   ██ ██      ██                  ██ ▄▄ ██ ██    ██ ██    ██ 
   ██    ██   ██ ██████  ███████ ███████              ██████   ██████   ██████  
                                                         ▀▀                     
--->        <TD ID="id_cellWithQOO" CLASS="class_cellWithQOO">
                <!--- new; see tr for sku, pk--->                
                <input 
                    type="text"<!--- 
                    id="id_QOO#currentRow#"  --->
                    STYLE="width:28"
                    TABINDEX="#thisTabIndex_QOO#"
                    value="#in_qty#"
                    <!--- for listening for focus/blur --->
                    class="class_inputs" 
                    <CFIF Now() GT thisOrdersDeadline1055>disabled</CFIF>
                    <CFIF canceled>disabled</CFIF>
                    data-field="field_qoo"
                    >
            </TD>

            <!--- desc ---------------------------------------------------- --->
            <TD STYLE="white-space: nowrap;">#vc_desc#</TD>
            <!--- date inserted ------------------------------------------- --->
            <TD STYLE="text-align:center;font-size:10px;color:gray;white-space: nowrap;">
                #DateFormat(dt_lineInserted,"m/d")#
                #TimeFormat(dt_lineInserted,"hMMt")#</SPAN></TD>

            <!--- opaRetail (input 2of3)----------------------------------- 
████████  █████  ██████  ██      ███████              ██████  ██████   █████  ██████  ███████ ████████  █████  ██ ██      
   ██    ██   ██ ██   ██ ██      ██                  ██    ██ ██   ██ ██   ██ ██   ██ ██         ██    ██   ██ ██ ██      
   ██    ███████ ██████  ██      █████   █████ █████ ██    ██ ██████  ███████ ██████  █████      ██    ███████ ██ ██      
   ██    ██   ██ ██   ██ ██      ██                  ██    ██ ██      ██   ██ ██   ██ ██         ██    ██   ██ ██ ██      
   ██    ██   ██ ██████  ███████ ███████              ██████  ██      ██   ██ ██   ██ ███████    ██    ██   ██ ██ ███████ 
--->
            <TD ID="id_cellWithOpaRetail" CLASS="class_opaRetailAndMin" data-field='field_opaRetailTD'>
                <!--- new; see tr for sku, pk--->                
                <input 
                    type="text"
                    STYLE="width:70"
                    TABINDEX="#thisTabIndex_opaRetail#" <!--- opaRetail --->                
                    value="#vc_opaRetail#"              <!--- opaRetail --->   
                    class="class_inputs" 
                    data-field="field_opaRetail"
                    <CFIF Now() GT MDthursdayMorning_hour>disabled</CFIF>
            </TD>
            <!--- min (input 3of3)-----------------------------------------
████████  █████  ██████  ██      ███████             ███    ███ ██ ███    ██ 
   ██    ██   ██ ██   ██ ██      ██                  ████  ████ ██ ████   ██ 
   ██    ███████ ██████  ██      █████   █████ █████ ██ ████ ██ ██ ██ ██  ██ 
   ██    ██   ██ ██   ██ ██      ██                  ██  ██  ██ ██ ██  ██ ██ 
   ██    ██   ██ ██████  ███████ ███████             ██      ██ ██ ██   ████ 
 --->
            <TD>
                <input 
                    type="text"
                    STYLE="width:18;text-align:center"  
                    TABINDEX="#thisTabIndex_min#"       <!--- MIN --->                
                    value="#vc_min#"                    <!--- MIN --->   
                    class="class_inputs" 
                    data-field="field_min"
                    <CFIF Now() GT MDthursdayMorning_hour>disabled</CFIF>
            </TD>

            <!--- make level2 (formerly ace retail, level1 ) the opaRetail 
████████  █████  ██████  ██      ███████             ██      ███████ ██    ██ ███████ ██      ██████       ██████  ██████  ██████  ██    ██ 
   ██    ██   ██ ██   ██ ██      ██                  ██      ██      ██    ██ ██      ██           ██     ██      ██    ██ ██   ██  ██  ██  
   ██    ███████ ██████  ██      █████   █████ █████ ██      █████   ██    ██ █████   ██       █████      ██      ██    ██ ██████    ████   
   ██    ██   ██ ██   ██ ██      ██                  ██      ██       ██  ██  ██      ██      ██          ██      ██    ██ ██         ██    
   ██    ██   ██ ██████  ███████ ███████             ███████ ███████   ████   ███████ ███████ ███████      ██████  ██████  ██         ██    
 --->
            <!--- level2 (formerly ace retail, level1)--------------------- --->
            <TD 
                bgcolor="##FDF2D3"
                <CFIF Now() LT MDthursdayMorning_hour>
                    CLASS="TDmoney" 
                    data-field="field_level2"
                </CFIF>
                >#DecimalFormat(sm_aceRetail)#</TD>

            <!--- eachCost ----------------------------- --->
            <TD CLASS="TDmoney">#cleanFormat(sm_eachCost)#</TD>

            <!--- last retail/cost/date------------------------------------ 
████████  █████  ██████  ██      ███████             ██       █████  ███████ ████████     ██████  ███████ ████████  █████  ██ ██      
   ██    ██   ██ ██   ██ ██      ██                  ██      ██   ██ ██         ██        ██   ██ ██         ██    ██   ██ ██ ██      
   ██    ███████ ██████  ██      █████   █████ █████ ██      ███████ ███████    ██        ██████  █████      ██    ███████ ██ ██      
   ██    ██   ██ ██   ██ ██      ██                  ██      ██   ██      ██    ██        ██   ██ ██         ██    ██   ██ ██ ██      
   ██    ██   ██ ██████  ███████ ███████             ███████ ██   ██ ███████    ██        ██   ██ ███████    ██    ██   ██ ██ ███████ 
--->
            <TD NOWRAP ID="id_lastRetail#CurrentRow#" class="TDlastRetail">
                <cfif last_tuesdayOrder IS ''>
                    no history
                <cfelse>
                        <cfset dateFormatted = dateFormat(last_tuesdayOrder, "m/d/yy")>
                        <cfset costFormatted = decimalFormat(last_eachCost)>
                        <span style=" white-space: nowrap;">#last_opaRetail#<span style=color:blue>/#costFormatted#</span> (#dateFormatted#)</span>
                </cfif></TD>
            <!--- delete/move --------------------------------------------- --->
            <TD ALIGN="center">
                <!--- keeped deletes for now, to go back and fix bad SKUs, like 1501949 --->
                <A  <CFIF Now() GT thisOrdersDeadline1055>
                        HREF="javascript:void(0)" 
                    <cfelse>
                        HREF="?moveOut=#pk_orderLineID###currentOrder#CurrentRow#" 
                        ID="id_M" CLASS="class_M"
                        data-field="field_M"
                    </CFIF>
                    STYLE="font-weight:bold;color:orange" 
                    >M</A></TD>
            <!--- ahole --------------------------------------------------- --->
            <TD NOWRAP>#vc_ahole#</TD>
            <!--- line # -------------------------------------------------- --->
            <TD ALIGN="center">#CurrentRow#</TD><!--- 
            <TD><CFIF ch_articleStatus NEQ "A" AND ch_articleStatus NEQ "A">#ch_articleStatus#</CFIF></TD> --->
        </TR>
        <DIV  CLASS="id_11thRow" ID="id_11thRow" style="position:absolute;left:100px;top:450;color:blue;background-color:white;z-index:2">
            the rest of the table will load shortly....
        </DIV>
        </CFOUTPUT>
        <CFIF CurrentRow EQ 10>
            <CFIF Now() GT MDthursdayMorning_hour>    <!--- 
                <SCRIPT>
                    $('input[type="text"]').prop("disabled", true);
                    $('.class_cellWithQOO,.class_opaRetailAndMin,.class_M').click(function(){ 
                        alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   "
                               + "YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
                        return false; //for link only
                    });
                </SCRIPT> --->
            <CFELSEIF Now() GT thisOrdersDeadline1055><!--- 
                <SCRIPT>
                    $('.textBox_smallQOO').prop("disabled", true);
                    $('.class_cellWithQOO,.class_M').click(function(){ 
                        alert(":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::\n:::::::::   "
                               + "YO! You can't edit a past order! :::::::::\n:::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::");
                        return false; //for link only
                    });
                </SCRIPT> --->
            </CFIF>    
            <SCRIPT>
                // $('.id_oneSec').hide();
                $('#id_table_main').show();
            </SCRIPT>
            <CFFLUSH>
        </CFIF>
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
        <CFELSE>
        </CFIF>
    </CFIF> 
</TABLE>
<DIV style="padding:2"></DIV>
&nbsp;&nbsp;
<A HREF="#top">back to top</A>
  &nbsp;&nbsp; <A HREF="?showWhatLines=noHistory">noHistory</A>
  &nbsp;&nbsp; <A HREF="?showWhatLines=needCaseQty">needCaseQty</A>
  &nbsp;&nbsp; <A HREF="?showWhatLines=afterEnteringCaseQty">afterEnteringCaseQty</A>
  &nbsp;&nbsp; <A HREF="?showWhatLines=b_moved">b_moved</A>
<BR><BR>
</BODY>

<CFOUTPUT><PRE>
    now                      : #Now()#
    tuesdayOrder             : #tuesdayOrder#
    1 thisOrdersDeadline     : #thisOrdersDeadline#|11a on "tue"
    1 MDthursdayMorning_day  : #MDthursdayMorning_day#|2 days after "tue": "thu"
    2 MDthursdayMorning_hour : #MDthursdayMorning_hour#|3p "wed" afternoon: print MD
    2 thisOrdersDeadline1055 : #thisOrdersDeadline1055#|1055a
</CFOUTPUT>
<SCRIPT>
    // $('.id_oneSec').hide();
    $('#id_table_main').show();
    $('#id_11thRow').hide();//this one doesn't seem to work
    $('.id_11thRow').hide();
</SCRIPT>