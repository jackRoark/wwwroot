<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
     
<!---get what has been updated by employees------------------------------------>
<CFQUERY NAME="q_amzUpdated" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(100, 0, 0, 0)#">
    SELECT MIN(dt_updated) AS date, in_aceNumber, vc_employee
    FROM tb_amzUpdated<!---
    WHERE vc_employee = 'ric'
    OR vc_employee = 'gloria'--->
    WHERE dt_updated > #DateAdd("D",-45,Now())#
    GROUP BY in_aceNumber, vc_employee
    ORDER BY date
</CFQUERY>
<!---
<CFDUMP VAR="#q_amzUpdated#">--->

<!---get what was sold last month that was also updated by employees----------->
<CFQUERY NAME="q_amzSales" DATASOURCE="#application.bhsOrderInfo1#" CACHEDWITHIN="#CreateTimeSpan(100, 0, 0, 0)#">
    SELECT dt_dateOrder, in_aceNumber, in_qty, (sm_amountDueSeller + sm_commission) AS actualEarning, vc_orderNumberAMZ
    FROM  tb_amazonOrders     
    WHERE dt_dateOrder >= '#DateFormat("01/01/05","yyyy-mm-dd 00:00:00.0")#'
    AND   dt_dateOrder <= '#DateFormat("02/28/05","yyyy-mm-dd 00:00:00.0")#'
    AND in_aceNumber IN (#QuotedValueList(q_amzUpdated.in_aceNumber)#)
    ORDER BY dt_dateOrder
</CFQUERY><!---
<CFDUMP VAR="#q_amzSales#">--->

<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">

<STYLE>
    TD{font-family:tahoma, verdana;font-size:11px;padding-right:15;padding-bottom:3;text-align:center}
    .ric{background-color:lightyellow}
    .gloria{background-color:aliceblue}
    .tony{background-color:DCDCDC}
</STYLE>
<BR><BR>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
    <TR>
        <TD></TD>
        <TD>ace<BR>number</TD>
        <TD>date<BR>updated</TD>
        <TD>date<BR>sold</TD>
        <TD>qty</TD>
        <TD>actual<BR>OMcost</TD>
        <TD>actual<BR>BHS<BR>shipping</TD>
        <TD CLASS="ric">ric's<BR>cut</TD>
        <TD CLASS="gloria">gloria's<BR>cut</TD>
        <TD CLASS="tony">tony's<BR>cut</TD>
        <TD>inv#</TD>
    </TR>
    <TR>
        <TD COLSPAN="11" BGCOLOR="Blue" STYLE="padding:0">
            <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
    </TR>

<CFSET thisRow = 1>
<CFSET ricssCut = 0>
<CFSET gloriasCut = 0>
<CFSET alexsCut = 0>
<CFLOOP QUERY="q_amzSales">
    <!---q of q - get the employee info for this sale--->
    <CFQUERY NAME="q_employee" DBTYPE="query">
        SELECT *
        FROM q_amzUpdated
        <!---WHERE vc_employee = 'gloria'--->
        WHERE in_aceNumber = #q_amzSales.in_aceNumber#
    </CFQUERY>

    <CFQUERY NAME="q_actuals" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT sm_shipping, sm_acenetCost
        FROM tb_orderDetails, tb_acenetCost
        WHERE tb_orderDetails.vc_orderNumber = tb_acenetCost.vc_orderNumber
        AND tb_acenetCost.vc_orderNumber = '#q_amzSales.vc_orderNumberAMZ#'
    </CFQUERY>
    
    <CFOUTPUT>
        <CFIF dt_dateOrder GT q_employee.date>
            <TR>
                <TD STYLE="text-align:right">#thisRow#.)</TD>
                <TD><A HREF="admin_amzPriceUpdates_bottom.cfm?aceNumber=#in_aceNumber#" TARGET="frame_bottom" ONCLICK="this.style.backgroundColor = 'ffffc0'">#in_aceNumber#</A></TD>
                <TD>#DateFormat(q_employee.date,"mm/dd/yy")#</TD>
                <TD>#DateFormat(dt_dateOrder,"mm/dd/yy")#</TD>
                <TD>#in_qty#</TD>
                <TD>#cleanFormat(q_actuals.sm_acenetCost)#</TD>
                <TD>#cleanFormat(q_actuals.sm_shipping)#</TD>
                <CFIF (actualEarning GT 0) AND (q_actuals.sm_acenetCost GT 0) AND (q_actuals.sm_shipping GT 0)>
                    <CFSET yourCut = (actualEarning - (q_actuals.sm_acenetCost * in_qty)  - q_actuals.sm_shipping - 2.00) / 2>
                <CFELSE>
                    <CFSET yourCut = "0.00">
                </CFIF>
                
                    <CFIF q_employee.vc_employee IS 'gloria'>
                        <TD CLASS="ric">&nbsp;</TD>
                        <TD CLASS="gloria">#cleanFormat(yourCut)#</TD>
                        <TD CLASS="tony">&nbsp;</TD>
                        <CFSET gloriasCut = gloriasCut + yourCut>
                    <CFELSEIF q_employee.vc_employee IS 'ric'>
                        <TD CLASS="ric">#cleanFormat(yourCut)#</TD>
                        <TD CLASS="gloria">&nbsp;</TD>
                        <TD CLASS="tony">&nbsp;</TD>
                        <CFSET ricssCut = ricssCut + yourCut>
                    <CFELSE>
                        <TD CLASS="ric">&nbsp;</TD>
                        <TD CLASS="gloria">&nbsp;</TD>
                        <TD CLASS="tony">#cleanFormat(yourCut)#</TD>
                        <CFSET alexsCut = alexsCut + yourCut>
                    </CFIF>
                    
                <TD>#Mid(q_amzSales.vc_orderNumberAMZ,5,4)#</TD>
            </TR>
            <CFSET thisRow = thisRow + 1>
            <CFIF NOT thisRow MOD 4>
                <TR>
                    <TD COLSPAN="11" BGCOLOR="Blue" STYLE="padding:0">
                        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
                </TR>
            <CFELSE>
                <TR>
                    <TD COLSPAN="11" BGCOLOR="CCCCCC" STYLE="padding:0">
                        <IMG SRC="http://www.buyhardwaresupplies.com/images/blank.gif" ALT="" BORDER="0"></TD>	
                </TR>
            </CFIF>
        </CFIF>
    </CFOUTPUT>

</CFLOOP>
<CFOUTPUT>
            <TR>
            	<TD COLSPAN="7"></TD>
                <TD CLASS="ric">#cleanFormat(ricssCut)#</TD>
                <TD CLASS="gloria">#cleanFormat(gloriasCut)#</TD>
                <TD CLASS="tony">#cleanFormat(alexsCut)#</TD>
                <TD></TD>
            </TR>
</CFOUTPUT>
</TABLE>












<!---
<CFSET struct_aceNumberEmployees = StructNew()> 
<CFOUTPUT QUERY="q_amzSales">
    <CFSET temp = StructInsert(struct_aceNumberEmployees, #in_aceNumber#, "none", "yes")>
</CFOUTPUT>--->












