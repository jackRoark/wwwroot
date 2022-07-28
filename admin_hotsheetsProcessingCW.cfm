<!--- ==========================================================================

Template:           admin_hotsheetsProcessingCW.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/28/2005 

Description:        admin for un-live-ing canceled items currently in tb_detail

Notes:              to replace admin_hotsheetsProcessing.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFQUERY NAME="q_totalCWs" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM  tb_canceledNew_admin    
    WHERE ch_status = 'cw' 
    AND in_aceNumber IN (
                    SELECT stk_num 
                    FROM tb_detail
                    )
</CFQUERY>
<CFQUERY NAME="q_totalCWsInCarts" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM  tb_canceledNew_admin    
    WHERE ch_status = 'cw' 
    AND in_aceNumber IN (
                    SELECT in_item_id
					FROM bhs_cart1.dbo.tb_orders
					WHERE  in_status_id = 1
                    )
</CFQUERY>
<CFSET totalCWs         = q_totalCWs.RecordCount>
<CFSET list_CWs         = QuotedValueList(q_totalCWs.in_aceNumber)>
<CFSET totalCWsInCarts  = q_totalCWsInCarts.RecordCount>
<CFSET list_CWsInCarts  = QuotedValueList(q_totalCWsInCarts.in_aceNumber)>

<HEAD>
    <STYLE>
        BODY,TD,INPUT{font-family:verdana;font-size:11px;margin:10,10,5,10}
    </STYLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <TITLE>CN - CW</TITLE>
    <SCRIPT>
        self.resizeTo(614,1010);
        self.moveTo(0,0);
    </SCRIPT>
</HEAD>
<BR>
<SPAN CLASS="header">Canceled/New Admin - CW<BR></SPAN>
<A HREF="admin_hotsheetsProcessingCW.cfm"><B STYLE=color:red>CW</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?">NW (virgins)</A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?newWaitingNonVirgin">NW (non-virgins)</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?oldImages">OI</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?oneQuote" >OQ</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?lowestSellable">LS</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?verifyInfo">VI</B></A>&nbsp;
<A HREF="admin_hotsheetsProcessingNW.cfm?newNow">NN</B></A>&nbsp;
<A HREF="javascript:alert('coming soon');">EL</B></A>&nbsp;
<DIV STYLE="padding:10"></DIV>
<CFIF IsDefined("URL.go")>
    <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_detail_newDeleted                    
        SELECT *
        FROM  tb_detail
        WHERE stk_num IN (#Replace(list_CWs,"''","'","ALL")#)
        
        DELETE 
        FROM  tb_detail
        WHERE stk_num IN (#Replace(list_CWs,"''","'","ALL")#)
        
        UPDATE tb_canceledNew_admin
        SET dt_dateUpdated = #CreateODBCDateTime(Now())#,
        ch_status = 'cd',
        vc_reasonDeleted = 'admin_hotsheetsProcessingCW.cfm'
        WHERE in_aceNumber IN (#Replace(list_CWs,"''","'","ALL")#)
        
        DELETE        
        FROM bhs_cart1.dbo.tb_orders
        WHERE in_item_id  IN (#Replace(list_CWs,"''","'","ALL")#)
        AND in_status_id = 1
    </CFQUERY>
    <SPAN STYLE="color:green">
        The following <B><CFOUTPUT>#totalCWs#</CFOUTPUT></B> items 
        have been deleted from BHS and now have a status of canceled/deleted (cd):
        <CFOUTPUT>#Replace(list_CWs,"','","<BR>","ALL")#</CFOUTPUT>
        <br /><br />
        The following <B><CFOUTPUT>#totalCWsInCarts#</CFOUTPUT></B> items 
        have been deleted from carts:    
        <CFOUTPUT>#Replace(list_CWsInCarts,"','","<BR>","ALL")#</CFOUTPUT>
    </SPAN><BR><BR>
    <CFQUERY NAME="q_totalCWs2" DATASOURCE="#application.bhs_inventory1#">
        SELECT *
        FROM  tb_canceledNew_admin    
        WHERE ch_status = 'cw' 
        AND in_aceNumber IN (
                        SELECT stk_num 
                        FROM tb_detail
                        )
    </CFQUERY>
	<CFQUERY NAME="q_totalCWsInCarts2" DATASOURCE="#application.bhs_inventory1#">
	    SELECT *
	    FROM  tb_canceledNew_admin    
	    WHERE ch_status = 'cw' 
	    AND in_aceNumber IN (
	                    SELECT in_item_id
	                    FROM bhs_cart1.dbo.tb_orders
	                    WHERE  in_status_id = 1
	                    )
	</CFQUERY>
    <CFSET totalCWs         = q_totalCWs2.RecordCount>
    <CFSET totalCWsInCarts  = q_totalCWsInCarts2.RecordCount>
</CFIF>

There are currently <B><CFOUTPUT>#totalCWs#</CFOUTPUT></B> items live on BHS that according 
to hotsheets, are now canceled (cw), <B><CFOUTPUT>#totalCWsInCarts#</CFOUTPUT></B> of which
are in carts.
<BR><BR>

<CFIF totalCWs GT 0>
    Delete them from BHS live and carts.............. (coming soon) <!--- <A HREF="?go">now</A> --->.
<CFELSE>
    (No action needed.)
</CFIF><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR>
<HR>
go to the OLD <A HREF="admin_hotsheetsProcessing.cfm">CW</A> to update or delete a single item.
