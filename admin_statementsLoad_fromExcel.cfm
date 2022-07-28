<!--- ==========================================================================

Template:           admin_loadStatement_fromExcel.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/21/2007  

Description:        same as admin_loadStatement.cfm, but when I had to get date
                    from PDFs for missed statements

Notes:              PastCurr 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath2  = "C:\buyHardwareSupplies\acenet\statements\PastCurr">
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
            <CFSET thisFullPath1            = "E:\sites\buyHardwareSupplies\acenet\statements\PastCurr\" & thisFileName1>
            <CFSET worksheetInFileToRead    = "Sheet1">
            <CFQUERY NAME="q_excelStatement" DATASOURCE="db_excel">
                SELECT *
                FROM [#worksheetInFileToRead#$]
                IN '#file_statement#' 'EXCEL 5.0;'
            </CFQUERY>          
            
                 
            <CFSET counter = 1>
            <CFLOOP QUERY="q_excelStatement">
                <CFOUTPUT>   
                    <CFIF Trim(vendorNameNam) NEQ "SUBTOTAL OF CURRENT ITEMS">
                        <CFSCRIPT>	//processed date	purchaseOrderNum	invoiceNumber  	aceDocNum 	microIndexNum 	vendorNum 	vendorNameOrDesc 	asterisk 	chargesAndCredits  	comments

                            this_paymentDueDate      = DateFormat(Replace(paymentDueDate," ","",ALL),"mm/dd/yyyy");
                            this_processedDate       = DateFormat(ListGetAt(record,2,chr(9)),"mm/dd/yyyy");
                            this_purchaseOrderNum    = Replace(ListGetAt(record,3,chr(9)),"~","");
                            
                            this_invoiceNumber       = Replace(ListGetAt(record,4,chr(9)),"~","");
                            this_aceDocNum           = Replace(ListGetAt(record,5,chr(9)),"~","");
                            this_vendorNum           = Replace(ListGetAt(record,6,chr(9)),"~","");
                            
                            this_microIndexNum       = Replace(ListGetAt(record,7,chr(9)),"~","");
                            this_vendorNameOrDesc    = Replace(ListGetAt(record,8,chr(9)),"~","");
                            this_asterisk            = Replace(ListGetAt(record,9,chr(9)),"~","");
                            
                            //replace CR with a negative sign in front
                            this_chargesAndCredits   = Replace(ListGetAt(record,11,chr(9)),",","");
                            this_comments            = Replace(ListGetAt(record,14,chr(9)),"~","");
                            
                            if(REFind("(\d{3}-\d{6})|(5000\d{4})",  this_purchaseOrderNum) IS true){
                                this_isBHS = 1;
                            }else{
                                this_isBHS = 0;
                            }
                        </CFSCRIPT>
                        
                        <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                            SELECT *
                            FROM tb_statements
                            WHERE <!---processedDate = #this_processedDate#
                            AND --->invoiceNumber = '#this_invoiceNumber#'
                            AND aceDocNum = '#this_aceDocNum#'<!---
                            not this one because I later go in and alter this one for the whse claim adj
                            AND vendorNameOrDesc = '#this_vendorNameOrDesc#'--->
                            AND chargesAndCredits = #this_chargesAndCredits#
                            AND o = #this_o#
                        </CFQUERY>  
                        <CFIF q_checkIfPresent.RecordCount EQ 0>A~
                        
                        #paymentDueDate#<BR>
                        <!--- 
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
                                    
                                    j,
                                    chargesAndCredits,
                                    lineAmtPaid,
                                    openAmt,
                                    
                                    comments,
                                    o,
                                    p,
                                    
                                    q,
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
                                    
                                    '#this_j#',
                                    #this_chargesAndCredits#,
                                    #this_lineAmtPaid#,
                                    #this_openAmt#,
                                    
                                    '#this_comments#',
                                    '#this_o#',
                                    '#this_p#',
                                    
                                    '#this_q#',
                                    #this_isBHS#
                                    )
                            </CFQUERY>
                            #counter# inserted: #this_invoiceNumber#<BR> --->
                        <CFELSE>B~
                            <!--- <CFQUERY Name="u_updateIsBHS" Datasource="#application.bhsOrderInfo1#">
                                UPDATE tb_statements
                                SET isBHS        = #this_isBHS#
                                WHERE <!---processedDate = #this_processedDate#
                                AND --->invoiceNumber = '#this_invoiceNumber#'<!---
                                not this one because I later go in and alter this one for the whse claim adj
                                AND vendorNameOrDesc = '#this_vendorNameOrDesc#'--->
                                AND chargesAndCredits = #this_chargesAndCredits#
                            </CFQUERY>
                            <SPAN STYLE="color:red">#counter# updated: #this_invoiceNumber# isBHS: #this_isBHS#</SPAN><BR> --->
                        </CFIF>
                    </CFIF>
                </CFOUTPUT>                
                <CFSET counter = counter + 1>
            </CFLOOP>
            
            <B>total rows: <CFSET counter = counter - 1><CFOUTPUT>#counter#</CFOUTPUT></B>
</CFIF>