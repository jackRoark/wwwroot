<!--- ==========================================================================

Template:           admin_loadStatement.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/15/2004 

Description:        

Notes:              PastCurr 
                    chr(9) is tab
                    chr(10) is line feed 
                    chr(13) is carriage return 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">asdf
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
            
            <CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
                <CFSET thisFullPath1  = "C:\buyHardwareSupplies\acenet\statements\PastCurr\" & thisFileName1>
            <CFELSE>
                <CFSET thisFullPath1  = "E:\sites\buyHardwareSupplies\acenet\statements\PastCurr\" & thisFileName1>
            </CFIF>                       
            
            <CFFILE ACTION="READ" FILE="#thisFullPath1#" VARIABLE="file_statement">
                 
            <CFSET counter = 1>
            <CFLOOP index="record" list="#file_statement#" delimiters="#chr(10)##chr(13)#">
                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
                <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
                <CFOUTPUT>   
                    <CFIF ListGetAt(record,1,chr(9)) NEQ "Payment Due Date">
                        <CFSCRIPT>
                            this_paymentDueDate      = DateFormat(ListGetAt(record,1,chr(9)),"mm/dd/yyyy");
                            this_processedDate       = DateFormat(ListGetAt(record,2,chr(9)),"mm/dd/yyyy");
                            this_purchaseOrderNum    = Replace(ListGetAt(record,3,chr(9)),"~","");
                            this_invoiceNumber       = Replace(ListGetAt(record,4,chr(9)),"~","");
                            this_aceDocNum           = Replace(ListGetAt(record,5,chr(9)),"~","");
                            this_vendorNum           = Replace(ListGetAt(record,6,chr(9)),"~","");
                            this_microIndexNum       = Replace(ListGetAt(record,7,chr(9)),"~","");
                            this_vendorNameOrDesc    = Replace(ListGetAt(record,8,chr(9)),"~","");
                            this_asterisk            = Replace(ListGetAt(record,9,chr(9)),"~","");
                            this_j                   = Replace(ListGetAt(record,10,chr(9)),"~","");
                            this_chargesAndCredits   = Replace(ListGetAt(record,11,chr(9)),",","");
                            this_lineAmtPaid         = Replace(ListGetAt(record,12,chr(9)),",","");
                            this_openAmt             = Replace(ListGetAt(record,13,chr(9)),",","");
                            this_comments            = Replace(ListGetAt(record,14,chr(9)),"~","");
                            this_o                   = Replace(ListGetAt(record,15,chr(9)),"~","");
                            this_p                   = Replace(ListGetAt(record,16,chr(9)),"~","");
                            this_q                   = Replace(ListGetAt(record,17,chr(9)),"~","");
                            
                            if(   
                                  (REFind("(\d{3}-\d{6})|(500\d{5}|(\d{10}))",  this_purchaseOrderNum) IS true)  
                                  OR  
                                  (  Left(this_invoiceNumber,5) IS "09053"    AND   Mid(this_invoiceNumber,8,1) NEQ "F"   AND   NOT IsNumeric(Mid(this_invoiceNumber,8,1))  )
                                  OR
                                  (  Left(this_invoiceNumber,4) IS "9053"     AND   Mid(this_invoiceNumber,7,1) NEQ "F"   AND   NOT IsNumeric(Mid(this_invoiceNumber,7,1))  )
                                  OR
                                  (  this_vendorNameOrDesc IS "BRAND ASSESSMENT" )
                              )   
                            {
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
                            #counter# inserted: #this_invoiceNumber#<BR>
                        <CFELSE>
                            <CFQUERY Name="u_updateIsBHS" Datasource="#application.bhsOrderInfo1#">
                                UPDATE tb_statements
                                SET isBHS        = #this_isBHS#
                                WHERE <!---processedDate = #this_processedDate#
                                AND --->invoiceNumber = '#this_invoiceNumber#'<!---
                                not this one because I later go in and alter this one for the whse claim adj
                                AND vendorNameOrDesc = '#this_vendorNameOrDesc#'--->
                                AND chargesAndCredits = #this_chargesAndCredits#
                            </CFQUERY>
                            <SPAN STYLE="color:red">#counter# updated: #this_invoiceNumber# isBHS: #this_isBHS#</SPAN><BR>
                        </CFIF>
                    </CFIF>
                </CFOUTPUT>                
                <CFSET counter = counter + 1>
            </CFLOOP>
            
            <B>total rows: <CFSET counter = counter - 1><CFOUTPUT>#counter#</CFOUTPUT></B>
</CFIF>