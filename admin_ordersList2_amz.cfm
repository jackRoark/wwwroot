<!--- ==========================================================================

Template:           admin_ordersList2_amz.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2009  

Description:        

Notes:              from admin_ordersList.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="URL.filter" DEFAULT="none" TYPE="string">
<CFPARAM NAME="URL.daysBack" DEFAULT="7">
<CFPARAM NAME="URL.expeditedOnly" DEFAULT="no">



<CFIF URL.filter IS "actionNeeded" OR URL.filter IS "checkTransit" OR  URL.filter IS "doClaim">
    
    <!--- seller central and order details--->
    <CFQUERY NAME="q_SCandDetails" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_sellerCentralOrders, tb_orderDetails
        WHERE tb_sellerCentralOrders.ch_AmazonOrderID =  tb_orderDetails.vc_orderNumber
        <CFIF URL.filter IS "actionNeeded">
            AND tb_orderDetails.b_actionNeeded = 1
        <CFELSEIF URL.filter IS "checkTransit">
            AND tb_orderDetails.b_checkTransit = 1
        <CFELSEIF URL.filter IS "doClaim">
            AND tb_orderDetails.b_doClaim = 1 AND tb_orderDetails.b_claimDone = 0
        <CFELSE>
            AND tb_orderDetails.b_closed = 0
        </CFIF>
    </CFQUERY>
    
<CFELSE>
    
    
    <CFQUERY NAME="q_SCandDetails" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT *
        FROM tb_sellerCentralOrders
        WHERE tb_sellerCentralOrders.ch_AmazonOrderID NOT IN (
                    SELECT vc_commentsStorePON
                    FROM tb_specialOrderListings
        )
        AND tb_sellerCentralOrders.ch_AmazonOrderID NOT IN (
                        SELECT tb_orderDetails.vc_orderNumber
                        FROM tb_orderDetails
                        WHERE b_closed = 1
                        
        )
        ORDER BY pk_sellerCentralOrderID DESC
    </CFQUERY>
</CFIF>
    

<STYLE>
    BODY{margin:0 0 0 0}
    TD,A,.s{font-family:tahoma, verdana;font-size:10px;color:black;text-decoration:none}
    A:hover{color:red}
    .dots{;position:relative;left:4}
    .columnHeaders{text-decoration:none}
    A.columnHeaders:hover{color:red}
</STYLE>
<SPAN CLASS="s" STYLE="color:green;">
filter:<BR><B><CFOUTPUT>#URL.filter#</CFOUTPUT></B></SPAN><BR>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <!---order placed--->
    	<TD ALIGN="center" TITLE="order placed">o<BR>p</TD>
        <!---check transit--->
    	<TD ALIGN="center"><xA HREF="?filter=checkTransit&daysBack=30" TITLE="check transit">c<BR>t</A></TD>
        <!---action needed--->
    	<TD ALIGN="center"><xA HREF="?filter=actionNeeded&daysBack=90" TITLE="action needed">a<BR>n</A></TD>
        <!---check statement--->
    	<TD ALIGN="center"><xA HREF="?filter=checkStatement&daysBack=120" TITLE="check statement">c<BR>s</A></TD>
        <!---completed--->
    	<TD ALIGN="center" TITLE="completed/closed">c</TD>
    </TR>


        <CFLOOP QUERY="q_SCandDetails">
            <CFQUERY NAME="q_prderDetails" DATASOURCE="#application.bhsOrderInfo1#">
                SELECT * 
                FROM tb_orderDetails
                WHERE vc_orderNumber = '#ch_AmazonOrderID#'
            </CFQUERY>
<CFOUTPUT>            
            <TR ID="currentRow#ch_AmazonOrderID#1" BGCOLOR="<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
                ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#ch_AmazonOrderID#2').style.backgroundColor = 'ffffc0';" 
                ONDBLCLICK="this.style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';getElementById('currentRow#ch_AmazonOrderID#2').style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
                <TD COLSPAN="5" ALIGN="center" NOWRAP><SPAN STYLE="color:gray">#CurrentRow#</SPAN>
                    <CFSET date_order = Left(ch_OrderPostedDate,10)>
                    <CFIF DateFormat(date_order, "ddd") IS "Thu">
                        R
                    <CFELSEIF DateFormat(date_order, "ddd") IS "Sun">
                        U
                    <CFELSE>
                        #Left(DateFormat(date_order, "ddd"),1)#
                    </CFIF><!--- 
                    #DateFormat(dateOrder, "mm/dd")# --->
                    #DateFormat(date_order,"mm/dd")#
                    <A HREF="admin_orders.cfm?thisinvoiceNumber=#ch_AmazonOrderID#" 
                    TARGET="frame_admin">#Left(RemoveChars(ch_AmazonOrderID,1,4),4)#</A></TD>
            </TR>
            <TR ID="currentRow#ch_AmazonOrderID#2" BGCOLOR="<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
                ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#ch_AmazonOrderID#1').style.backgroundColor = 'ffffc0';" 
                ONDBLCLICK="this.style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';getElementById('currentRow#ch_AmazonOrderID#1').style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
                <!---order placed--->
            	<TD STYLE="color:<CFIF q_prderDetails.b_orderPlaced EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="order placed">
                    <LI CLASS="dots" TITLE="order placed"></TD>
                <!---check transit--->
            	<TD STYLE="color:<CFIF q_prderDetails.b_checkTransit EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="check transit">
                    <LI CLASS="dots"></TD>
                <!---action needed--->
            	<TD STYLE="color:<CFIF q_prderDetails.b_actionNeeded EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="action needed">
                    <LI CLASS="dots"></TD>
                <!---do claim --->
            	<TD STYLE="color:<CFIF q_prderDetails.b_checkStatement EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="do claim">
                    <LI CLASS="dots"></TD>
                <!--- closed --->
            	<TD STYLE="color:<CFIF q_prderDetails.b_closed EQ 1>green<CFELSEIF q_prderDetails.b_closed NEQ 1 AND q_prderDetails.b_orderPlaced EQ 1>red<CFELSE>ffffc0</CFIF>" TITLE="closed/completed">
                    <LI CLASS="dots"></TD>
            </TR>
            </CFOUTPUT>
        </CFLOOP>
</TABLE>
<CFOUTPUT>#q_SCandDetails.RecordCount#</CFOUTPUT>
<BR><BR>