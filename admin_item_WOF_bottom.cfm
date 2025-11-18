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

<CFSET MDthursdayMorning_day   = DateAdd("d",2 ,tuesdayOrder)><!--- 2 days after tue: thu --->
<CFSET MDthursdayMorning_hour  = DateAdd("h",8 ,MDthursdayMorning_day)><!--- 8a thu morning: print MD -->changed it to 5a --->
<CFSET thisOrdersDeadline1055  = DateAdd("n",-5,thisOrdersDeadline)><!--- 1055a on tue --->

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
<!---         font-size: 1.5em; --->
        font-size: 18px;
        border-radius: 3px;
        z-index: 2000;         /* sits above everything */
    }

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
    // QOO ---------------------------------------------------------------------
    $(document).ready(function() {
        // listen for ...
        $(".class_inputs").on("focus", fn_focusActions);
        $(".class_inputs").on("blur" , fn_blurActions);


        <CFIF Now() GT MDthursdayMorning_hour>
            $('input[type="text"]').prop("disabled", true);
            $("[data-field='field_level2'], [data-field='field_opaRetail'], [data-field='feld_min']")
                .off("click", fn_clickActions)
                .on("click", function(e) {
                    e.preventDefault();
                    // remove any existing error banner
                    $("#error-banner").remove();
                    // create and insert a new banner at the top of the body
                    $("body").prepend(
                        "<div id='error-banner'>Too late to edit.<BR>Bin tags were already printed.</div>"
                        "<div id='error-banner'>Too late to edit.<BR>Order already placed.</div>"
                    );
                    // optional: auto-remove after 3 seconds
                    setTimeout(() => $("#error-banner").fadeOut(300, function() {
                        $(this).remove();
                    }), 3000);
            });
        <CFELSEIF Now() GT MDthursdayMorning_hour>
        <CFELSE>
            $("[data-field='field_level2']").on("click", fn_clickActions);
        </CFIF>




    });

    function fn_clickActions(){
        const $row = $(this).closest("tr.class_row[data-pk]");
        const thisSKU  = $row.data("sku");
        const thisField= $(this).data("field");

        console.log("fn_clickActions::", thisSKU, "thisField::", thisField);

        window.parent.frames["frame_top"].location.href = `admin_item_WOF_top.cfm?lookup=${thisSKU}`;
        
        // Grab the text from the span with data-field="opaRetailValue"
        const thisLevel2 = $row.find("[data-field='field_level2']").text().trim();
        // Set that value into the opaRetail input
        $row.find("[data-field='field_opaRetail']").val(thisLevel2);

        $row.find("[data-field='field_opaRetail']").css({"border":"1px solid green", "background-color":"lightgreen"});
        $row.find("[data-field='feld_min']").css({"outline": "none", "background-color":"yellow"});
        $row.find("[data-field='field_min']").select();
        $row.find("[data-field='field_min']").focus();
    }
    function fn_focusActions(){
        const $row = $(this).closest("tr.class_row[data-pk]");
        // const pk   = $row.data("pk");
        const thisSKU  = $row.data("sku");
        const thisField= $(this).data("field");

        console.log("fn_focusActions__sku::", thisSKU, "thisField::", thisField);

        window.parent.frames["frame_top"].location.href = `admin_item_WOF_top.cfm?lookup=${thisSKU}`;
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
            console.log("Blur on field_qoo payload::", payload);
            $(this).css({"border":"1px solid green", "background-color":"lightgreen"});
            function_ajaxUpdate(payload)
        } else if (thisField === "field_opaRetail") {
            console.log("Blur on field_opaRetail field:", thisPK, thisSKU);
        } else if (thisField === "field_min") {
            const thisOpaRetail = $row.find("[data-field='field_opaRetail']").val();
            const thisMin       = $row.find("[data-field='field_min']").val();
            const payload = {
                    json_pk: thisPK,
                    json_opaRetail: thisOpaRetail,
                    json_min: thisMin
                }
            console.log("Blur on field_min, payload::", payload);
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
    <BODY ONLOAD=refreshAt(10,55,0)>
</CFIF>    
<CFIF DatePart("w", Now()) EQ thu>
    <BODY ONLOAD=refreshAt(8,00,0)>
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

    SELECT TOP (1000)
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

        m.vc_ahole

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
        AND (m.b_moved <> 1 OR m.b_moved IS NULL)
        <!--- where view a SKU that was already inserted --->
        <CFIF IsDefined("URL.moveItToTheTop") OR alreadyInserted IS "yes">
            AND vc_sku = '#moveItToTheTop#'
        </CFIF>
        -- ace items only
        AND m.vc_sku IS NOT NULL
        --omit old upcs
        AND m.vc_sku <> 0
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
        <CFOUTPUT>
        <TD nowrap align=center>
            <!--- new: --->&nbsp;<BR><!--- 
            <A HREF=?expiredBinTags>expired bin tags</A> --->
            <BR><BR>
            <A HREF="##">other vendors</A></TD>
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
 --->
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
<!--- lock past orders' tables--------------------------------------------- --->
<!--- thisOrdersDeadline = tuesdayOrder + 11a --->
<!--- moved to top --->

<!--- only show this for past orders, to prevent editing before they get switched 
off --->
<CFIF Now() GT thisOrdersDeadline1055>
    <DIV CLASS="id_oneSec" Xstyle="display:none;">one sec...</DIV>
</CFIF>
<TABLE CELLPADDING="0" CELLSPACING="0" ID="id_table_main" style="display:none;">
    <!--- start top row======================================================================== --->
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
        <TD align="right">opaRetail</TD>
        <TD>min</TD>
    <CFIF tuesdayOrder GT '05/30/19'>
        <TD  align="right" bgcolor="#FDF2D3">level2</TD>
    <CFELSE>
        <TD  align="right" TITLE='chaged to level1 on 5/30/19' bgcolor="white">ace retail</TD>
    </CFIF>    
        <TD align="right"><A HREF="?sortEachCost">each cost</A></TD>
        <TD NOWRAP>last opaRetail<span style=color:blue>/cost</span> (date)</TD>
        <TD NOWRAP><!--- <SPAN STYLE="color:red">delete</SPAN>/<BR><SPAN 
        STYLE="color:orange"><U>M</U></SPAN>ove out ---></TD>
        <TD><A HREF="?sortAhole">ahole</A></TD>
        <TD ALIGN="center">line<BR>#</TD><!--- 
        <TD>canceled?</TD> --->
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
            <TR ONCLICK   ="this.style.backgroundColor = 'ffffc0'" 
                ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'" 
                class="class_row"
                data-pk="#pk_orderLineID#" 
                data-sku="#vc_sku#"
            <CFIF vc_ahole EQ "was in 12/20">
                STYLE = "background-color:rgb(247, 202, 235);"
            <CFELSEIF IsDefined("FORM.hidden_sku_add") AND CurrentRow EQ 1>
                STYLE = "background-color:##ffffc0;"
            </CFIF>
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
                    <!--- disabled --->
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
            <TD ID="id_cellWithOpaRetail" CLASS="class_opaRetailAndMin">
                <!--- new; see tr for sku, pk--->                
                <input 
                    type="text"
                    STYLE="width:70"
                    TABINDEX="#thisTabIndex_opaRetail#" <!--- opaRetail --->                
                    value="#vc_opaRetail#"              <!--- opaRetail --->   
                    class="class_inputs" 
                    data-field="field_opaRetail"
                    <!--- disabled --->>         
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
                    <!--- disabled --->>
            </TD>

            <!--- level2 (formerly ace retail, level1)--------------------- --->
            <TD CLASS="TDmoney" TITLE="Click to accept 'level2' as opa retail."
                bgcolor="##FDF2D3"
                data-field="field_level2">#DecimalFormat(sm_aceRetail)#</TD>

            <!--- make level2 (formerly ace retail, level1 ) the opaRetail 
████████  █████  ██████  ██      ███████             ██      ███████ ██    ██ ███████ ██      ██████       ██████  ██████  ██████  ██    ██ 
   ██    ██   ██ ██   ██ ██      ██                  ██      ██      ██    ██ ██      ██           ██     ██      ██    ██ ██   ██  ██  ██  
   ██    ███████ ██████  ██      █████   █████ █████ ██      █████   ██    ██ █████   ██       █████      ██      ██    ██ ██████    ████   
   ██    ██   ██ ██   ██ ██      ██                  ██      ██       ██  ██  ██      ██      ██          ██      ██    ██ ██         ██    
   ██    ██   ██ ██████  ███████ ███████             ███████ ███████   ████   ███████ ███████ ███████      ██████  ██████  ██         ██    
 --->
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
                <A HREF="?moveOut=#pk_orderLineID###currentOrder#CurrentRow#" STYLE="font-weight:bold;color:orange" 
                TITLE="Move out of this week's order, but don't delete from database" ID="id_M" CLASS="class_M">M</A></TD>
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
go to top of: <A HREF="<!--- admin_item_WOF_bottom.cfm --->#top">Current Order</A><BR><BR>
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