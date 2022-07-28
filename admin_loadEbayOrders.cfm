<!--- ==========================================================================

Template:           admin_loadEbayOrders.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               3/17/2008  

Description:        mam's admin for loading ebay orders  

Notes:              (from admin_loadSpecialOrderListing_mam.cfm)
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="message1" DEFAULT="<SPAN STYLE=color:gray>(nothing yet)</SPAN>">
<CFPARAM NAME="message2" DEFAULT="<SPAN STYLE=color:gray>(nothing yet)</SPAN>">

<HEAD>
    <TITLE>EBAY</TITLE>
    <LINK REL="STYLESHEET" TYPE="text/css" HREF="styleSheet_admin.css">
    <STYLE>
        BODY{background-color:lightpink}
        TD{vertical-align:top;padding:5;white-space: nowrap}
        INPUT{font-family:tahoma;font-size:11px}
    </STYLE>
    <SCRIPT>
        self.resizeTo(500,800);
        self.moveTo(0,0);
        function openAcenet(url,windoww){
            win_right = window.open(url,windoww,'width=770,height=790,screenX=500,screenY=0,top=0,left=500,status=yes,menubar=yes,toolbar=yes,location=yes,resizable=yes,scrollbars=yes');
            win_right.focus();
        }
        function copyToClipBoard(thisObject){
            thisObject.innerText = thisObject.value;
            thisValue = thisObject.createTextRange();
            thisValue.execCommand("Copy");
            thisObject.style.backgroundColor = 'FFFFCC';
            alert("Text was copied!");
        }
        function selectThis(thisObject){
            thisObject.select();
        }
    </SCRIPT>
</HEAD>


<CFIF IsDefined("FORM.submit_uploadEbaySold")>

    <CFIF FORM.file_ebaySold NEQ "">
        <CFSETTING requestTimeOut = "3000">
        <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
        
        <CFSET path_destinationFolder = "E:\sites\buyHardwareSupplies\marketing\ebay\sold\">      
        
        
        <!--- upload ---------------------------------------------------------->
        <CFFILE ACTION="UPLOAD" FILEFIELD="file_ebaySold" DESTINATION="#path_destinationFolder#" NAMECONFLICT="overwrite">
        
        <CFSET fileName_original        = "#CFFILE.serverFile#">
        <CFSET fileName_originalDate    = "#CFFILE.dateLastAccessed#">
        <CFSET fileName_new             = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & fileName_original>
        <CFSET path_destinationFile_old = path_destinationFolder & fileName_original>
        <CFSET path_destinationFile_new = path_destinationFolder & fileName_new>
        
        <CFIF CFFILE.FileWasSaved EQ "YES">
            <CFSET message1 = "<B>" & fileName_original & "</B> <SPAN STYLE=color:red>(date of file: " & DateFormat(fileName_originalDate,"m/d/yy") & ")</SPAN><BR>was saved as<BR><B>" & fileName_new & "</B><BR>on the BHS server successfully.<BR>">
        <CFELSE>
            <CFSET message1 = "<SPAN STYLE=color:red>Nothing was uploaded! Tell Tony.<BR>">
            <CFEXIT>
        </CFIF>
        
        <!--- rename ---------------------------------------------------------->
        <CFFILE ACTION="RENAME" SOURCE="#path_destinationFile_old#" DESTINATION="#path_destinationFile_new#">
        
        <!--- query of the CSV file --->
        <CFQUERY NAME="q_ebayOrders" DATASOURCE="dsn_csvFiles">
            SELECT  [Sales Record Number]	AS	this_SalesRecordNumber,
                    [User Id]	            AS	this_UserId,
                    [Buyer Fullname]	    AS	this_BuyerFullname,
                    [Buyer Phone Number]	AS	this_BuyerPhoneNumber,
                    [Buyer Email]           AS	this_BuyerEmail,
                    [Buyer Address 1]       AS	this_BuyerAddress1,
                    [Buyer Address 2]	    AS	this_BuyerAddress2,
                    [Buyer City]	        AS	this_BuyerCity,
                    [Buyer State]	        AS	this_BuyerState,
                    [Buyer Zip]	            AS	this_BuyerZip,
                    [Buyer Country]	        AS	this_BuyerCountry,    <!--- 
                    [Item Number]	        AS	this_ItemNumber, --->
                    [Item ID]	        AS	this_ItemNumber,<!--- 
                    [Escrow ID]	            AS	this_EscrowID, --->
                    [Item Title]	        AS	this_ItemTitle,
                    [Quantity]	            AS	this_Quantity,
                    [Sale Price]	        AS	this_SalePrice,
                    [Shipping And Handling]	AS	this_ShippingAndHandling,<!--- 
                    [US Tax]	            AS	this_USTax, --->
                    [Sales Tax]	            AS	this_USTax,
                    [Insurance]	            AS	this_Insurance,
                    [Total Price]	        AS	this_TotalPrice,
                    [Payment Method]	    AS	this_PaymentMethod,
                    [Sale Date]	            AS	this_SaleDate,
                    [Checkout Date]	        AS	this_CheckoutDate,
                    [Paid on Date]	        AS	this_PaidonDate,
                    [Shipped on Date]	    AS	this_ShippedonDate,
                    [Feedback Left]	        AS	this_FeedbackLeft,
                    [Feedback Received]	    AS	this_FeedbackReceived,
                    [Notes to Yourself]	    AS	this_NotestoYourself,
                    [PayPal Transaction ID]	AS	this_PayPalTransactionID,
                    [Custom Label]	        AS	this_CustomLabel,
                    [Private Notes]	        AS	this_PrivateNotes,
                    [Product ID Type]	    AS	this_ProductIDType,
                    [Product ID Value]	    AS	this_ProductIDValue,
                    [Product ID Value 2]	AS	this_ProductIDValue2,
                    [Listed On]	            AS	this_ListedOn,
                    [Sold On]	            AS	this_SoldOn,
                    [Shipping Service]	    AS	this_ShippingService,
                    [Transaction ID]	    AS	this_TransactionID_wait,
                    [Order ID]	            AS	this_OrderID,
                    [Variation Details]             AS this_VariationDetails,
                    [Product Reference ID]          AS this_ProductReferenceID,
                    [Tracking Number]               AS this_TrackingNumber,
                    [Global Shipping Reference ID]  AS this_GlobalShippingReferenceID,
                    [Ship To Address 1]             AS this_ShipToAddress1,
                    [Ship To Address 2]             AS this_ShipToAddress2,
                    [Ship To City]                  AS this_ShipToCity,
                    [Ship To State]                 AS this_ShipToState,
                    [Ship To Zip]                   AS this_ShipToZip,
                    [Ship To Country]               AS this_ShipToCountry
            FROM #path_destinationFile_new#<!--- 
            ORDER BY this_SalesRecordNumber --->
            WHERE Len([Transaction ID]) = 13
        </CFQUERY>
        <CFQUERY NAME="q_ebayOrders_0" DATASOURCE="dsn_csvFiles">
            SELECT  [Transaction ID]
            FROM #path_destinationFile_new#<!--- 
            ORDER BY this_SalesRecordNumber --->
            WHERE Len([Transaction ID]) <> 13
        </CFQUERY>
        <cfdump var="#q_ebayOrders_0#">
        <!--- show *below* the first table --->
        <DIV STYLE="position:absolute;top:660;left:0">        
            <TABLE CELLPADDING="1" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
                <TR>
                    <TD>SalesRecordNumber</TD>
                    <TD>UserId</TD>
                    <TD>BuyerFullname</TD>
                    <TD>BuyerPhoneNumber</TD>
                    <TD>BuyerEmail</TD>
                    <TD>BuyerAddress1</TD>
                    <TD>BuyerAddress2</TD>
                    <TD>BuyerCity</TD>
                    <TD>BuyerState</TD>
                    <TD>BuyerZip</TD>
                    <TD>BuyerCountry</TD>
                    <TD>ItemNumber</TD>
                    <TD>EscrowID</TD>
                    <TD>ItemTitle</TD>
                    <TD>Quantity</TD>
                    <TD>SalePrice</TD>
                    <TD>ShippingAndHandling</TD>
                    <TD>USTax</TD>
                    <TD>Insurance</TD>
                    <TD>TotalPrice</TD>
                    <TD>PaymentMethod</TD>
                    <TD>SaleDate</TD>
                    <TD>CheckoutDate</TD>
                    <TD>PaidonDate</TD>
                    <TD>ShippedonDate</TD>
                    <TD>FeedbackLeft</TD>
                    <TD>FeedbackReceived</TD>
                    <TD>NotestoYourself</TD>
                    <TD>PayPalTransactionID</TD>
                    <TD>CustomLabel</TD>
                    <TD>PrivateNotes</TD>
                    <TD>ProductIDType</TD>
                    <TD>ProductIDValue</TD>
                    <TD>ProductIDValue2</TD>
                    <TD>ListedOn</TD>
                    <TD>SoldOn</TD>
                    <TD>ShippingService</TD>
                    <TD>TransactionID</TD>
                    <TD>OrderID</TD>
                    <TD>VariationDetails</TD>
                    <TD>ProductReferenceID</TD>
                    <TD>TrackingNumber</TD>
                    <TD>GlobalShippingReferenceID</TD>
                    <TD>ShipToAddress1</TD>
                    <TD>ShipToAddress2</TD>
                    <TD>ShipToCity</TD>
                    <TD>ShipToState</TD>
                    <TD>ShipToZip</TD>
                    <TD>ShipToCountry</TD>
                </TR>
                
                <CFSET counterInserted = 0>
                <CFSET counterUpdated = 0>
                <CFLOOP QUERY="q_ebayOrders">
                    <CFSCRIPT>
                        this_TransactionID = PrecisionEvaluate(this_TransactionID_wait * 2 / 2);
                    </CFSCRIPT>
                    <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                        SELECT pk_ebayOrderID
                        FROM tb_ebayOrders
                        WHERE vc_TransactionID = '#this_TransactionID#'
                    </CFQUERY>
                    <CFIF q_checkIfPresent.RecordCount EQ 0>
                        <CFQUERY Name="i_ebayOrders" Datasource="#application.bhsOrderInfo1#">
                            INSERT tb_ebayOrders(    
                                vc_SalesRecordNumber,
                                vc_UserId,
                                vc_BuyerFullname,
                                vc_BuyerPhoneNumber,                                
                                vc_BuyerEmail,
                                
                                vc_BuyerAddress1,
                                vc_BuyerAddress2,
                                vc_BuyerCity,                                
                                vc_BuyerState,
                                vc_BuyerZip,
                                vc_BuyerCountry,
                                
                                vc_ItemNumber,
                                <!--- 
                                vc_EscrowID, --->
                                vc_ItemTitle,
                                in_Quantity,
                                sm_SalePrice,
                                
                                sm_ShippingAndHandling,
                                sm_USTax,
                                sm_Insurance,
                                sm_TotalPrice,
                                
                                vc_PaymentMethod,
                                dt_SaleDate,
                                dt_CheckoutDate,
                                dt_PaidonDate,
                                
                                dt_ShippedonDate,
                                vc_FeedbackLeft,
                                vc_FeedbackReceived,
                                vc_NotestoYourself,
                                
                                vc_PayPalTransactionID,
                                vc_CustomLabel,
                                vc_PrivateNotes,
                                vc_ProductIDType,
                                
                                
                                vc_ProductIDValue,
                                vc_ProductIDValue2,
                                vc_ListedOn,
                                vc_SoldOn,
                                
                                vc_ShippingService,
                                vc_TransactionID,
                                vc_OrderID,
                                
                                vc_VariationDetails,
                                vc_ProductReferenceID,
                                vc_TrackingNumber,
                                vc_GlobalShippingReferenceID,
                                
                                <!--- see https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/17wqXszyd1GtHg29WpoTR_NcdrUTsCEoBmuGINB6IaYE/edit#gid=0 --->
                                vc_BuyerAddress1_0,
                                vc_BuyerAddress2_0,
                                vc_BuyerCity_0,
                                vc_BuyerState_0,
                                vc_BuyerZip_0,
                                vc_BuyerCountry_0
                                )
                                VALUES(
                                    '#this_SalesRecordNumber#',
                                    '#this_UserId#',
                                    '#this_BuyerFullname#',
                                    '#this_BuyerPhoneNumber#',                                    
                                    '#this_BuyerEmail#',
                                    
                                    <!--- see https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/17wqXszyd1GtHg29WpoTR_NcdrUTsCEoBmuGINB6IaYE/edit#gid=0 --->
                                    '#this_ShipToAddress1#',
                                    '#this_ShipToAddress2#',
                                    '#this_ShipToCity#',
                                    '#this_ShipToState#',
                                    '#this_ShipToZip#',
                                    '#this_ShipToCountry#',
                                    
                                    '#this_ItemNumber#',
                                    <!--- 
                                    '#this_EscrowID#', --->
                                    '#this_ItemTitle#',
                                    #this_Quantity#,
                                    #this_SalePrice#,
                                    
                                    #this_ShippingAndHandling#,
                                    #this_USTax#,
                                    #this_Insurance#,
                                    #this_TotalPrice#,
                                    
                                    '#this_PaymentMethod#',
                                    '#this_SaleDate#',
                                    '#this_CheckoutDate#',
                                    '#this_PaidonDate#',
                                    
                                    '#this_ShippedonDate#',
                                    '#this_FeedbackLeft#',
                                    '#this_FeedbackReceived#',
                                    '#this_NotestoYourself#',
                                    
                                    '#this_PayPalTransactionID#',
                                    '#this_CustomLabel#',
                                    '#this_PrivateNotes#',
                                    '#this_ProductIDType#',
                                    
                                    '#this_ProductIDValue#',
                                    '#this_ProductIDValue2#',
                                    '#this_ListedOn#',
                                    '#this_SoldOn#',
                                    
                                    '#this_ShippingService#',
                                    '#this_TransactionID#',
                                	'#this_OrderID#',                                	
                                	
                                    '#this_VariationDetails#',
                                    '#this_ProductReferenceID#',
                                    '#this_TrackingNumber#',             
                                    '#this_GlobalShippingReferenceID#',
                                    
                                    <!--- see https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/17wqXszyd1GtHg29WpoTR_NcdrUTsCEoBmuGINB6IaYE/edit#gid=0 --->
                                    '#this_BuyerAddress1#',
                                    '#this_BuyerAddress2#',
                                    '#this_BuyerCity#',             
                                    '#this_BuyerState#',
                                    '#this_BuyerZip#',
                                    '#this_BuyerCountry#'
                                )
                        </CFQUERY>
                        <CFSET counterInserted = counterInserted + 1>
                    <CFELSE>
                        <CFQUERY Name="u_ebayOrders" Datasource="#application.bhsOrderInfo1#">
                            UPDATE tb_ebayOrders
                            SET 
                                <CFIF this_SalesRecordNumber NEQ ''>
                                    vc_SalesRecordNumber    = '#this_SalesRecordNumber#',
                                </CFIF>
                                vc_UserId               = '#this_UserId#',
                                vc_BuyerFullname        = '#this_BuyerFullname#',
                                vc_BuyerPhoneNumber     = '#this_BuyerPhoneNumber#',                                    
                                vc_BuyerEmail           = '#this_BuyerEmail#',
                                
                                <!--- see https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/17wqXszyd1GtHg29WpoTR_NcdrUTsCEoBmuGINB6IaYE/edit#gid=0 --->
                                vc_BuyerAddress1        = '#this_ShipToAddress1#',
                                vc_BuyerAddress2        = '#this_ShipToAddress2#',
                                vc_BuyerCity            = '#this_ShipToCity#',                                  
                                vc_BuyerState           = '#this_ShipToState#',   
                                vc_BuyerZip             = '#this_ShipToZip#',     
                                vc_BuyerCountry         = '#this_ShipToCountry#', 
                                
                                vc_ItemNumber           = '#this_ItemNumber#',
                                    <!--- 
                                vc_EscrowID             = '#this_EscrowID#', --->
                                vc_ItemTitle            = '#this_ItemTitle#',
                                in_Quantity             = #this_Quantity#,
                                sm_SalePrice            = #this_SalePrice#,
                                    
                                sm_ShippingAndHandling  = #this_ShippingAndHandling#,
                                sm_USTax                = #this_USTax#,
                                sm_Insurance            = #this_Insurance#,
                                sm_TotalPrice           = #this_TotalPrice#,
                                    
                                vc_PaymentMethod        = '#this_PaymentMethod#',
                                dt_SaleDate             = '#this_SaleDate#',
                                dt_CheckoutDate         = '#this_CheckoutDate#',
                                dt_PaidonDate           = '#this_PaidonDate#',
                                    
                                dt_ShippedonDate        = '#this_ShippedonDate#',
                                vc_FeedbackLeft         = '#this_FeedbackLeft#',
                                vc_FeedbackReceived     = '#this_FeedbackReceived#',
                                vc_NotestoYourself      = '#this_NotestoYourself#',
                                    
                                vc_PayPalTransactionID  = '#this_PayPalTransactionID#',
                                vc_CustomLabel          = '#this_CustomLabel#',
                                vc_PrivateNotes         = '#this_PrivateNotes#',
                                vc_ProductIDType        = '#this_ProductIDType#',
                                    
                                vc_ProductIDValue       = '#this_ProductIDValue#',
                                vc_ProductIDValue2      = '#this_ProductIDValue2#',
                                vc_ListedOn             = '#this_ListedOn#',
                                vc_SoldOn               = '#this_SoldOn#',
                                    
                                vc_ShippingService      = '#this_ShippingService#',
                                <!--- vc_TransactionID is in the WHERE --->
                                vc_OrderID              = '#this_OrderID#',
                                
                                vc_VariationDetails          = '#this_VariationDetails#',         
                                vc_ProductReferenceID        = '#this_ProductReferenceID#',       
                                vc_TrackingNumber            = '#this_TrackingNumber#',           
                                vc_GlobalShippingReferenceID = '#this_GlobalShippingReferenceID#',
                                
                                <!--- see https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/17wqXszyd1GtHg29WpoTR_NcdrUTsCEoBmuGINB6IaYE/edit#gid=0 --->
                                vc_BuyerAddress1_0           = '#this_BuyerAddress1#',
                                vc_BuyerAddress2_0           = '#this_BuyerAddress2#',
                                vc_BuyerCity_0               = '#this_BuyerCity#',    
                                vc_BuyerState_0              = '#this_BuyerState#',   
                                vc_BuyerZip_0                = '#this_BuyerZip#',     
                                vc_BuyerCountry_0            = '#this_BuyerCountry#'  
                            
                            WHERE pk_ebayOrderID = #q_checkIfPresent.pk_ebayOrderID#
                            AND vc_TransactionID = '#this_TransactionID#'
                        </CFQUERY>
                        <CFSET counterUpdated = counterUpdated + 1>
                    </CFIF>
                    <CFOUTPUT>   
                        <TR STYLE="color:<CFIF q_checkIfPresent.RecordCount EQ 0>blueviolet<CFELSE>blue</CFIF>">
                            <TD>#this_SalesRecordNumber#</TD>
                            <TD>#this_UserId#</TD>
                            <TD>#this_BuyerFullname#</TD>
                            <TD>#this_BuyerPhoneNumber#</TD>                            
                            <TD>#this_BuyerEmail#</TD>
                            
                            <TD>#this_BuyerAddress1#</TD>
                            <TD>#this_BuyerAddress2#</TD>
                            <TD>#this_BuyerCity#</TD>                            
                            <TD>#this_BuyerState#</TD>
                            <TD>#this_BuyerZip#</TD>
                            <TD>#this_BuyerCountry#</TD>
                            
                            <TD>#this_ItemNumber#</TD>
                            <TD>this_EscrowID</TD>
                            <TD>#this_ItemTitle#</TD>
                            <TD>#this_Quantity#</TD>
                            <TD>#this_SalePrice#</TD>
                            
                            <TD>#this_ShippingAndHandling#</TD>
                            <TD>#this_USTax#</TD>
                            <TD>#this_Insurance#</TD>
                            <TD>#this_TotalPrice#</TD>
                            
                            <TD>#this_PaymentMethod#</TD>
                            <TD>#this_SaleDate#</TD>
                            <TD>#this_CheckoutDate#</TD>
                            <TD>#this_PaidonDate#</TD>
                            
                            <TD>#this_ShippedonDate#</TD>
                            <TD>#this_FeedbackLeft#</TD>
                            <TD>#this_FeedbackReceived#</TD>
                            <TD>#this_NotestoYourself#</TD>
                            
                            <TD>#this_PayPalTransactionID#</TD>
                            <TD>#this_CustomLabel#</TD>
                            <TD>#this_PrivateNotes#</TD>
                            <TD>#this_ProductIDType#</TD>
                            
                            <TD>#this_ProductIDValue#</TD>
                            <TD>#this_ProductIDValue2#</TD>
                            <TD>#this_ListedOn#</TD>
                            <TD>#this_SoldOn#</TD>
                            
                            <TD>#this_ShippingService#</TD>
                            <TD>#this_TransactionID#</TD>
                            <TD>#this_OrderID#</TD>
                            
                            <TD>#this_VariationDetails#</TD>
                            <TD>#this_ProductReferenceID#</TD>
                            <TD>#this_TrackingNumber#</TD>             
                            <TD>#this_GlobalShippingReferenceID#</TD>
                            
                            <!--- see https://docs.google.com/a/buyhardwaresupplies.com/spreadsheets/d/17wqXszyd1GtHg29WpoTR_NcdrUTsCEoBmuGINB6IaYE/edit#gid=0 --->
                            <TD>#this_BuyerAddress1#</TD>
                            <TD>#this_BuyerAddress2#</TD>
                            <TD>#this_BuyerCity#</TD>             
                            <TD>#this_BuyerState#</TD>
                            <TD>#this_BuyerZip#</TD>
                            <TD>#this_BuyerCountry#</TD>
                        </TR>
                    </CFOUTPUT>      
                </CFLOOP>
            </TABLE>
        </DIV>
        <CFSET total = counterInserted + counterUpdated>
        <CFSET message2 = "<SPAN STYLE=color:blueviolet>Inserted: " & counterInserted & "</SPAN><BR><SPAN STYLE=color:blue>Updated: " & counterUpdated & "</SPAN><BR>Total orders for the past 90 days: " & total> 
    <CFELSE>
        <CFSET message2 = "<SPAN STYLE=color:red>No file was submitted!</SPAN> Tell Tony.">
    </CFIF>
</CFIF> 




<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
    <TR>
    	<TD CLASS="header">
            Upload eBay Orders (EBAY)</TD>
    <TR>
    	<TD>
            This admin inserts and updates orders from eBay into the BHS orders database.<BR><BR>
    <TR>
    	<TD>
            <B>Step 1.) Log in to eBay</B><br>
            Log in to <A HREF="javascript:openAcenet('http://k2b-bulk.ebay.com/ws/eBayISAPI.dll?SMDownloadRequest&ssPageName=STRK:ME:LNLK','win_ebay')">eBay</A><BR>
            User ID:  buy-hardware-supplies<BR>
            Password: ebay_bhs</TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 2.) - Create a Download Request</B><br>
            a.) Listings and records: Select "Sold"<BR>
            b.) Date Range: Select third button and select "Last 90 days"<BR>
            c.) Email address: Replace the one there with gmbilbao@gmail.com<BR>
            d.) Click the "Save" button.<BR>
            e.) Close the window.<BR></TD>
    </TR>
    <TR>
    	<TD>
            <B>Step 3.) - When email is received...</B><BR>
            a.) Go to your gmail inbox, check the box for the email from  "downloadcenter" with<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            subject "Sold Items Download Request Completed", then click the "Archive",<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            button and close gmail.<BR>
            b.) Go to <A HREF="javascript:openAcenet('http://k2b-bulk.ebay.com/ws/eBayISAPI.dll?SMDownloadPickup&ssPageName=STRK:ME:LNLK','win_ebay')">View Completed Downloads</A>. (Log in again if needed.)<BR>
            c.) Click on "Download" for the item at the top of the list.<BR> 
            d.) Close the eBay window.<BR>
            e.) Download the file to your EBAY folder.<BR></TD>
    </TR>
    <TR>
        <FORM ENCTYPE="multipart/form-data" METHOD="post">
    	<TD>
            <B>Step 4.)</B><BR>
            a.) Click the Browse button and go to the EBAY folder, then double-click on TODAY'S<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;FileExchange_Response_xxxxxxx.csv<BR>
            <INPUT TYPE="file" NAME="file_ebaySold" STYLE="width:400"><BR>
            b.) Click the button below and wait for results.<BR>
            <INPUT TYPE="Submit" NAME="submit_uploadEbaySold" VALUE="Upload eBay orders now." ONCLICK="this.value='Please wait, danke.';"></TD>
        </TD>
        </FORM>
    </TR>
    <TR>
        <TD<!---  ONCLICK="copyToClipBoard(id_textToCopy);this.style.backgroundColor='FFFFCC'" --->>
            <B>Step 5.) Get Results</B><br><BR>
            IM the following results to Tony and Lala:<BR><BR>
            <CFOUTPUT>
                #DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "hh:mm tt")#<BR>
                #message1#
                #message2#
            </CFOUTPUT><HR>
            <TEXTAREA ID="id_textToCopy" STYLE="visibility:visible">
                <CFOUTPUT>
                    #DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "hh:mm tt")##chr(10)#
                    #message1##chr(10)# 
                    #message2##chr(10)# 
                </CFOUTPUT>
            </TEXTAREA></TD>
    </TR>
</TABLE><!--- 
<TEXTAREA ID="id_textToCopy" STYLE="visibility:hidden">
    <CFOUTPUT>
        #chr(10)#
        #message1##chr(10)# 
        #message2##chr(10)# 
    </CFOUTPUT>
</TEXTAREA> --->













