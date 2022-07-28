<!--- ==========================================================================

Template:           admin_acenetPayments.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFIF IsDefined("FORM.text_date")>
    <CFQUERY NAME="i_newPayment" DATASOURCE="#application.bhsOrderInfo1#">
        INSERT tb_acenetPayments(
            dt_datePayment,
            sm_paymentAmount,
            vc_notes,
            pk_paymentID
        )
        VALUES(
            '#FORM.text_date#',
            #FORM.text_amount#,
            '#FORM.text_notes#',
            CAST (#Left(GetTickCount(),10)# AS INT) --becasue the pk_paymentID lost its pk auto-increment when it was put in the cloud no longer
        )
    </CFQUERY>
</CFIF>

<CFQUERY NAME="q_last5payments" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_acenetPayments
    ORDER BY dt_datePayment DESC
</CFQUERY>

<B>Acenet Payments</B><BR>

<FORM METHOD="post">
    date (m/d/yy)<BR>
    <INPUT TYPE="Text" NAME="text_date"><BR><BR>
    amount (xxxx.xx)<BR>
    <INPUT TYPE="Text" NAME="text_amount"><BR><BR>
    notes<BR>
    include the time! ex.: "ACH (manual), 9:42a"<BR>
    <INPUT TYPE="Text" NAME="text_notes" MAXLENGTH="50"><BR><BR>
    <INPUT TYPE="Submit" VALUE="save">
</FORM>
<HR>
last five:
<TABLE CELLPADDING="4" CELLSPACING="0" BORDER="1">
<TR>
	<TD>id</TD>
	<TD>dt_datePayment</TD>
	<TD>sm_paymentAmount</TD>
	<TD>vc_notes</TD>
</TR>
<CFOUTPUT QUERY="q_last5payments" maxrows="5">
<TR>
	<TD>#pk_paymentID#</TD>
	<TD>#DateFormat(dt_datePayment,'m/d/yy')#</TD>
	<TD>#DecimalFormat(sm_paymentAmount)#</TD>
	<TD>#vc_notes#</TD>
</TR>
</CFOUTPUT>
</TABLE>

<CFDUMP VAR="#FORM#">