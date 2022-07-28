<STyle>TD{font:9px verdana}</STyle>
<CFINCLUDE TEMPLATE="notPublic.inc">
        <CFSETTING requestTimeOut = "3000">
        <CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
        <cfparam name="message3" type="string" default="message3: ">
        <cfparam name="message4" type="string" default="message4: ">
        <!--- 
        <CFSET thisTestFile = "#URL.latestFileName#"> --->
        <CFSET thisTestFile = "140627_190815_ACENET(3)">
        <!--- 
        <cfdump var="#thisTestFile#"> --->
        <!--- read and insert/update ------------------------------------------>
        <CFFILE ACTION="READ" FILE="E:\sites\buyHardwareSupplies\acenet\specialOrderListing\#thisTestFile#" VARIABLE="file_todaysSOL">
<!--- 
        <cfdump var="#file_todaysSOL#"> --->
<HR>
            <CFSET counterInserted = 0>
            <CFSET counterUpdated = 0>
            <table CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="white">
            <CFLOOP index="record" list="#file_todaysSOL#" delimiters="#chr(10)##chr(13)#">
                
                <!---workaround for CF's treatment of consecutive delimiters as one--->
                <CFSET record = Replace(record,  ",",  "~|",  "all")><!--- 
                abandoned this when I found that text file isn't using commas in amounts greater than 999.99
                <CFSET record = REReplace(record, "\$(.*?)\.", ",","one")> --->
                
                <!--- for when ace idiots make changes ---><!--- 
                <CFSET length = ListLen(record,"~")>
                <CFIF length NEQ 16>
                        <SPAN style="font-size:24px;color:red;">ACE CHANGED SOL AGAIN! TELL TONY!</SPAN><br />
                        <cfoutput>
                            <B>#length#</B><br />
                            #Replace(ListGetAt(record,1,"#chr(10)##chr(13)#"),"~|","~|<br />","all")#
                        </cfoutput><!--- 
                        <CFEXIT> --->
                </CFIF> --->
                <!--- 
           <cfdump var="#ListLen(record,"~")#"> --->
            
                    <CFSCRIPT>
                            this_CustomerPON             = Replace(ListGetAt(record,1,"~"),"|","","all");    
                            this_StockNumber             = Replace(ListGetAt(record,2,"~"),"|","","all");
                            this_OrdQty                  = Replace(ListGetAt(record,3,"~"),"|","","all");
                            
                            this_TotalCost               = Replace(ListGetAt(record,4,"~"),"|","","all");
                            this_MFGNumber               = Replace(ListGetAt(record,5,"~"),"|","","all");
                            this_CreateDate              = Replace(ListGetAt(record,6,"~"),"|","","all");
                            
                            this_ExtractDate             = Replace(ListGetAt(record,7,"~"),"|","","all");
                            this_OrderNum                = Replace(ListGetAt(record,8,"~"),"|","","all");   
                            this_RSC                     = Replace(ListGetAt(record,9,"~"),"|","","all");
                            
                            this_ShippingMethod          = Replace(ListGetAt(record,10,"~"),"|","","all");
                            this_UPSTrackingN            = Left(Replace(ListGetAt(record,11,"~"),"|","","all"),18);
                            this_ShippingPickupInfo      = Replace(ListGetAt(record,12,"~"),"|","","all");
                            
                            this_aceInvoiceNumber_acenet = Replace(ListGetAt(record,13,"~"),"|","","all");   
                            this_vendorName              = Replace(ListGetAt(record,14,"~"),"|","","all");                               
                            this_CommentsStorePON        = Replace(ListGetAt(record,15,"~"),"|","","all");   
                            this_LogonID                 = Replace(ListGetAt(record,16,"~"),"|","","all");   
        
                    </CFSCRIPT>
                    <cfoutput><TR>
                            <TD>#this_CustomerPON#</TD>
                            <TD>#this_StockNumber#</TD>
                            <TD>#this_OrdQty#</TD>
                            <TD>#this_TotalCost#</TD>
                            <TD>#this_MFGNumber#</TD>
                            <TD>#this_CreateDate#</TD>
                            <TD>#this_ExtractDate#</TD>
                            <TD>#this_OrderNum#</TD>
                            <TD>#this_RSC#</TD>
                            <TD>#this_ShippingMethod#</TD>
                            <TD>#this_UPSTrackingN#</TD>
                            <TD>#this_ShippingPickupInfo#</TD>
                            <TD>#this_aceInvoiceNumber_acenet#</TD>
                            <TD>#this_vendorName#</TD>
                            <TD>#this_CommentsStorePON#</TD>
                            <TD>#this_LogonID#</TD></TR>                                                           
                    </cfoutput>
            </CFLOOP></table>