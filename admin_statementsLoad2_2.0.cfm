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
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFSETTING requestTimeOut = "3000">

<CFSET thisFullPath2  = "C:\Z\statements\tempStatements\CurrentDetails_TSVs\">
<CFDIRECTORY ACTION="LIST" directory="#thisFullPath2#" name="list_files" SORT="asc">

<TITLE>statements-load2</TITLE>
<STYLE>
        TABLE{border-collapse: collapse;}
    BODY, TD{font-family:tahoma;font-size:11px;border:1px solid gray}
</STYLE>
<BODY>
<A HREF="admin_statementsLoad2_2.0.cfm">restart</A><br />

<CFOUTPUT QUERY="list_files">
    <A HREF="?latestFileName=#list_files.name#">#list_files.name#</A> - #list_files.dateLastModified#<BR>
</CFOUTPUT>
<CFIF IsDefined("URL.latestFileName")>


            <B><CFOUTPUT>#URL.latestFileName#</CFOUTPUT></B><BR>

            <CFSET thisFileName1  = URL.latestFileName> 

            <CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
                <CFSET thisFullPath1  = "C:\buyHardwareSupplies\acenet\statements\PastCurr\" & thisFileName1>
            <CFELSE>
                <CFSET thisFullPath1  = thisFullPath2 & thisFileName1>
            </CFIF>

            <CFFILE ACTION="READ" FILE="#thisFullPath1#" VARIABLE="file_statement">
            <CFSET counter = 1>
            <TABLE>
                <TR>
                    <TD style="color:red">this_paymentDueDate</TD>
                    <TD style="background-color:yellow">this_processedDate</TD>
                    <TD style="color:orange">this_purchaseOrderNum</TD>
                    <TD style="color:green">this_invoiceNumber</TD>
                    
                    <TD>this_vendorNum</TD>
                    <TD>this_vendorNameOrDesc</TD>
                    <TD>this_asterisk</TD>
                    <TD>this_chargesAndCredits</TD>
                    
                    <TD>this_chargesAndCredits0</TD>
                    <TD>this_freight</TD>
                    <TD>this_fuelSurcharge</TD>
                    <TD>this_tax</TD>
                    
                    <TD>this_defectiveCredit</TD>
                    <TD>this_miscCharges</TD>
                    <TD>this_deductionReason</TD>
                    
                    <TD>#this_isBHS#</TD>
            <CFLOOP index="record" list="#file_statement#" delimiters="#chr(10)##chr(13)#"><!--- 
                <CFOUTPUT><B>#record#</B><BR></CFOUTPUT> --->
                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
                <CFSET record = Replace(record,  "#chr(9)##chr(9)#",  "#chr(9)#~#chr(9)#",  "all")>
                <CFOUTPUT>
                    <CFIF IsNumeric(Left(ListGetAt(record,2,chr(9)),1))>
                        <CFSCRIPT>
                            this_paymentDueDate     =             Replace(ListGetAt(record,2 ,chr(9)),"~","");
                            this_processedDate      =             Replace(ListGetAt(record,3 ,chr(9)),"~","");
                            this_purchaseOrderNum   =        Trim(Replace(ListGetAt(record,4 ,chr(9)),"~",""));
                            this_invoiceNumber      =        Trim(Replace(ListGetAt(record,5 ,chr(9)),"~",""));
                            
                            this_vendorNum          =        Trim(Replace(ListGetAt(record,6 ,chr(9)),"~",""));
                            this_vendorNameOrDesc   =        Trim(Replace(ListGetAt(record,7 ,chr(9)),"~",""));
                            this_asterisk           =        Trim(Replace(ListGetAt(record,8 ,chr(9)),"~",""));
                            this_chargesAndCredits0 = cleanFormat(Replace(ListGetAt(record,9 ,chr(9)),"~",""));//Charges & Credits

                            this_freight            = cleanFormat(Replace(ListGetAt(record,10,chr(9)),"~",""));
                            this_fuelSurcharge      = cleanFormat(Replace(ListGetAt(record,11,chr(9)),"~",""));
                            this_tax                = cleanFormat(Replace(ListGetAt(record,12,chr(9)),"~",""));
                            this_miscCharges        = cleanFormat(Replace(ListGetAt(record,13,chr(9)),"~",""));

                            this_chargesAndCredits  = cleanFormat(Replace(ListGetAt(record,14,chr(9)),"~",""));//Extended Charges & Credits               
                          //Line Amount Paid                                               15                  //new--not used yet
                          //Open Amount                                                    16                  //new--not used yet
                            this_deductionReason    =             /* Replace(ListGetAt(record,17,chr(9)),"~","") */0;//deprecated today 1/03/18 1:25P Wednesday
                            
                          //Reconciled                                                     18                  //new--not used yet
                          //Reconciled Comments                                            19                  //new--not used yet
                          //Document Type                                                  20                  //new--not used yet
                          //Total Freight & Fuel Surcharge                                 21                  //new--not used yet

                            //deprecated
                            this_defectiveCredit    =/*cleanFormat(Replace(ListGetAt(record,00,chr(9)),"~",""))*/0;    

                            if(
                                  REFind("(\d{3}-\d{6})|(500\d{5})",  this_purchaseOrderNum) IS true
                                  OR
                                  (  Left(this_invoiceNumber,5) IS "09053"    AND   Mid(this_invoiceNumber,8,1) NEQ "F"   AND   NOT IsNumeric(Mid(this_invoiceNumber,8,1))  )
                                  OR
                                  (  Left(this_invoiceNumber,4) IS "9053"     AND   Mid(this_invoiceNumber,7,1) NEQ "F"   AND   NOT IsNumeric(Mid(this_invoiceNumber,7,1))  )
                                  OR
                                  // this_vendorNameOrDesc IS "BRAND ASSESSMENT"
                                  // OR
                                  this_vendorNameOrDesc IS "ups delivery"
                                  OR
                                  this_miscCharges      IS 4.50                              )
                            {
                                this_isBHS = 1; 
                            }else{
                                this_isBHS = 0;
                            }
                        </CFSCRIPT>
                        <CFQUERY NAME="q_sol" DATASOURCE="#application.bhsOrderInfo1#">
                            SELECT *
                            FROM tb_specialOrderListings
                            WHERE dt_createDate > '8/1/18'
                            AND 
                            (
                            RIght(vc_customerPON,6)      = '#Right(this_purchaseOrderNum,6)#'
                            OR 
                            RIght(vc_commentsStorePON,6) = '#Right(this_purchaseOrderNum,6)#'
                            )
                        </CFQUERY>
                        <CFIF q_sol.RecordCount GT 0 AND this_purchaseOrderNum NEQ ''>
                            <CFSET this_isBHS = 1>
                        </CFIF>    


                        <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                            SELECT *
                            FROM tb_statements
                            WHERE <!---processedDate = #this_processedDate#
                            AND --->invoiceNumber = '#this_invoiceNumber#'<!---
                            AND aceDocNum = '#this_aceDocNum#'
                            not this one because I later go in and alter this one for the whse claim adj//REALLY?  WHERE WHEN?!?
                            AND vendorNameOrDesc = '#this_vendorNameOrDesc#'--->
                            AND chargesAndCredits = #this_chargesAndCredits#<!---
                            AND o = #this_o# --->
                        </CFQUERY>
                        <CFIF q_checkIfPresent.RecordCount EQ 0>
                                    <TR>
                                    <TD style="color:red;background-color:pink">#this_paymentDueDate#</TD>
                                    <TD style="background-color:yellow">#this_processedDate#</TD>
                                    <TD style="color:orange">#this_purchaseOrderNum#</TD>
                                    <TD style="color:green">#this_invoiceNumber#</TD>
                                    
                                    <TD>#this_vendorNum#</TD>
                                    <TD>#this_vendorNameOrDesc#</TD>
                                    <TD>#this_asterisk#</TD>
                                    <TD>#this_chargesAndCredits#</TD>
                                    
                                    <TD>#this_chargesAndCredits0#</TD>
                                    <TD>#this_freight#</TD>
                                    <TD>#this_fuelSurcharge#</TD>
                                    <TD>#this_tax#</TD>
                                    
                                    <TD>#this_defectiveCredit#</TD>
                                    <TD>#this_miscCharges#</TD>
                                    <TD>#this_deductionReason#</TD>
                                    
                                    <TD>#this_isBHS#</TD>
                            <CFQUERY Name="q_insertAMZ1" Datasource="#application.bhsOrderInfo1#">
                                INSERT tb_statements(

                                    paymentDueDate,
                                    processedDate,
                                    purchaseOrderNum,
                                    invoiceNumber,
                                    
                                    vendorNum,
                                    vendorNameOrDesc,
                                    asterisk,
                                    chargesAndCredits,
                                    
                                    chargesAndCredits0,
                                    freight,
                                    fuelSurchage,
                                    tax,
                                    
                                    defectiveCredit,
                                    miscCharges,
                                    deductionReason,

                                    isBHS
                                    )
                                VALUES(
                                    '#this_paymentDueDate#',
                                    '#this_processedDate#',
                                    '#this_purchaseOrderNum#',
                                    '#this_invoiceNumber#',
                                    
                                    '#this_vendorNum#',
                                    '#this_vendorNameOrDesc#',
                                    '#this_asterisk#',
                                    #this_chargesAndCredits#,
                                    
                                    #this_chargesAndCredits0#,
                                    #this_freight#,
                                    #this_fuelSurcharge#,
                                    #this_tax#,
                                    
                                    #this_defectiveCredit#,
                                    #this_miscCharges#,
                                    '#this_deductionReason#',
                                    
                                    #this_isBHS#
                                    )
                            </CFQUERY><!--- 
                            #counter# inserted: #this_invoiceNumber#<BR> --->
                        <CFELSE>
                                    <TR>
                                    <TD style="color:red;background-color:lightgreen">#this_paymentDueDate#</TD>
                                    <TD>#this_processedDate#</TD>
                                    <TD>#this_purchaseOrderNum#</TD>
                                    <TD>#this_invoiceNumber#</TD>
                                    
                                    <TD>#this_vendorNum#</TD>
                                    <TD>#this_vendorNameOrDesc#</TD>
                                    <TD>#this_asterisk#</TD>
                                    <TD>#this_chargesAndCredits#</TD>
                                    
                                    <TD>#this_chargesAndCredits0#</TD>
                                    <TD>#this_freight#</TD>
                                    <TD>#this_fuelSurcharge#</TD>
                                    <TD>#this_tax#</TD>
                                    
                                    <TD>#this_defectiveCredit#</TD>
                                    <TD>#this_miscCharges#</TD>
                                    <TD>#this_deductionReason#</TD>
                                    
                                    <TD>#this_isBHS#</TD><!--- 
                            IS THIS EVEN USED?!? --->
                            <CFQUERY Name="u_updateIsBHS" Datasource="#application.bhsOrderInfo1#">
                                UPDATE tb_statements
                                SET paymentDueDate      = '#this_paymentDueDate#',
                                    processedDate       = '#this_processedDate#',
                                    purchaseOrderNum    = '#this_purchaseOrderNum#',
                                    invoiceNumber       = '#this_invoiceNumber#',
                                                                                                        
                                    vendorNum           = '#this_vendorNum#',
                                    vendorNameOrDesc    = '#this_vendorNameOrDesc#',
                                    asterisk            = '#this_asterisk#',
                                    chargesAndCredits   = #this_chargesAndCredits#,
                                                                                                        
                                    chargesAndCredits0  = #this_chargesAndCredits0#,
                                    freight             = #this_freight#,
                                    fuelSurchage        = #this_fuelSurcharge#,
                                    tax                 = #this_tax#,
                                                                                                        
                                    defectiveCredit     = #this_defectiveCredit#,
                                    miscCharges         = #this_miscCharges#,
                                    deductionReason     = '#this_deductionReason#',
                                                                                                        
                                    isBHS = #this_isBHS#
                                WHERE <!---processedDate = #this_processedDate#
                                AND --->invoiceNumber = '#this_invoiceNumber#'<!---
                                not this one because I later go in and alter this one for the whse claim adj
                                AND vendorNameOrDesc = '#this_vendorNameOrDesc#'
                                AND chargesAndCredits = #this_chargesAndCredits#--->
                            </CFQUERY><!--- 
                            <SPAN STYLE="color:red">#counter# updated: #this_invoiceNumber# isBHS: #this_isBHS#</SPAN><BR> --->
                        </CFIF>
                    </CFIF>
                </CFOUTPUT>
                <CFSET counter = counter + 1>
            </CFLOOP>
</TABLE>
            <B>total rows: <CFSET counter = counter - 1><CFOUTPUT>#counter#</CFOUTPUT></B>
</CFIF>