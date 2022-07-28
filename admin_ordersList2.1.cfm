<!--- ==========================================================================

Template:           admin_ordersList2.1.cfm
from:               admin_ordersList2.0.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rak
Date:               4/06/19 10:07A Saturday

Description:        get orders from each of the different dBs and put all 
                    together in a virtual query, then use it for list

Notes:              from admin_ordersList2.cfm

                    replaced query-of-query method with INNER JOIN, then, 
                    for more than one dB, just use a UNION
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="URL.filter" DEFAULT="none" TYPE="string">
<CFPARAM NAME="URL.daysBack" DEFAULT="100">
<CFPARAM NAME="URL.expeditedOnly" DEFAULT="no">

<CFQUERY NAME="q_allInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT TOP #URL.daysBack# 
        Receipt_ID                     AS 'invoiceNumber',
        CAST(date_entered as datetime) AS 'dateOrder'    ,
        ShippingMethodId               AS 'expeditedQ'   , 
        * --all the rest from tbo
    FROM 
        tb_ordersRak tbr
    LEFT JOIN
        tb_orderDetails tbo
    ON 
        tbr.Receipt_ID = tbo.vc_orderNumber
    WHERE 1=1<!--- 
    <CFIF URL.filter IS "openOnly">
        AND b_closed <> 1
    </CFIF>   --->
    <CFSWITCH EXPRESSION = "#URL.filter#">
        <CFCASE VALUE="openOnly">
            AND (b_closed <> 1 OR b_closed IS NULL)
        </CFCASE>
        <CFCASE VALUE="doClaim">
            AND b_doClaim = 1
        </CFCASE>
        <CFCASE VALUE="checkStatement">
            AND b_checkStatement = 1 AND b_statementChecked <> 1
        </CFCASE>
        <CFCASE VALUE="actionNeeded">
            AND b_actionNeeded = 1
        </CFCASE>
        <CFCASE VALUE="checkTransit">
            AND b_checkTransit = 1
        </CFCASE>
        <CFCASE VALUE="refundIssued">
            AND b_refundIssued = 1
        </CFCASE>
        <CFCASE VALUE="none">
        </CFCASE>
        <CFDEFAULTCASE>
        </CFDEFAULTCASE>  
    </CFSWITCH><!--- /*
        <CFIF (URL.filter EQ "none") 
              OR (URL.filter IS "openOnly"         AND q_details.b_closed NEQ 1) 
              OR (URL.filter IS "doClaim"          AND q_details.b_doClaim IS 1 AND q_details.b_claimDone NEQ 1)
              OR (URL.filter IS "checkStatement"   AND q_details.b_checkStatement IS 1 AND q_details.b_statementChecked NEQ 1)
              OR (URL.filter IS "actionNeeded"     AND q_details.b_actionNeeded IS 1)
              OR (URL.filter IS "checkTransit"     AND q_details.b_checkTransit IS 1)
              OR (Left(invoiceNumber,4) NEQ '5000' AND Left(invoiceNumber,4) NEQ '058-' AND URL.filter IS "scOnly")
        >*/ --->
    <CFIF isDefined("URL.special")>
        AND Receipt_ID IN(

        '0051969-200618-1942401239',
        '0051969-200618-1652025010',
        '0051969-200618-1445211455',
        '0051969-200618-1433092347',
        '0051969-200618-1424048440',
        '0051969-200613-1533589691'

        )
    </CFIF>    
    ORDER BY dateOrder DESC
</CFQUERY>

<STYLE>
    BODY{margin:0 0 0 0}
    TD,A,.s{font-family:tahoma, verdana;font-size:10px;color:black;text-decoration:none}
    A:hover{color:red}
    .dots{;position:relative;left:4}
    .columnHeaders{text-decoration:none}
    A.columnHeaders:hover{color:red}
</STYLE>
<SPAN CLASS="s" STYLE="color:green">
    # orders#: <CFOUTPUT>#URL.daysBack#</CFOUTPUT><BR>
    filter: <CFOUTPUT>#URL.filter#</CFOUTPUT><BR>
    expeditedOnly: <CFOUTPUT>#URL.expeditedOnly#</CFOUTPUT></SPAN><BR>
        <A HREF="?filter=openOnly">open only</A><BR><!--- 
        <A HREF="?filter=openOnly&expeditedOnly=yes" STYLE="color:red;font-weight:bold">expeditedOnly</A><BR> --->
        <A HREF="?filter=doClaim&daysBack=30">doClaim<BR><!--- 
        <A HREF="?filter=scOnly&daysBack=30">scOnly<BR> --->
        <A HREF="?filter=refundIssued&daysBack=500">refundIssued<BR>
        # of orders:
        <A HREF="?daysBack=1">1</A>
        <A HREF="?daysBack=7">7</A>
        <A HREF="?daysBack=14">14</A>
        <A HREF="?daysBack=30">30</A>
        <A HREF="?daysBack=60">60</A>
        <A HREF="?daysBack=1000">1000</A><!---
        <A HREF="?daysBack=120">120</A>
        <A HREF="?daysBack=all">all</A>---><BR>
        <A HREF="?special">special</A>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <!---order placed--->
        <TD ALIGN="center" TITLE="order placed">o<BR>p</TD>
        <!---check transit--->
        <TD ALIGN="center"><A HREF="?filter=checkTransit&daysBack=30" TITLE="check transit">c<BR>t</A></TD>
        <!---action needed--->
        <TD ALIGN="center"><A HREF="?filter=actionNeeded&daysBack=90" TITLE="action needed">a<BR>n</A></TD>
        <!---check statement--->
        <TD ALIGN="center"><A HREF="?filter=checkStatement&daysBack=120" TITLE="check statement">c<BR>s</A></TD>
        <!---completed--->
        <TD ALIGN="center" TITLE="completed/closed">c</TD>
    </TR>

<CFSET counter = 1>
<CFOUTPUT QUERY="q_allInvoices">
    <TR ID="currentRow#invoiceNumber#1" BGCOLOR="<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
        ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#invoiceNumber#2').style.backgroundColor = 'ffffc0';" 
        ONDBLCLICK="this.style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';
                    getElementById('currentRow#invoiceNumber#2').style.backgroundColor = 
                    '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
        <TD COLSPAN="5" ALIGN="center" NOWRAP><SPAN STYLE="color:gray">#counter#</SPAN>
            <!--- single-letter date --->
            <CFIF DateFormat(dateOrder, "ddd") IS "Thu">
                R
            <CFELSE>
                #Left(DateFormat(dateOrder, "ddd"),1)#
            </CFIF>
            #DateFormat(dateOrder, "mm/dd")#

            <!--- order number color --->
            <!--- bhs --->
            <CFIF Left(invoiceNumber,3) EQ "500">
                <CFSET this4digitColor = "orangered">
            <!--- sc --->
            <CFELSEIF Left(invoiceNumber,4) EQ "058-">
                <CFSET this4digitColor = "blue">
            <!--- rak --->
            <CFELSEIF Left(invoiceNumber,7) EQ '0051969'>
                <CFSET this4digitColor = "brown">
            <CFELSE>
                <CFSET this4digitColor = "purple">
            </CFIF>                    
            <A HREF="admin_orders2.1.cfm?thisInvoiceNumber=#invoiceNumber#" 
            TARGET="frame_admin" STYLE=color:#this4digitColor#>#Right(invoiceNumber,4)#</A></TD>
    </TR>
    <TR ID="currentRow#invoiceNumber#2" BGCOLOR="<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
        ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#invoiceNumber#1').style.backgroundColor = 'ffffc0';" 
        ONDBLCLICK="this.style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';getElementById('currentRow#invoiceNumber#1').style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
        <!---order placed--->
        <TD STYLE="color:<CFIF b_orderPlaced EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="order placed">
            <LI CLASS="dots" TITLE="order placed"></TD>
        <!---check transit--->
        <TD STYLE="color:<CFIF b_checkTransit EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="check transit">
            <LI CLASS="dots"></TD>
        <!---action needed--->
        <TD STYLE="color:<CFIF b_actionNeeded EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="action needed">
            <LI CLASS="dots"></TD>
        <!---do claim --->
        <TD STYLE="color:<CFIF b_checkStatement EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="do claim">
            <LI CLASS="dots"></TD>
        <!--- closed --->
        <TD STYLE="color:<CFIF b_closed EQ 1>green<CFELSEIF b_closed NEQ 1 AND b_orderPlaced EQ 1>red<CFELSE>ffffc0</CFIF>" TITLE="closed/completed">
            <LI CLASS="dots"></TD>
    </TR>
    <CFSET counter ++>
</CFOUTPUT>
</TABLE>
<SPAN CLASS="s">total displayed: <CFOUTPUT>#counter#</CFOUTPUT></SPAN><!--- 
<!--- 
by rsc (was checking shipping charges after I forced to zero)
========================================================================================
========================================================================================
======================================================================================== --->

<CFQUERY NAME="q_certainInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT 
        Receipt_ID                     AS 'invoiceNumber',
        CAST(date_entered as datetime) AS 'dateOrder'    ,
        ShippingMethodId               AS 'expeditedQ'   , 
        * --all the rest from tbo
    FROM 
        tb_ordersRak tbr
    LEFT JOIN
        tb_orderDetails tbo
    ON 
        tbr.Receipt_ID = tbo.vc_orderNumber    
    LEFT JOIN
        tb_specialOrderListings tbs
    ON 
        Right(tbr.Receipt_ID,9) = Right(tbs.vc_commentsStorePON,9)
        OR
        Right(tbr.Receipt_ID,9) = Right(tbs.vc_customerPON,9)

    WHERE
        tbs.dt_createDate > '5/1/19'
        /*
        (tbs.ch_rsc = 'C'
        OR
        tbs.ch_rsc = 'M')*/
    AND
        tbo.vc_notes LIKE '%wanted%'
    ORDER BY tbs.ch_rsc, dateOrder DESC
</CFQUERY>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <!---order placed--->
        <TD ALIGN="center" TITLE="order placed">o<BR>p</TD>
        <!---check transit--->
        <TD ALIGN="center"><A HREF="?filter=checkTransit&daysBack=30" TITLE="check transit">c<BR>t</A></TD>
        <!---action needed--->
        <TD ALIGN="center"><A HREF="?filter=actionNeeded&daysBack=90" TITLE="action needed">a<BR>n</A></TD>
        <!---check statement--->
        <TD ALIGN="center"><A HREF="?filter=checkStatement&daysBack=120" TITLE="check statement">c<BR>s</A></TD>
        <!---completed--->
        <TD ALIGN="center" TITLE="completed/closed">c</TD>
    </TR>

<CFSET counter = 1>
<CFOUTPUT QUERY="q_certainInvoices">
    <TR ID="currentRow#invoiceNumber#1" BGCOLOR="<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
        ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#invoiceNumber#2').style.backgroundColor = 'ffffc0';" 
        ONDBLCLICK="this.style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';
                    getElementById('currentRow#invoiceNumber#2').style.backgroundColor = 
                    '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
        <TD COLSPAN="5" ALIGN="center" NOWRAP><SPAN STYLE="color:gray">#counter#</SPAN>
            <!--- single-letter date --->
            <CFIF DateFormat(dateOrder, "ddd") IS "Thu">
                R
            <CFELSE>
                #Left(DateFormat(dateOrder, "ddd"),1)#
            </CFIF>
            #DateFormat(dateOrder, "mm/dd")#

            <!--- order number color --->
            <!--- bhs --->
            <CFIF Left(invoiceNumber,3) EQ "500">
                <CFSET this4digitColor = "orangered">
            <!--- sc --->
            <CFELSEIF Left(invoiceNumber,4) EQ "058-">
                <CFSET this4digitColor = "blue">
            <!--- rak --->
            <CFELSEIF Left(invoiceNumber,7) EQ '0051969'>
                <CFSET this4digitColor = "brown">
            <CFELSE>
                <CFSET this4digitColor = "purple">
            </CFIF>                    
            <A HREF="admin_orders2.1.cfm?thisInvoiceNumber=#invoiceNumber#" 
            TARGET="frame_admin" STYLE=color:#this4digitColor#>#Right(invoiceNumber,4)#</A></TD>
    </TR>
    <TR ID="currentRow#invoiceNumber#2" BGCOLOR="<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>" 
        ONCLICK="this.style.backgroundColor = 'ffffc0';getElementById('currentRow#invoiceNumber#1').style.backgroundColor = 'ffffc0';" 
        ONDBLCLICK="this.style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';getElementById('currentRow#invoiceNumber#1').style.backgroundColor = '<CFIF currentRow MOD 2>eeeeee<CFELSE>aliceblue</CFIF>';">
        <!---order placed--->
        <TD STYLE="color:<CFIF b_orderPlaced EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="order placed">
            <LI CLASS="dots" TITLE="order placed"></TD>
        <!---check transit--->
        <TD STYLE="color:<CFIF b_checkTransit EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="check transit">
            <LI CLASS="dots"></TD>
        <!---action needed--->
        <TD STYLE="color:<CFIF b_actionNeeded EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="action needed">
            <LI CLASS="dots"></TD>
        <!---do claim --->
        <TD STYLE="color:<CFIF b_checkStatement EQ 1>green<CFELSE>ffffc0</CFIF>" TITLE="do claim">
            <LI CLASS="dots"></TD>
        <!--- closed --->
        <TD STYLE="color:<CFIF b_closed EQ 1>green<CFELSEIF b_closed NEQ 1 AND b_orderPlaced EQ 1>red<CFELSE>ffffc0</CFIF>" TITLE="closed/completed">
            <LI CLASS="dots"></TD>
    </TR>
    <CFSET counter ++>
</CFOUTPUT>
</TABLE> --->