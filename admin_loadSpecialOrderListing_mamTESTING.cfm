
<CFINCLUDE TEMPLATE="notPublic.inc">
        <CFSETTING requestTimeOut = "3000">
        <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
        <cfparam name="message3" type="string" default="message3: ">
        <cfparam name="message4" type="string" default="message4: ">
        
        <CFSET thisTestFile = "#URL.latestFileName#">
        <cfdump var="#thisTestFile#">
        <!--- read and insert/update ------------------------------------------>
        <CFFILE ACTION="READ" FILE="E:\sites\buyHardwareSupplies\acenet\specialOrderListing\#thisTestFile#" VARIABLE="file_todaysSOL">

        <STYLE>BODY,TD{font-size:10px;font-family:tahoma;white-space: nowrap}</STYLE>
        <TABLE CELLPADDING="1" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
            <TR>
                <TD>CustomerPON</TD>
                <TD>StockNumber</TD>
                <TD>RSC</TD>

                <TD>OrdQty</TD>
                <TD>CreateDate</TD>
                <TD>ExtractDate</TD>

                <TD>ShippingMethod</TD>
                <TD>UPSTrackingN</TD>

                <TD>TotalCost</TD>
                <TD>ShippingPickupInfo</TD>

                <TD>aceInvoiceNumber_acenet</TD>

                <TD>OrderNum</TD>
                <TD>OrderLineNum</TD>
                <TD>CommentsStorePON</TD>
                <TD>LogonID</TD>

                <TD>OrderStatus</TD>
                <TD>Name</TD>
                <TD>Address1</TD>

                <TD>Address2</TD>
                <TD>Address3</TD>
                <TD>LineCharge</TD>

                <TD>UpsCost</TD>
                
                <TD></TD>
                <TD></TD>
                <TD></TD>
            </TR>
            <CFSET counterInserted = 0>
            <CFSET counterUpdated = 0>
            <CFLOOP index="record" list="#file_todaysSOL#" delimiters="#chr(10)##chr(13)#">
                
                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  "#chr(9)#",  "~|",  "all")>
                
                <!--- for when ace idiots make changes --->
                <CFSET length = ListLen(record,"~")>
                <CFIF length NEQ 30>
                        <SPAN style="font-size:24px;color:red;">ACE CHANGED SOL AGAIN! TELL TONY!</SPAN><br />
                        <cfoutput>
                            <B>#length#</B><br />
                            #Replace(ListGetAt(record,1,"#chr(10)##chr(13)#"),"~|","~|<br />","all")#
                        </cfoutput><!--- 
                        <CFEXIT> --->
                </CFIF>
                
                <!---don't get first line which has column names (first heading had # which was fucking things up) --->
                <CFIF Left(ListGetAt(record,1,"~"),3) NEQ "Cus">
            
                    <CFSCRIPT>
                            this_CustomerPON             = Replace(ListGetAt(record,1,"~"),"|","","all");    
                            this_StockNumber             = Replace(ListGetAt(record,2,"~"),"|","","all");
                            this_RSC                     = Replace(ListGetAt(record,3,"~"),"|","","all");
        
                            this_OrdQty                  = Replace(ListGetAt(record,4,"~"),"|","","all");
                            this_CreateDate              = Replace(ListGetAt(record,6,"~"),"|","","all");
                            this_ExtractDate             = Replace(ListGetAt(record,7,"~"),"|","","all");
                            this_ShippingMethod          = Replace(ListGetAt(record,8,"~"),"|","","all");
        
                            this_UPSTrackingN       = Left(Replace(ListGetAt(record,30,"~"),"|","","all"),18);
        
                            this_TotalCost   = cleanFormat(Replace(ListGetAt(record,10,"~"),"|","","all"));
                            this_ShippingPickupInfo      = Replace(ListGetAt(record,11,"~"),"|","","all");
        
                            this_aceInvoiceNumber_acenet = Replace(ListGetAt(record,12,"~"),"|","","all");   
        
                            this_OrderNum                = Replace(ListGetAt(record,13,"~"),"|","","all");   
                            this_OrderLineNum            = Replace(ListGetAt(record,14,"~"),"|","","all");   
                            this_CommentsStorePON        = Replace(ListGetAt(record,16,"~"),"|","","all");   
                            this_LogonID                 = Replace(ListGetAt(record,17,"~"),"|","","all");   
        
                            this_OrderStatus             = Replace(ListGetAt(record,18,"~"),"|","","all");   
                            this_Name                    = Replace(ListGetAt(record,19,"~"),"|","","all");   
                            this_Address1                = Replace(ListGetAt(record,20,"~"),"|","","all");   
        
                            this_Address2                = Replace(ListGetAt(record,21,"~"),"|","","all");   
                            this_Address3                = Replace(ListGetAt(record,22,"~"),"|","","all");   
                            this_LineCharge  = cleanFormat(Replace(ListGetAt(record,23,"~"),"|","","all"));   
        
                            this_UpsCost     = cleanFormat(Replace(ListGetAt(record,24,"~"),"|","","all"));                            
                            this_PickupName              = Replace(ListGetAt(record,25,"~"),"|","","all");
                            this_PickupDate              = Replace(ListGetAt(record,26,"~"),"|","","all");
        
                            this_PickupTime              = Replace(ListGetAt(record,27,"~"),"|","","all");
                    </CFSCRIPT>
                    <!---stockNumber/orderNumber combination is always unique and each is always present--->
                    <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT *
                        FROM tb_specialOrderListings
                        WHERE vc_stockNumber = '#this_StockNumber#'
                        AND ch_orderNumber = '#this_OrderNum#'
                    </CFQUERY>
                    <CFIF q_checkIfPresent.RecordCount EQ 0>
                        <CFIF Trim(this_UPSTrackingN) NEQ "" AND Left(Trim(this_UPSTrackingN),2) NEQ "1Z">
                            <CFSET message4 = message4 & "A strange t## for #this_CustomerPON# was inserted!<br />">
                        </CFIF>
                        <CFQUERY Name="q_sol" Datasource="#application.bhsOrderInfo1#">
                            INSERT tb_specialOrderListings(
                                <!--- see http://spreadsheets.google.com/a/buyhardwaresupplies.com/ccc?key=tAWOABbxX_1Ce_XYjrVaUMA&hl=en --->
                                vc_customerPON,
                                vc_stockNumber,
                                ch_rsc,
        
                                in_ordQty,
                                dt_createDate,
                                dt_ExtractDate,
                                vc_shippingMethod,
                                
                                ch_upsTrackingN,
        
                                sm_totalCost,
                                vc_shippingPickupInfo,
        
                                vc_aceInvoiceNumber_acenet,
        
                                ch_orderNumber,
                                vc_orderLineNum,
                                vc_commentsStorePON,
                                vc_logonID,
        
                                ch_orderStatus,
                                vc_name,
                                vc_address1,
        
                                vc_address2,
                                vc_address3,
                                sm_lineCharge,
        
                                sm_upsCost,
                                vc_pickupName,
                                vc_pickupDate,
        
                                vc_pickupTime
                                )
                            VALUES(
                                '#this_CustomerPON#',
                                '#this_StockNumber#',
                                '#this_RSC#',
        
                                #this_OrdQty#,
                                '#this_CreateDate#',
                                '#this_ExtractDate#',
        
                                '#this_ShippingMethod#',
                                '#this_UPSTrackingN#',
        
                                #this_TotalCost#,
                                '#this_ShippingPickupInfo#',
        
                                '#this_aceInvoiceNumber_acenet#',
        
                                '#this_OrderNum#',
                                '#this_OrderLineNum#',
                                '#this_CommentsStorePON#',
                                '#this_LogonID#',
        
                                '#this_OrderStatus#',
                                '#this_Name#',
                                '#this_Address1#',
        
                                '#this_Address2#',
                                '#this_Address3#',
                                #this_LineCharge#,
        
                                #this_UpsCost#,
                                '#this_PickupName#',
                                '#this_PickupDate#',
        
                                '#this_PickupTime#'
                                )
                        </CFQUERY>
                        <CFSET counterInserted = counterInserted + 1>
                    <CFELSE>
                        <CFIF Trim(q_checkIfPresent.ch_upsTrackingN) NEQ "" AND Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) NEQ "1Z">
                            <CFSET message3 = message3 & "#this_CustomerPON# t## was udpated!<br />">
                        </CFIF>
                        <CFQUERY Name="q_updateAMZ1" Datasource="#application.bhsOrderInfo1#">
                            UPDATE tb_specialOrderListings
                            SET
        
                            vc_customerPON              = '#this_CustomerPON#',
                            <!--- vc_stockNumber        used below --->
                            ch_rsc                      = '#this_RSC#',
        
                            in_ordQty                   =  #this_OrdQty#,
                            dt_createDate               = '#this_CreateDate#',
                            dt_ExtractDate              = '#this_ExtractDate#',
        
                            vc_shippingMethod           = '#this_ShippingMethod#',
                            ch_upsTrackingN             = '#this_UPSTrackingN#',
        
                            sm_totalCost                = #this_TotalCost#,
                            vc_shippingPickupInfo       = '#this_ShippingPickupInfo#',
        
                            vc_aceInvoiceNumber_acenet  = '#this_aceInvoiceNumber_acenet#',
        
                            <!--- ch_orderNumber        used below --->
                            vc_commentsStorePON         = '#this_CommentsStorePON#',
                            vc_logonID                  = '#this_LogonID#',
        
                            ch_orderStatus              = '#this_OrderStatus#',
                            vc_name                     = '#this_Name#',
                            vc_address1                 = '#this_Address1#',
        
                            vc_address2                 = '#this_Address2#',
                            vc_address3                 = '#this_Address3#',
                            sm_lineCharge               = #this_LineCharge#,
        
                            sm_upsCost                  = #this_UpsCost#,
                            vc_pickupName               = '#this_PickupName#',
                            vc_pickupDate               = '#this_PickupDate#',
        
                            vc_pickupTime               = '#this_PickupTime#'    
        
                            WHERE vc_stockNumber  = '#this_StockNumber#'
                            AND   ch_orderNumber  = '#this_OrderNum#'
                        </CFQUERY>
                        <CFSET counterUpdated = counterUpdated + 1>
                    </CFIF><!--- 
                    <CFOUTPUT>
                        <TR ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
                            <TD>#this_CustomerPON#</TD>
                            <TD>#this_StockNumber#</TD>
                            <TD>#this_RSC#</TD>
        
                            <TD>#this_OrdQty#</TD>
                            <TD>#this_CreateDate#</TD>
                            <TD>#this_ExtractDate#</TD>
        
                            <TD>#this_ShippingMethod#</TD>
                            <TD>#this_UPSTrackingN#</TD>
        
                            <TD>#this_TotalCost#</TD>
                            <TD>#this_ShippingPickupInfo#</TD>
        
                            <TD>#this_aceInvoiceNumber_acenet#</TD>
        
                            <TD>#this_OrderNum#</TD>
                            <TD>#this_OrderLineNum#</TD>
                            <TD>#this_CommentsStorePON#</TD>
                            <TD>#this_LogonID#</TD>
        
                            <TD>#this_OrderStatus#</TD>
                            <TD>#this_Name#</TD>
                            <TD>#this_Address1#</TD>
        
                            <TD>#this_Address2#</TD>
                            <TD>#this_Address3#</TD>
                            <TD>#this_LineCharge#</TD>
        
                            <TD>#this_UpsCost#</TD>
                            <TD>#this_PickupName#</TD>
                            <TD>#this_PickupDate#</TD>
        
                            <TD>#this_PickupTime#</TD><!---  ---><!--- 
                            <TD>#BatteryDropshipFlag#</TD>
                            <TD>#ExtractStatusFlag#</TD>
                            
                            <TD>#this_AD#</TD> --->
                        </TR>
                    </CFOUTPUT> --->
                </CFIF>
            </CFLOOP>
        </TABLE>
        <CFSET total = counterInserted + counterUpdated>
        <CFSET message2 = "<SPAN STYLE=color:blueviolet>Inserted: " & counterInserted & "</SPAN><BR><SPAN STYLE=color:blue>Updated: " & counterUpdated & "</SPAN><BR>Total orders for the past 30 days: " & total>
        <cfoutput>
            2.)#message2#<br />
            3.)#message3#<br />
            4.)#message4#
        </cfoutput>