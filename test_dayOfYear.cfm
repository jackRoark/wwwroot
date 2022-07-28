<!--- ==========================================================================

Template:           test_dayOfYear.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               menukey_s_enter

Description:

Notes:              see also CreateDateTime.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<STYLE>
    BODY{10 10 10 10;font-family:tahoma;font-size:11px}
</STYLE>
<h3>Day7OfYear Example</h3>
   <cfset yourDate = Now()>
   <cfoutput>
   <p>Your date, #DateFormat(yourDate)#.
   <br>It is #DayofWeekAsString(DayOfWeek(yourDate))#, day #DayOfWeek(yourDate)# in the week.
   <br>This is day #Day(yourDate)# in the month of
    #MonthAsString(Month(yourDate))#, which has
    #DaysInMonth(yourDate)# days.
   <br>We are in week #Week(yourDate)# of #Year(yourDate)#
(day #DayofYear(yourDate)# of #DaysinYear(yourDate)#).
   <br><cfif IsLeapYear(Year(yourDate))>This is a leap year
      <cfelse>This is not a leap year</cfif>
   </cfoutput>
 <HR>
 <!--- This example shows information available from DatePart --->
<cfset todayDate = Now()>
<h3>DatePart Example</h3>
<p>Today's date is <cfoutput>#todayDate#</cfoutput>.
<p>Using datepart, we extract an integer representing the dateparts from that value
<cfoutput>
<ul>
   <li>year: #DatePart("yyyy", todayDate)#
   <li>quarter: #DatePart("q", todayDate)#
   <li>month: #DatePart("m", todayDate)#
   <li>day of year: #DatePart("y", todayDate)#
   <li>day: #DatePart("d", todayDate)#
   <li>weekday: #DatePart("w", todayDate)#
   <li>weekday + 9: #DatePart("w", todayDate + 9)#
   <li>week: #DatePart("ww", todayDate)#
   <li>hour: #DatePart("h", todayDate)#
   <li>minute: #DatePart("n", todayDate)#
   <li>second: #DatePart("s", todayDate)#
   <li>milliseconds (l): #DatePart("l", todayDate)#
   <li>milliseconds (L): #DatePart("L", todayDate)#
   <LI>#NumberFormat(TimeFormat(todayDate, "l"),"000")#
</ul>
</cfoutput><HR>
http://www.programmersheaven.com/mb/vba/362888/362957/re-how-do-i-find-next-tuesdays-date/?S=B20000<HR>

<CFSET today       = Now()>
<CFSET todayDay    = DateFormat(today,"ddd")>
<CFSET todayNumber = DayOfWeek(today)>
<CFSET todayDate   = DateFormat(today,"M/D")>
<cfoutput>
    today    day: #todayDay#<br />
    today number: #todayNumber#<br />
    today   date: #todayDate#<HR><!---
    sun1,mon2,tue3,wed4,thu5,fri6,sat7 --->


    <CFLOOP index=newTodayNumber from="1" to="7">
        <CFSET newTodayNumber = DayOfWeek(newTodayNumber - 1)>
        <CFSET newTodayDate   = DateAdd("D",-newTodayNumber,Now())>

        <CFIF DayofWeekAsString(DayOfWeek(newTodayDate)) EQ DayofWeekAsString(DayOfWeek(todayDate))>
            <CFSET newTodayDate = todayDate>
        </CFIF>
        <CFSET APPLICATION["this" & DayofWeekAsString(DayOfWeek(newTodayDate))] = DateFormat(newTodayDate,"M/D")>
        <CFSET APPLICATION["last" & DayofWeekAsString(DayOfWeek(newTodayDate))] = DateFormat(DateAdd("D",-7,newTodayDate),"M/D")>
    </CFLOOP>

            <cfdump var="#APPLICATION#">     #APPLICATION.thisMonday#

</cfoutput>

















