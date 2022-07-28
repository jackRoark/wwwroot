<!--- ==========================================================================

Template:           admin_loadSpecialOrderListing.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/15/2004, 7/3/2005 

Description:        load special order listing text files

Notes:              copied form admin_loadStatement.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFINCLUDE TEMPLATE="admin_udf_createInvoiceNumber.inc">

<TITLE>Special Order Listing - load</TITLE>



<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET thisFullPath2  = "C:\buyHardwareSupplies\acenet\specialOrderListing">
<CFELSE>
    <CFSET thisFullPath2  = "e:\sites\buyHardwareSupplies\acenet\specialOrderListing">
</CFIF>                       

<CFDIRECTORY ACTION="LIST" directory="#thisFullPath2#" name="list_files" SORT="asc">



<STYLE>
    BODY, TD{font-family:tahoma;font-size:11px}
</STYLE>
<BODY>


<CFOUTPUT QUERY="list_files">
    <A HREF="?latestFileName=#list_files.name#">#list_files.name#</A> - #list_files.dateLastModified# - #NumberFormat(list_files.size,"999,999,999,999")# bytes<BR>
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
                <CFSET thisFullPath1  = "C:\buyHardwareSupplies\acenet\specialOrderListing\" & thisFileName1>
            <CFELSE>
                <CFSET thisFullPath1  = "e:\sites\buyHardwareSupplies\acenet\specialOrderListing\" & thisFileName1>
            </CFIF>                       
            
            <CFFILE ACTION="READ" FILE="#thisFullPath1#" VARIABLE="file_statement">
                 
            <CFSET counter = 1>

                        
<TABLE BORDER="1">
            <CFLOOP index="record" list="#file_statement#" delimiters="#chr(10)##chr(13)#">
                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  "#chr(9)#",  "|~|",  "all")>
                    <!---don't get first line which has column names (first heading had # which was fucking things up) --->
                    <CFIF Left(ListGetAt(record,1,chr(9)),3) NEQ "Cus">
                        <CFSCRIPT>
                                                    //= Replace(ListGetAt(record,3,chr(9)),"~","");
                            this_CustomerPON        = Replace(ListGetAt(record,1,"~"),"|","","all");
                            this_StockNumber        = Replace(ListGetAt(record,2,"~"),"|","","all");
                            this_RSC                = Replace(ListGetAt(record,3,"~"),"|","","all");
                            
                            this_OrdQty             = Replace(ListGetAt(record,4,"~"),"|","","all");
                            this_CreateDate         = Replace(ListGetAt(record,5,"~"),"|","","all");
                            this_ExtractDate        = Replace(ListGetAt(record,6,"~"),"|","","all");
                            
                            this_ShippingMethod     = Replace(ListGetAt(record,7,"~"),"|","","all");
                            this_UPSCode            = Replace(ListGetAt(record,8,"~"),"|","","all");
                            this_UPSTrackingN       = Replace(ListGetAt(record,9,"~"),"|","","all");
                            
                            this_TotalCost          = Replace(ListGetAt(record,10,"~"),"|","","all");
                            this_ShippingPickupInfo = Replace(ListGetAt(record,11,"~"),"|","","all");
                            this_OrderNum           = Replace(ListGetAt(record,12,"~"),"|","","all");
                            
                            this_CommentsStorePON   = Replace(ListGetAt(record,13,"~"),"|","","all");
                            this_LogonID            = Replace(ListGetAt(record,14,"~"),"|","","all");
                            
                            this_aceInvoiceNumber   = createAceInvoiceNumber(this_OrderNum);
                        </CFSCRIPT>
                        
                        <!---stockNumber/orderNumber combination is always unique and each is always present--->
                        <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                            SELECT *
                            FROM tb_specialOrderListings
                            WHERE vc_stockNumber = '#this_StockNumber#'
                            AND ch_orderNumber = '#this_OrderNum#'
                        </CFQUERY>
                        
                        <!---just to view --->
                        <CFOUTPUT><!---
                            <TR>
                            <TD>#this_CustomerPON#</TD>
                            <TD>#this_StockNumber#</TD>
                        	<TD>#this_RSC#</TD>
                        	<TD>#this_OrdQty#</TD>
                        	<TD>#this_CreateDate#</TD>
                        	<TD>#this_ExtractDate#</TD>
                        	<TD>#this_ShippingMethod#</TD>
                        	<TD>#this_UPSCode#</TD>
                        	<TD>#this_UPSTrackingN#</TD>
                        	<TD>#this_TotalCost#</TD>
                        	<TD>#this_ShippingPickupInfo#</TD>
                        	<TD>#this_OrderNum#</TD>
                        	<TD>#this_CommentsStorePON#</TD>
                        	<TD>#this_LogonID#</TD>
                        	<TD>#this_aceInvoiceNumber#</TD>
                            </TR>--->
                        </CFOUTPUT>
                        
                        <CFIF q_checkIfPresent.RecordCount EQ 0>
                            <CFQUERY Name="q_insertAMZ1" Datasource="#application.bhsOrderInfo1#">
                                INSERT tb_specialOrderListings(
            
                                    vc_customerPON,
                                    vc_stockNumber,
                                    ch_rsc,
                                    
                                    in_ordQty,
                                    dt_createDate,
                                    dt_ExtractDate,
                                    
                                    vc_shippingMethod,
                                    ch_upsCode,
                                    ch_upsTrackingN,
                                    
                                    sm_totalCost,
                                    vc_shippingPickupInfo,
                                    ch_orderNumber,
                                    
                                    vc_commentsStorePON,
                                    vc_logonID,
                                    
                                    vc_aceInvoiceNumber
                                    )
                                VALUES(
                                    '#this_CustomerPON#',
                                    '#this_StockNumber#',
                                    '#this_RSC#',
                                    
                                    #this_OrdQty#,
                                    '#this_CreateDate#',
                                    '#this_ExtractDate#',
                                    
                                    '#this_ShippingMethod#',
                                    '#this_UPSCode#',
                                    '#this_UPSTrackingN#',
                                    
                                    #this_TotalCost#,
                                    '#this_ShippingPickupInfo#',
                                    '#this_OrderNum#',
                                    
                                    '#this_CommentsStorePON#',                                    
                                    '#this_LogonID#',
                                    
                                    '#this_aceInvoiceNumber#'
                                    )
                            </CFQUERY>
                            <CFOUTPUT>#counter# inserted: #this_StockNumber# #this_OrderNum#<BR></CFOUTPUT>
                        <CFELSE>
                            <CFQUERY Name="q_updateAMZ1" Datasource="#application.bhsOrderInfo1#">
                                UPDATE tb_specialOrderListings
                                SET <CFIF this_CustomerPON NEQ "">          vc_customerPON          = '#this_CustomerPON#',</CFIF>
                                                                            ch_rsc                  = '#this_RSC#',
                                    
                                                                            in_ordQty               = #this_OrdQty#,
                                                                            dt_createDate           = '#this_CreateDate#',
                                    <CFIF this_ExtractDate NEQ "">          dt_ExtractDate          = '#this_ExtractDate#',</CFIF>
                                    
                                                                            vc_shippingMethod       = '#this_ShippingMethod#',
                                                                            ch_upsCode              = '#this_UPSCode#',
                                    <CFIF this_UPSTrackingN NEQ "">         ch_upsTrackingN         = '#this_UPSTrackingN#',</CFIF>
                                    
                                                                            sm_totalCost            = #this_TotalCost#,
                                    <CFIF this_ShippingPickupInfo NEQ "">   vc_shippingPickupInfo   = '#this_ShippingPickupInfo#',</CFIF>
                                    
                                    <CFIF this_CommentsStorePON NEQ "">     vc_commentsStorePON     = '#this_CommentsStorePON#',</CFIF>                                    
                                                                            vc_logonID              = '#this_LogonID#'
                                    
                                    <CFIF this_aceInvoiceNumber NEQ "">     ,vc_aceInvoiceNumber    = '#this_aceInvoiceNumber#'</CFIF>
                                    
                                WHERE vc_stockNumber = '#this_StockNumber#'
                                AND   ch_orderNumber = '#this_OrderNum#'
                            </CFQUERY>
                            <CFOUTPUT>#counter# updated: #this_StockNumber# #this_OrderNum#<BR></CFOUTPUT>
                        </CFIF>
                    </CFIF>         
                <CFSET counter = counter + 1>
            </CFLOOP>
</TABLE>
            total rows: <CFSET counter = counter - 1><CFOUTPUT>#counter#</CFOUTPUT>
</CFIF>