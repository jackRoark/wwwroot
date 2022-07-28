<!--- ==========================================================================

Template:           dropCreate_tb_detail5_admin.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               Tony 12/08/16 5:40P Thursday 

Description:        creates sku-only (w/ its status) list for admin2.0 (updateFrom_qtysDesc.cfm)
                    which omits classesNotUsed, qty prohibits listing, already 
                    processed, etc.

Notes:              from these scratch files:
                    delete classes not used from tb_detail4.sql
                    select into from.sql
                    dropCreate_tb_detail4.cfm
                    fixSpeed_admin2.0.sql
                    fixSpeed_admin2.0b.sql

                    see also:  "admin 2.0" google doc (https://goo.gl/CNmAhZ)                  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>tb_5a</TITLE>
<STYLE>BODY{font-family: verdana}</STYLE>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_5a</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<CFIF IsDefined("URL.go")>
    might take as long as <!--- 60 seconds --->2 min...<BR>
    start: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
    <CFFLUSH>

    <CFSETTING requestTimeOut = "3000">   

    <CFSET date_today    = DateFormat(Now(),'m/d/yy')>
    <CFSET date_backSome = DateFormat(DateAdd("D",-20,date_today),'m/d/yy')>
    <CFQUERY NAME="srsi_dropCreate" DATASOURCE="#application.bhs_inventory1#">

        IF OBJECT_ID('dbo.tb_detail5_admin ', 'U') IS NOT NULL
        DROP TABLE tb_detail5_admin 

        CREATE TABLE tb_detail5_admin (
            vc_sku      varchar(7),
            ch_status      char(7)
        )


        INSERT INTO tb_detail5_admin (vc_sku)

        SELECT vc_sku
        FROM tb_temp_whatTOList

--         WHERE        
        
--         -- exclude from tb5a (in addition to what was excluded in WTL, which was br Hr Hs )
--         vc_sku NOT IN (
--             SELECT in_aceNumber
--             FROM    tb_canceledNew_admin
--             WHERE ch_status IN (
--               --  'Hc',   --becasue wadda ya gonna update a canceled for?-->because we need to update tbu
-- --/*done in WTL*/ 'Hh', --all set
--                   'Hl'--, 
-- --/*done in WTL*/ 'Hr',
--   /*done in WTL*/ 'Hs', --working on these--done working on these
-- --/*done in WTL*/ 'ld', 
-- --/*done in WTL*/ 'ud',
--                 --'c2', why was it there if it hasn't been turned into an Hc yet?
-- --/*done in WTL*/ 'cd', --I think it was meant to be 'cd' so I added it
-- --/*done in WTL*/ 'br'  --had forgotten this one
--             ) 
                                                                               
--             -- give skips time to get fixed (not less than 20 days old)
--             -- OR dt_dateUpdated > '<CFOUTPUT>#date_backSome#</CFOUTPUT>'
--         )
--         --10/21/19 3:25P Monday
--         -- everything's turning into an Hl or Hs now anyway, so everything should get checked
--         -- so exclude Hs here too?
--         -- 10/30/19 10:21A Wednesday -->no, because Hs is all set now, after coming from tb_uom 
--         --with ch_restrictedNot = 'N'

        WHERE NOT EXISTS(

        SELECT in_aceNumber
        FROM    tb_canceledNew_admin
        WHERE ch_status IN (
              'Hl', 
              'Hs'
        ) 
        AND tb_temp_whatTOList.vc_sku =  tb_canceledNew_admin.in_aceNumber
            
        )

        -- now put in their corresponding statuses
        UPDATE     tb_detail5_admin        
        SET        tb_detail5_admin.ch_status = tb_canceledNew_admin.ch_status
        FROM       tb_detail5_admin
        INNER JOIN tb_canceledNew_admin
                ON tb_detail5_admin.vc_sku = tb_canceledNew_admin.in_aceNumber
    </CFQUERY>

    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_detail5_admin
    </CFQUERY>
    end: <CFOUTPUT>#now()#</CFOUTPUT>)<BR>
    <TEXTAREA 
        style="font-family: verdana;font-size:16px;overflow:hidden;border:3px solid purple;background-color:violet"
        rows="2" cols="40" 
        onclick="this.select()" 
        readonly>
 total rows in tb_5a are: <CFOUTPUT>#q_success.numberOfRows#</CFOUTPUT>  (13)
 (this is the total in admin2.0 for today)
    </TEXTAREA><BR>


   <BR><BR><BR><BR><A HREF="<CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT>"><SPAN style=font-size:8px;color:gray>(start over)</SPAN></A>

<CFELSE>
    drop/create tb_detail5_admin, and fill it<BR><BR>
    <A HREF="?go"><B>Process tb_5a</B></A>
</CFIF>


<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SCRIPT>
    $("a").click(function (e) {
        // e.preventDefault();
        // $("a").html("please wait :-)");
        // $("a").css('color', 'red');
        
        if(clicked===false){
           clicked=true;
        }else{
            $("a").html("please wait :-)");
            $("a").css('color', 'red');
           e.preventDefault();
        }
    });
</SCRIPT>   

