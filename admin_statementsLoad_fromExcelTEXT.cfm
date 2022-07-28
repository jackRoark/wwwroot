<!--- ==========================================================================

Template:           admin_loadStatement_fromExcelTEXT.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/21/2007  

Description:        see admin_loadStatement_fromExcel.cfm

Notes:              PastCurr 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">


<CFIF Find("10.1.10.12", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath2  = "C:\T\buyHardwareSupplies\acenet\statements\PDFs\savedAsTxt_forExcel">
<CFELSE>
    <CFSET thisFullPath2  = "E:\sites\buyHardwareSupplies\acenet\statements\PastCurr">
</CFIF>                                          

<CFDIRECTORY ACTION="LIST" directory="#thisFullPath2#" name="list_files" SORT="asc">


<TITLE>statements-load</TITLE>

<STYLE>
    BODY, TD{font-family:tahoma;font-size:11px}
</STYLE>
<BODY>


<CFOUTPUT QUERY="list_files">
    <A HREF="?latestFileName=#list_files.name#">#list_files.name#</A> - #list_files.dateLastModified#<BR>
</CFOUTPUT>


<!---
<FORM METHOD="post">
    <INPUT NAME="latestFileName" VALUE='<CFIF IsDefined("FORM.latestFileName")><CFOUTPUT>#FORM.latestFileName#</CFOUTPUT></CFIF>' STYLE="width:600">
    <INPUT TYPE="Submit">
</FORM>
--->
<CFIF IsDefined("URL.latestFileName")>

            
            <B><CFOUTPUT>#URL.latestFileName#</CFOUTPUT></B><BR>
            
            <CFSET thisFileName1  = URL.latestFileName>
            
            <CFIF Find("10.1.10.12", CGI.SERVER_NAME) GT 0>
                <CFSET thisFullPath1  = "C:\T\buyHardwareSupplies\acenet\statements\PDFs\savedAsTxt_forExcel\" & thisFileName1>
            <CFELSE>
                <CFSET thisFullPath1  = "E:\sites\buyHardwareSupplies\acenet\statements\PastCurr\" & thisFileName1>
            </CFIF>                       
            
            <CFFILE ACTION="READ" FILE="#thisFullPath1#" VARIABLE="file_statement">
<!--- <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
	<TR><TD>this_purchaseOrderNum</TD>
	<TD>this_processedDate</TD>
	<TD>this_purchaseOrderNum</TD>
	<TD>this_invoiceNumber</TD>
	<TD>this_aceDocNum</TD>
	<TD>this_vendorNum</TD>
	<TD>this_microIndexNum</TD>
	<TD>this_vendorNameOrDesc</TD>
	<TD>this_asterisk</TD>
	<TD>this_chargesAndCredits</TD>
	<TD>this_comments</TD>
	<TD>this_isBHS</TD></TR> --->
                     
            <CFSET counter = 1>
            <CFLOOP index="record" list="#file_statement#" delimiters="#chr(10)##chr(13)#">
                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
                <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")><!--- 
                <CFIF Left(ListGetAt(Trim(record),9,chr(9)),1) EQ "SUBTOTAL OF CURRENT ITEMS">
                    <CFABORT SHOWERROR="bluaser">
                </CFIF> --->

                <CFOUTPUT>   
                    <CFIF Mid(ListGetAt(Trim(record),1,chr(9)), 2,  1) EQ "/" AND ListGetAt(Trim(record),2,chr(9)) NEQ "~">
                        <CFSCRIPT>
                            this_paymentDueDate      = DateFormat(ListGetAt(Trim(record),1,chr(9)),"mm/dd/yyyy");
                            this_processedDate       = DateFormat(ListGetAt(Trim(record),2,chr(9)),"mm/dd/yyyy");
                            this_purchaseOrderNum    = Replace(ListGetAt(record,3,chr(9)),"~","");
                            
                            this_invoiceNumber       = Replace(ListGetAt(record,4,chr(9)),"~","");
                            this_aceDocNum           = Replace(ListGetAt(record,5,chr(9)),"~","");
                            this_vendorNum           = Replace(ListGetAt(record,6,chr(9)),"~","");
                            
                            this_microIndexNum       = Replace(ListGetAt(record,7,chr(9)),"~","");
                            this_vendorNameOrDesc    = Replace(ListGetAt(record,8,chr(9)),"~","");
                            this_asterisk            = Replace(ListGetAt(record,9,chr(9)),"~","");
                            
                            //replace CR with a negative sign in front
                            this_chargesAndCredits   = Replace(ListGetAt(record,10,chr(9)),",","");
                            if(FindOneOf("CR",this_chargesAndCredits,1) NEQ 0){
                                this_chargesAndCredits_ohneC = ReplaceList(this_chargesAndCredits,"C,R","");
                                this_chargesAndCredits_fixed = Replace(this_chargesAndCredits_ohneC,'"',  '' ,  'ALL' ) * -1;                            
                            }else{
                                this_chargesAndCredits_fixed = Replace(this_chargesAndCredits,'"',  '' ,  'ALL' );
                            }
                            this_comments            = "fromPDF";//Replace(ListGetAt(record,11,chr(9)),"~","");
                            
                            if(REFind("(\d{3}-\d{6})|(5000\d{4})",  this_purchaseOrderNum) IS true){
                                this_isBHS = 1;
                            }else{
                                this_isBHS = 0;
                            }
                        </CFSCRIPT><!--- 
                        <CFIF this_processedDate IS "~">
                        <CFELSE>
                        	<TR>
                                <TD>(#this_paymentDueDate#)&nbsp;</TD>
                            	<TD>(#this_processedDate#)&nbsp;</TD>
                            	<TD>(#this_purchaseOrderNum#)&nbsp;</TD>
                            	<TD>(#this_invoiceNumber#)&nbsp;</TD>
                            	<TD>(#this_aceDocNum#)&nbsp;</TD>
                            	<TD>(#this_vendorNum#)&nbsp;</TD>
                            	<TD>(#this_microIndexNum#)&nbsp;</TD>
                            	<TD>(#this_vendorNameOrDesc#)&nbsp;</TD>
                            	<TD>(#this_asterisk#)&nbsp;</TD>
                            	<TD>(#this_chargesAndCredits_fixed#)&nbsp;</TD>
                            	<TD>(#this_comments#)&nbsp;</TD>
                            	<TD>(#this_isBHS#)&nbsp;</TD>
                            </TR>
                        </CFIF> --->

                        
                        <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                            SELECT *
                            FROM tb_statements
                            WHERE <!---processedDate = #this_processedDate#
                            AND --->invoiceNumber = '#this_invoiceNumber#'
                            AND aceDocNum = '#this_aceDocNum#'<!---
                            not this one because I later go in and alter this one for the whse claim adj
                            AND vendorNameOrDesc = '#this_vendorNameOrDesc#'--->
                            AND chargesAndCredits = #this_chargesAndCredits_fixed#<!--- 
                            AND o = #this_o# --->
                        </CFQUERY>  
                        <CFIF q_checkIfPresent.RecordCount EQ 0>
                        <CFQUERY Name="q_insertAMZ1" Datasource="#application.bhsOrderInfo1#">
                                INSERT tb_statements(
            
                                    paymentDueDate,
                                    processedDate,
                                    purchaseOrderNum,
                                    
                                    invoiceNumber,
                                    aceDocNum,
                                    vendorNum,
                                    
                                    microIndexNum,
                                    vendorNameOrDesc,
                                    asterisk,
                                    
                                    chargesAndCredits,
                                    
                                    comments,
                                    
                                    isBHS
                                    )
                                VALUES(
                                    '#this_paymentDueDate#',
                                    '#this_processedDate#',
                                    '#this_purchaseOrderNum#',
                                    
                                    '#this_invoiceNumber#',
                                    '#this_aceDocNum#',
                                    '#this_vendorNum#',
                                    
                                    '#this_microIndexNum#',
                                    '#this_vendorNameOrDesc#',
                                    '#this_asterisk#',
                                    
                                    #this_chargesAndCredits_fixed#,
                                    
                                    '#this_comments#',
                                    
                                    #this_isBHS#
                                    )
                            </CFQUERY>
                            #counter# inserted: #this_invoiceNumber#<BR>
                        <CFELSE>
                            <CFQUERY Name="u_updateIsBHS" Datasource="#application.bhsOrderInfo1#">
                                UPDATE tb_statements
                                SET isBHS        = #this_isBHS#
                                WHERE <!---processedDate = #this_processedDate#
                                AND --->invoiceNumber = '#this_invoiceNumber#'<!---
                                not this one because I later go in and alter this one for the whse claim adj
                                AND vendorNameOrDesc = '#this_vendorNameOrDesc#'--->
                                AND chargesAndCredits = #this_chargesAndCredits_fixed#
                            </CFQUERY>
                            <SPAN STYLE="color:red">#counter# updated: #this_invoiceNumber# isBHS: #this_isBHS#</SPAN><BR>
                        </CFIF>
                    </CFIF>
                </CFOUTPUT>                
                <CFSET counter = counter + 1>
            </CFLOOP><!--- 
            
</TABLE>                      --->   
            <B>total rows: <CFSET counter = counter - 1><CFOUTPUT>#counter#</CFOUTPUT></B>
</CFIF>