<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<!---for testing--->
<CFPARAM NAME="URL.statementID" DEFAULT="1">

<CFIF IsDefined("FORM.text_comment")>
    <CFQUERY Name="q_updateComment" Datasource="#application.bhsOrderInfo1#">
        UPDATE tb_statements
        SET tonyComment = '#Trim(FORM.text_comment)#',
        isBHS = #FORM.radio_isBHS#      
        WHERE pk_statementID = #FORM.hidden_pkStatementID#
    </CFQUERY>
    <CFSET URL.statementID = FORM.hidden_pkStatementID>
</CFIF>


<CFQUERY NAME="q_getComment" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT * <!---vendorNameOrDesc, isBHS--->
    FROM tb_statements
    WHERE pk_statementID = #URL.statementID#
</CFQUERY>




<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<TITLE>BHS Statements - Update Comment</TITLE>
<BODY ONLOAD="document.getElementById('text_comment').focus()">
<CFOUTPUT QUERY="q_getComment">
<TABLE CELLPADDING="3" CELLSPACING="0" BORDER="1">	
<TR>
<TD CLASS="updateHeaders">
    processeddate</TD><TD>#DateFormat(processedDate,"mm/dd/yy")#&nbsp; </TD>	
</TR>
	<TR>

<TD CLASS="updateHeaders">
    po ## (bhs inv. ##)</TD><TD>#purchaseOrderNum# &nbsp;</TD>	
</TR>
	<TR>

<TD CLASS="updateHeaders">
    aceinv. ##</TD><TD>#invoiceNumber#</TD>	
</TR>
 <TR>

<TD CLASS="updateHeaders">
    chargesAndCredits</TD><TD>#DecimalFormat(chargesAndCredits)# &nbsp;</TD>	
</TR>
 <TR>

<TD CLASS="updateHeaders">
    is BHS</TD><TD>#isBHS# </TD>	
</TR>
   <TR>

<TD CLASS="updateHeaders">
    vendor name or desc</TD><TD>#LCase(vendorNameOrDesc)#&nbsp; </TD>	
</TR>
   <TR>

<TD CLASS="updateHeaders">
    tony comment</TD><TD>#tonyComment#&nbsp;</TD>	
</TR></TABLE>



<FORM  METHOD="post">
    <INPUT TYPE="Radio" NAME="radio_isBHS"<CFIF NOT isBHS> CHECKED</CFIF> VALUE="0">Opa-Locka&nbsp;&nbsp;&nbsp;
    <INPUT TYPE="Radio" NAME="radio_isBHS"<CFIF isBHS> CHECKED</CFIF> VALUE="1">BHS<BR>
    <INPUT TYPE="Text" ID="text_comment" NAME="text_comment" MAXLENGTH="50" STYLE="width:300" VALUE="#tonyComment#" ONCLICK="this.select()"><BR>
    <INPUT TYPE="Submit" VALUE="update"><BR>
    <INPUT TYPE="Button" ONCLICK="self.close()" VALUE="close">
    <INPUT TYPE="Hidden" NAME="hidden_pkStatementID" VALUE="#URL.statementID#">
</FORM>
</CFOUTPUT>
</BODY>