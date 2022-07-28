<!--- ==========================================================================

Template:       .cfm
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           .com 
Date:           11/10/11 

Description:    

Notes:          links should reload (for bookmark to work) and 
                days should be ajax

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<CFSET todayID              = DateFormat(Now(),"YYMMDD")>
<CFSET todayDay                = DateFormat(Now(),"ddd")>
<CFSET yesterdayID          = DateFormat(DateAdd("D",-1,Now()),"YYMMDD")>
<CFSET yesterday            = DateFormat(DateAdd("D",-1,Now()),"ddd")>
<CFSET dayBeforeYesterdayID = DateFormat(DateAdd("D",-2,Now()),"YYMMDD")>
<CFSET dayBeforeYesterday   = DateFormat(DateAdd("D",-2,Now()),"ddd")>


<CFSET today       = Now()><!--- 
<CFSET todayDay    = DateFormat(today,"ddd")> --->
<CFSET todayNumber = DayOfWeek(today)>
<CFSET todayDate   = DateFormat(today,"M/D")>

<!--- assign all "thisMonday", etc and "lastMonday", etc --->
<CFLOOP index=newTodayNumber from="1" to="7">
    <CFSET newTodayNumber = DayOfWeek(newTodayNumber - 1)>
    <CFSET newTodayDate   = DateAdd("D",-newTodayNumber,Now())>        
    
    <CFIF DayofWeekAsString(DayOfWeek(newTodayDate)) EQ DayofWeekAsString(DayOfWeek(todayDate))>
        <CFSET newTodayDate = todayDate>
    </CFIF>
    <CFSET APPLICATION["this" & DayofWeekAsString(DayOfWeek(newTodayDate))] = DateFormat(newTodayDate,"M/D")>
    <CFSET APPLICATION["last" & DayofWeekAsString(DayOfWeek(newTodayDate))] = DateFormat(DateAdd("D",-7,newTodayDate),"M/D")>
</CFLOOP>
    
    
<CFQUERY NAME="q_allDisplayingToday" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT *
    FROM tb_dailyTasks
    WHERE ch_date = '#todayID#' OR ch_date = '#yesterdayID#' OR ch_date = '#dayBeforeYesterdayID#' 
    AND (ch_day = '#todayDay#' OR ch_day = '#yesterday#' OR ch_day = '#dayBeforeYesterday#')
    AND b_done = 1
</CFQUERY>

<SCRIPT>
function fuck(thisBookmark){
   document.getElementById('theIframe').src = 'https://docs.google.com/a/opahardware.com/View?id=dc2bzf8m_129c46z4pgc#' + thisBookmark.id;
}
             
function markDone(thisObject){  
    
    var elementToUseResult = document.getElementById(thisObject.id);
    elementToUseResult.style.color = 'orange';
    elementToUseResult.style.textDecoration = 'none';
    
    var this_day         = thisObject.innerHTML;
    var this_dateTask    = thisObject.id;
    var this_date        = this_dateTask.substr(0,6);
    var this_task        = this_dateTask.slice(6);
    var this_url         = "opa_dailyTasks_update.cfm?thisDate=" + this_date + "&thisDay=" + this_day + "&thisTask=" + this_task;

    var requestObjectInstance = new XMLHttpRequest(); 
    
    requestObjectInstance.onreadystatechange=function(){
        if(requestObjectInstance.readyState==4 && requestObjectInstance.status==200){
            if(requestObjectInstance.responseText == '0'){
                if(confirm('Click OK only if you want to change this back to NOT done.')){
                    alert('now we UPDATE db');
                    elementToUseResult.style.color = 'red';
                }else{
                    elementToUseResult.style.color = 'gray';
                }
            }else{
                elementToUseResult.style.color = 'gray';
            }
            
            
        }else{
            elementToUseResult.style.color = 'yellow';
        }
    }

    requestObjectInstance.open("GET", this_url, true); 
    requestObjectInstance.send();
}

function colorMe(){
    <cfoutput query="q_allDisplayingToday">document.getElementById("#ch_date##vc_task#").style.color='gray';</cfoutput>
}
</SCRIPT>

<STYLE>
                                  TD{font-family:tahoma;font-size:11px;vertical-align:top}
    A.leftNav:link,A.leftNav:visited{font-family:tahoma;font-size:11px;color:black;text-decoration:none     ;line-height:16px               }
                     A.leftNav:hover{                                  color:red  ;text-decoration:underline                                }
                               .days{                                  color:red                            ;line-height:16px;cursor:pointer}
                     SPAN.days:hover{                                  color:blue ;text-decoration:underline                                }
                             iframe {border:1px solid black}
</STYLE>
<TITLE>Daily Tasks - Office</TITLE>
<BODY onload="colorMe()">
<TABLE CELLPADDING="0" CELLSPACING="0" WIDTH="100%">
    <TR>
        <TD style="font-size:13px;font-weight:bold">Today is <CFOUTPUT>#DateFormat(Now(),'dddd')#, #DateFormat(now(),"mm/dd/yy")#</CFOUTPUT></TD>
    </TR>
</TABLE>

<cfoutput>
<TABLE CELLPADDING="3" CELLSPACING="0" border=0>
    <TR>
        <TD align="center">
            <B>Every day</B><br />
            <TABLE CELLPADDING="3" CELLSPACING="0" border=0>
                <TR> 
                    <TD align="right" style="border-top:1px solid ##000000">
                        <A HREF="##" ID="startShift"     onclick="fuck(this)" CLASS="leftNav">Start Shift</A>:<br />
                        <A HREF="##" ID="getInvoices"    onclick="fuck(this)" CLASS="leftNav">Get Invoices</A>:<br />
                        <A HREF="##" ID="theEnvelope"    onclick="fuck(this)" CLASS="leftNav">The Envelope</A>:<br />
                        <A HREF="##" ID="snailMail"      onclick="fuck(this)" CLASS="leftNav">snailMail</A>:<br />
                        <A HREF="##" ID="email"          onclick="fuck(this)" CLASS="leftNav">email:</A><br />
                        <A HREF="##" ID="faxes"          onclick="fuck(this)" CLASS="leftNav">faxes:</A><br />
                        <A HREF="##" ID="11aPayOut"      onclick="fuck(this)" CLASS="leftNav">11a Pay Out:</A><br />
                        <A HREF="##" ID="enterInvoices"  onclick="fuck(this)" CLASS="leftNav">Enter Invoices:</A><br />
                        <A HREF="##" ID="b55rec"         onclick="fuck(this)" CLASS="leftNav">b55 Rec:</A><br />
                        <A HREF="##" ID="3pPayOut"       onclick="fuck(this)" CLASS="leftNav">3p Pay Out:</A><br />            
                        <A HREF="##" ID="file"           onclick="fuck(this)" CLASS="leftNav">File:</A><br />
                        <A HREF="##" ID="payButch"       onclick="fuck(this)" CLASS="leftNav">Pay Butch:</A><br />
                        <A HREF="##" ID="collectWalkies" onclick="fuck(this)" CLASS="leftNav">Collect Walkies:</A><br />
                        <A HREF="##" ID="punchOut"       onclick="fuck(this)" CLASS="leftNav">Punch Out:</A><br /></TD>
                    <TD style="border-top:1px solid ##000000">                        
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>startShiftD"     ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>startShiftD"     ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>startShiftD"     ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>getInvoicesD"    ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>getInvoicesD"    ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>getInvoicesD"    ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>theEnvelopeD"    ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>theEnvelopeD"    ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>theEnvelopeD"    ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>snailMailD"      ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>snailMailD"      ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>snailMailD"      ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>emailD"          ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>emailD"          ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>emailD"          ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>faxesD"          ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>faxesD"          ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>faxesD"          ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>11aPayOutD"      ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>11aPayOutD"      ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>11aPayOutD"      ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>enterInvoicesD"  ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>enterInvoicesD"  ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>enterInvoicesD"  ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>b55recD"         ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>b55recD"         ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>b55recD"         ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>3pPayOutD"       ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>3pPayOutD"       ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>3pPayOutD"       ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>fileD"           ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>fileD"           ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>fileD"           ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>payButchD"       ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>payButchD"       ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>payButchD"       ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>collectWalkiesD" ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>collectWalkiesD" ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>collectWalkiesD" ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br />
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>punchOutD"       ONCLICK="markDone(this)" CLASS="days">#dayBeforeYesterday#</SPAN> <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>punchOutD"       ONCLICK="markDone(this)" CLASS="days">#yesterday#</SPAN> <SPAN ID="<cfoutput>#todayID#</cfoutput>punchOutD"       ONCLICK="markDone(this)" CLASS="days">#todayDay#</SPAN><br /></TD>
                </TR>
            </TABLE>
         </TD>
         
         
                      
        <TD align="center">
            <B>Mondays</B><br />
            <TABLE CELLPADDING="3" CELLSPACING="0" border=0>
                <TR> 
                    <TD align="right" style="border-top:1px solid ##000000">
                        <A HREF="##" ID="payVendorsAndBills"     onclick="fuck(this)" CLASS="leftNav">Pay Vendors/Bills</A>:<br /></TD>
                    <TD style="border-top:1px solid ##000000">                        
                        <SPAN ID="<cfoutput>#dayBeforeYesterdayID#</cfoutput>payVendorsAndBills" ONCLICK="markDone(this)" CLASS="days">11/14</SPAN>&nbsp; <SPAN ID="<cfoutput>#yesterdayID#</cfoutput>startShiftD"     ONCLICK="markDone(this)" CLASS="days">11/21</SPAN><!---  <SPAN ID="<cfoutput>#todayID#</cfoutput>startShiftD"     ONCLICK="markDone(this)" CLASS="days">11.28</SPAN> ---><br /></TD>
                </TR>
            </TABLE>
                    
            <br />        
            <B>Tuesdays</B><br />
            <A HREF="##" ID="outsideStock" onclick="fuck(this)" CLASS="leftNav">outsideStock</A><br />
            <A HREF="##" ID="printRGA" onclick="fuck(this)" CLASS="leftNav">printRGA</A><br />
            <br />
            <B>Wednesdays</B><br />
            <A HREF="##" ID="cashReceipts" onclick="fuck(this)" CLASS="leftNav">cashReceipts</A><br />
            <br />
            <B>Thursdays</B><br />
            <A HREF="##" ID="getChange" onclick="fuck(this)" CLASS="leftNav">getChange</A><br />
            <A HREF="##" ID="deposit" onclick="fuck(this)" CLASS="leftNav">deposit</A><br /></TD>
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
        <TD>
            <B>Fridays</B><br />
            <A HREF="##" ID="941" onclick="fuck(this)" CLASS="leftNav">941</A><br />
            <A HREF="##" ID="getPaid" onclick="fuck(this)" CLASS="leftNav">getPaid</A><br />
            <br />
            <B>Sundays</B><br />
            <A HREF="##" ID="sundayPay" onclick="fuck(this)" CLASS="leftNav">sundayPay</A><br />
            <br />
            <B>Every other Monday</B><br />
            <A HREF="##" ID="aceStatement" onclick="fuck(this)" CLASS="leftNav">aceStatement</A><br />
            <A HREF="##" ID="acePayment" onclick="fuck(this)" CLASS="leftNav">acePayment</A><br />
            <br />
            <B>First week of the month</B><br />
            <A HREF="##" ID="bankCardRecaps" onclick="fuck(this)" CLASS="leftNav">bankCardRecaps</A><br />
            <A HREF="##" ID="dr15" onclick="fuck(this)" CLASS="leftNav">dr15</A><br />
            <br />
            <B>Second week of the month</B><br />
            <A HREF="##" ID="dr15PastDue" onclick="fuck(this)" CLASS="leftNav">dr15PastDue</A><br />
            <A HREF="##" ID="checkImages" onclick="fuck(this)" CLASS="leftNav">checkImages</A><br /></TD>
    </TR>
</TABLE>
</cfoutput>


<iframe id=theIframe src="https://docs.google.com/a/opahardware.com/View?id=dc2bzf8m_129c46z4pgc" width="100%" height="60%">
  <p>Your browser does not support iframes.</p>
</iframe>

























