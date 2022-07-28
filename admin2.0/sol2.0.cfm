<!--- ==========================================================================

Template:           sol2.0.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               Tony 1/03/17 4:57P Tuesday

Description:        update tNs in sol table

Notes:              from admin_loadSpecialOrderListing_mam.cfm
                    if ace changes column headers, just move to querying the 
                    csv moving forward like "test_csvODBC.cfm". right now just
                    wanted to get something working right away----or now that 
                    I know how, BCP
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>tb_SOL</TITLE>
<STYLE>
    TABLE{border-collapse: collapse;}
    BODY{font-size:13px;font-family:tahoma;}
    TD{font-size:10px;font-family:tahoma;white-space: nowrap;border:1px solid gray}
</STYLE>
<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<cfparam name="fileThere" type="boolean" default=0>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_SOL</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<CFIF IsDefined("url.go")>
    <CFSETTING requestTimeOut = "3000">
    <cfparam name="message3" type="string" default="">
    <cfparam name="message4" type="string" default="">

    <!--- read and insert/update ------------------------------------------>
    <CFFILE ACTION="READ" FILE="C:\Z\extractedCat2Cat1\sol.csv" VARIABLE="file_todaysSOL">
        <TABLE>
            <TR>
                <TD>CustomerPON</TD>
                <TD>StockNumber</TD>
                <TD>OrdQty</TD>
                <TD>TotalCost</TD>
                <!--- <TD>MFGNumber</TD> --->
                <TD>CreateDate</TD>
                <TD>ExtractDate</TD>
                <TD>OrderNum</TD>
                <TD>RSC</TD>
                <TD>ShippingMethod</TD>
                <TD>UPSTrackingN</TD>
                <TD>ShippingPickupInfo</TD>
                <TD>aceInvoiceNumber_acenet</TD>
                <TD>vendorName</TD>
                <TD>CommentsStorePON</TD>
                <TD>LogonID</TD>
            </TR>
    <CFSET counterInserted = 0>
    <CFSET counterUpdated = 0>
    <CFLOOP index="record" list="#file_todaysSOL#" delimiters="#chr(10)##chr(13)#"><!--- would the "file" attribute of cfloop work for this as well? --->

        <!--- temp workaround for the comma in "sammy davis, Jr." --->
        <CFSET record = ReplaceNoCase(record,  ", jr" ,  " jr" ,  "one")>
        <CFSET record = ReplaceNoCase(record,  ", Inc",  " Inc",  "one")>

        <!---workaround for CF's treatment of consecutive delimiters as one--->
        <!--- cf has since added the "includeEmptyValues" attribute.  --->
        <CFSET record = Replace(record,  ",",  "~|",  "all")>

        <!--- for when ace idiots make changes --->
        <CFSET length = ListLen(record,"~")>
        <CFIF length NEQ 16><!--- 16 + 1 comma at end --->
                <SPAN style="font-size:24px;color:red;">ACE CHANGED SOL AGAIN! TELL TONY!</SPAN><br />
                <cfoutput>
                    <B>#length#</B> instead of 16<br />
                    #Replace(ListGetAt(record,1,","),"~|","--A<br />B--","all")#
                </cfoutput>
                <CFEXIT>
        </CFIF>

        <!---don't get first line which has column names nor superfluous lines that are missing the SKU --->
        <!--- see http://spreadsheets.google.com/a/buyhardwaresupplies.com/ccc?key=tAWOABbxX_1Ce_XYjrVaUMA&hl=en --->
        <CFIF Left(ListGetAt(record,1,"~"),3) NEQ "Cus" AND Len(ListGetAt(record,2,"~")) GTE 5>
            <CFSCRIPT>
                    this_CustomerPON             = Replace(ListGetAt(record, 1,"~"),"|","","all");    
                    this_StockNumber             = Replace(ListGetAt(record, 2,"~"),"|","","all");
                    this_OrdQty                  = Replace(ListGetAt(record, 3,"~"),"|","","all");
                    this_TotalCost               = Replace(ListGetAt(record, 4,"~"),"|","","all");
                    // this_MFGNumber               = Replace(ListGetAt(record, 5,"~"),"|","","all");
                    this_CreateDate              = Replace(ListGetAt(record, 5,"~"),"|","","all");
                    this_ExtractDate             = Replace(ListGetAt(record, 6,"~"),"|","","all");
                    this_OrderNum                = Replace(ListGetAt(record, 7,"~"),"|","","all");   
                    this_RSC                     = Replace(ListGetAt(record, 8,"~"),"|","","all");
                    this_ShippingMethod          = Replace(ListGetAt(record, 9,"~"),"|","","all");
                    this_UPSTrackingN            = Replace(ListGetAt(record,10,"~"),"|","","all");
                    this_ShippingPickupInfo      = Replace(ListGetAt(record,11,"~"),"|","","all");
                    this_aceInvoiceNumber_acenet = Replace(ListGetAt(record,12,"~"),"|","","all");   
                    this_vendorName              = Replace(ListGetAt(record,13,"~"),"|","","all");                               
                    this_CommentsStorePON        = Replace(ListGetAt(record,14,"~"),"|","","all");   
                    this_LogonID                 = Replace(ListGetAt(record,15,"~"),"|","","all");   
                    //16 is blank because there's a comma after 15
                    if(this_CustomerPON EQ '0051969-181102-0442223194'){
                        this_CustomerPON = '0442223194';
                    } 
                    if(this_CustomerPON EQ '0051969-181123-0248516841'){
                        this_CustomerPON = '0248516841';
                    } 
                    if(this_CustomerPON EQ '0051969-181214-1227296090'){
                        this_CustomerPON = '1227296090';
                    } 
                    // 5/26/20 9:35A Tuesday
                    if(this_CustomerPON EQ 'DAVID KENNETT'){
                        this_CustomerPON = 'B312410274';
                    } 
                    // 5/30/20 9:03A Saturday
                    if(this_ShippingPickupInfo EQ 'BECKY LULOFF'){
                        this_CustomerPON = 'B214435742';
                        this_CommentsStorePON = 'B214435742';
                    } 
                    // 7/26/20 10:13A Sunday
                    if(this_CustomerPON EQ 'BHS2007251551'){
                        this_CustomerPON = 'BHS2007251';
                    } 

            </CFSCRIPT><!--- 
                        <CFDUMP VAR="#variables#" EXPAND="yes"><CFEXIT> --->
            <!---stockNumber/orderNumber combination is always unique and each is always present--->
            <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhsOrderInfo1#">
                SELECT *
                FROM tb_specialOrderListings
                WHERE vc_stockNumber = '#this_StockNumber#'
                AND ch_orderNumber = '#this_OrderNum#'
            </CFQUERY>

            <CFIF q_checkIfPresent.RecordCount EQ 0>
                <!--- if something other than a 1Z tN is coming in, message4 --->
                <CFIF Trim(this_UPSTrackingN) NEQ "" AND Left(Trim(this_UPSTrackingN),2) NEQ "1Z">
                    <CFSET message4 = message4 & "check the t## for #this_CustomerPON#" & chr(13)>
                </CFIF>
                <!--- re above, this is rare, since SOL downloaded right after orders are placed, not giving ace any time to insert a tracking number --->
                    <CFQUERY Name="q_sol" Datasource="#application.bhsOrderInfo1#">
                        INSERT tb_specialOrderListings(
                            vc_customerPON,
                            vc_stockNumber,
                            in_ordQty,
                            
                            sm_totalCost,
                            -- vc_MFGnumber,
                            dt_createDate,
                            
                            dt_ExtractDate,
                            ch_orderNumber,
                            ch_rsc,
                            
                            vc_shippingMethod,
                            ch_upsTrackingN,
                            vc_shippingPickupInfo,

                            vc_aceInvoiceNumber_acenet,
                            vc_vendorName,
                            vc_commentsStorePON,
                            vc_logonID
                            )
                        VALUES(
                            '#this_CustomerPON#',
                            '#this_StockNumber#',
                            #this_OrdQty#,
                            
                            #this_TotalCost#,<!--- 
                                                        -- '#this_MFGNumber#', --->
                            '#this_CreateDate#',
                            
                            '#this_ExtractDate#',
                            '#this_OrderNum#',
                            '#this_RSC#',
                            
                            '#this_ShippingMethod#',
                            '#this_UPSTrackingN#',
                            '#this_ShippingPickupInfo#',
                            
                            '#this_aceInvoiceNumber_acenet#',
                            '#this_vendorName#',
                            '#this_CommentsStorePON#',
                            '#this_LogonID#'
                            )
                    </CFQUERY>
                <CFSET counterInserted = counterInserted + 1>
            <CFELSE>
                <!--- why is this from q_checkIfPresent and not from  this_... from cfscript above? -> because it wants to know what's already there, not what's coming in now--->
                <CFIF            Trim(q_checkIfPresent.ch_upsTrackingN)    NEQ "" 
                        AND Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) NEQ "1Z" 
                        AND Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) NEQ "94" 
                        AND Left(Trim(q_checkIfPresent.ch_upsTrackingN),1) NEQ "4" 
                        AND DateDiff('d', this_CreateDate, now()) LT 5>
                    <CFSET message3 = message3 & "#this_CustomerPON# t## was udpated by other than the three" & chr(13)>
                </CFIF>

                <!--- if what's coming in is different than what's already there and it's not a 1Z --->
                <CFIF Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) NEQ Left(Trim(this_UPSTrackingN),2)  AND Left(Trim(this_UPSTrackingN),2) NEQ "1z">
                    <CFSET contatenatedTn = "#q_checkIfPresent.ch_upsTrackingN#" & "_" & "#this_UPSTrackingN#">
                <CFELSE>
                    <CFSET contatenatedTn = "#this_UPSTrackingN#" & "_" & "#q_checkIfPresent.ch_upsTrackingN#">
                </CFIF>



                <CFSCRIPT>
                    // //if 1Z already exists, leave it alone (overwrite with itself)
                    // if(Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) EQ "1Z"){
                    //     //leave it alone
                    //     contatenatedTn = '#q_checkIfPresent.ch_upsTrackingN#';

                    // //else if nothing exists, update
                    // }else if(Trim(q_checkIfPresent.ch_upsTrackingN) EQ ""){
                    //     contatenatedTn = '#this_UPSTrackingN#';


                    // //if something exists that's NOT 1Z, update if 1Z coming in
                    // }else if(Left(Trim(q_checkIfPresent.ch_upsTrackingN),2) NEQ "1Z" AND Left(Trim(this_UPSTrackingN),2) EQ "1Z"){
                    //     contatenatedTn = "#this_UPSTrackingN#" & "_" & "#q_checkIfPresent.ch_upsTrackingN#";

                    // //add whatever to a pro number?
                    // }else{
                    //     contatenatedTn = "#q_checkIfPresent.ch_upsTrackingN#" & "~" & "#this_UPSTrackingN#";
                    // }

                    
                        contatenatedTn = '#this_UPSTrackingN#';

                    // 7/03/20 2:00P Friday
                    // let's do it like this now:
                    // if my note's in there and what's coming in is blank, leave my notes

                    // else, if
                </CFSCRIPT>
                <!--- what's this for again??? --->
<!--- 


      WHEN LEFT(tbsol.ch_upsTrackingN,2) = '1Z' THEN       
            '1'               
      --usps 
      WHEN LEFT(tbsol.ch_upsTrackingN,2) = '94' AND LEN(tbsol.ch_upsTrackingN) = 22 THEN        
            '3'               
      --fedex 
      WHEN LEFT(tbsol.ch_upsTrackingN,1) = '4' AND LEN(tbsol.ch_upsTrackingN) = 12 THEN        
            '2'               
      --other
      ELSE 
            '5'         --->



                <!--- the only thing that's gonna get updated after the line is created is 
                dt_ExtractDate, ch_upsTrackingN and vc_aceInvoiceNumber_acenet -- so only update these, 
                and we don't want to upset corrections we may have made to
                vc_customerPON and vc_commentsStorePON  ---><!--- 
                yeah, but vc_customerPON should not get corrected so we know what PO THEY have for the
                order and we'll just correct vc_commentsStorePON; so I uncommented it so it gets
                updated again with what they had, kuz I had made corrections on it --->
                <CFQUERY Name="q_updateAMZ1" Datasource="#application.bhsOrderInfo1#">
                    UPDATE tb_specialOrderListings
                    SET
                        vc_customerPON             = '#this_CustomerPON#',            
                        -- <!--- vc_stockNumber          used below --->           
                        -- in_ordQty                  = #this_OrdQty#,

                        -- sm_totalCost               = #this_TotalCost#,   <!---              
                                                -- vc_MFGnumber               = '#this_MFGNumber#',   --->            
                        -- dt_createDate              = '#this_CreateDate#',

                    dt_ExtractDate             = '#this_ExtractDate#',            
                        -- <!--- ch_orderNumber        used below --->                 
                        -- ch_rsc                     = '#this_RSC#',

                        -- vc_shippingMethod          = '#this_ShippingMethod#',         
                    ch_upsTrackingN            = '#Left(contatenatedTn, 50)#',  
                        -- vc_shippingMethodhippingPickupInfo      = '#this_ShippingPickupInfo#',
                    
                    vc_aceInvoiceNumber_acenet = '#this_aceInvoiceNumber_acenet#'
                        -- vc_vendorName              = '#this_vendorName#',             
                        -- vc_commentsStorePON        = '#this_CommentsStorePON#',       
                        -- vc_logonID                 = '#this_LogonID#'
                    
                    WHERE vc_stockNumber  = '#this_StockNumber#'
                    AND   ch_orderNumber  = '#this_OrderNum#'
                </CFQUERY>
                <CFSET counterUpdated = counterUpdated + 1>
            </CFIF>
            <CFOUTPUT>
                <TR STYLE="color:<CFIF q_checkIfPresent.RecordCount EQ 0>darkgreen<CFELSE>darkred</CFIF>" ONCLICK="this.style.backgroundColor = 'ffffc0'" ONDBLCLICK="this.style.backgroundColor = 'white';">
                    <TD>#this_CustomerPON#</TD>
                    <TD>#this_StockNumber#</TD>
                    <TD>#this_OrdQty#</TD>
                    
                    <TD>#this_TotalCost#</TD><!--- 
                    <TD>#this_MFGNumber#</TD> --->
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
                    <TD>#this_LogonID#</TD>
                </TR>
            </CFOUTPUT>
        </CFIF>
    </CFLOOP>
    </TABLE>
    <CFSET total = counterInserted + counterUpdated>

    <!--- just to get the date of the file: --->
    <CFSET "var_fileInfo" = "">
    <!--- live --->
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\extractedCat2Cat1\" NAME="fileList_liveAll" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_liveAll">
        <CFIF FindNoCase("sol.csv",Left(name, 7),1) OR  FindNoCase("archive_cat2",Left(name, 12),1) OR  FindNoCase("archive_cat1",Left(name, 12),1)>
            <CFSET "var_fileInfo" = var_fileInfo & CHR(13) & "#name#, #DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#">
        </CFIF>
    </CFOUTPUT>
    <!--- local ---><!--- 
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\cats\BHS\Category2\" NAME="fileList_localCat2" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_localCat2">
        <CFIF FindNoCase("archive_cat2",Left(name, 12),1)>
            <CFSET "var_fileInfo" = var_fileInfo & CHR(13) & "#name#, #DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#">
        </CFIF>
    </CFOUTPUT>
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\cats\BHS\Category1\" NAME="fileList_localCat1" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_localCat1">
        <CFIF FindNoCase("archive_cat1",Left(name, 12),1)>
            <CFSET "var_fileInfo" = var_fileInfo & CHR(13) & "#name#, #DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#">
        </CFIF>
    </CFOUTPUT>
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\cats\BHS\SOL\" NAME="fileList_localSOL" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_localSOL">
        <CFIF FindNoCase("sol.csv",Left(name, 7),1)>
            <CFSET "var_fileInfo" = var_fileInfo & CHR(13) & "#name#, #DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#">
        </CFIF>
    </CFOUTPUT> --->

    <!--- see https://stackoverflow.com/questions/982919/sql-update-query-using-joins ---><!--- 
    comments aren't matching PO right now
    <CFQUERY NAME="q_fuckupExists" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT pk_specialOrderListingID, vc_commentsStorePON, vc_customerPON, vc_logonID, dt_createDate, vc_stockNumber, vc_shippingPickupInfo
        FROM tb_specialOrderListings
        WHERE dt_createDate > '11/22/17'
        AND Left(vc_customerPON, 10)NOT IN (
            SELECT Left(vc_commentsStorePON, 10)
            FROM tb_specialOrderListings
        WHERE dt_createDate > '11/22/17'
        )
        UNION
        SELECT pk_specialOrderListingID, vc_commentsStorePON,vc_customerPON, vc_logonID, dt_createDate,  vc_stockNumber,  vc_shippingPickupInfo
        FROM tb_specialOrderListings
        WHERE dt_createDate > '11/22/17'
        AND Left(vc_commentsStorePON, 10)NOT IN (
            SELECT Left(vc_customerPON, 10)
            FROM tb_specialOrderListings
        WHERE dt_createDate > '11/22/17'
        )ORDER BY vc_commentsStorePON
    </CFQUERY>
    <CFIF q_fuckupExists.RecordCount GT 0>
        <HR>there are some fuckups<HR>
    </CFIF>     --->

    <CFOUTPUT>
        <TEXTAREA ONCLICK="this.select()" STYLE="font-size:12px;font-family:tahoma;width:350;height:250;background-color:aliceblue;border:2px solid navy" READONLY>
----------------------------------
Date/Time Now: #DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmt")#
Inserted: #counterInserted#
Updated: #counterUpdated#
Monthly total: #total#
message3: #message3#
message4: #message4#
--------
var_fileInfo: #var_fileInfo# (sol2.0.cfm)
----------------------------------(14)
        </TEXTAREA>
        <!--- COMING SOON
        a.) <A HREF="javascript:openAcenet('http://buyhardwaresupplies.com/admin_xmlBuild_OrderFulfillment.cfm','win_xml')">Send the Order Fulfillment XML</A> to amz.<BR>
        b.) IM the results Tony. </TD>
        </TR> --->
    </CFOUTPUT><!--- 
        <BR><BR>
        <A HREF=sol2.0.cfm>click here to start over</A><BR> --->

<!--- 000000000000000000000000000000000000000000000000000000000000000000000 --->
<CFELSE>
    <!--- just to get the date of the file: --->
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\z\extractedCat2Cat1\" NAME="fileList_sol" SORT="datelastmodified ASC" TYPE="file">
    file info:<BR>
    <CFOUTPUT QUERY="fileList_sol">
        <CFIF FindNoCase("sol.csv",Left(name, 7),1)>
            #name#, <SPAN style="color:blue">#DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#</SPAN><!--- , #NumberFormat(size/1000,"____._")#k ---><BR>
            <CFSET fileThere = 1>
        </CFIF>
    </CFOUTPUT><BR>
    <CFIF fileThere EQ 0>
        <SPAN style="color:red">no file here yet!</SPAN>
        <BR><BR>
    </CFIF>                
    <A HREF="?go" onclick="this.innerHTML = 'Please wait.........';this.onclick = function(event) { event.preventDefault(); }">process SOL</A>

</CFIF>