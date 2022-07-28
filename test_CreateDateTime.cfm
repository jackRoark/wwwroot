<!--- ==========================================================================

Template:           test_CreateDateTime.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               8/21/15 04:31A

Description:

Notes:              see also test_dayOfYear.cfm

=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">


<!--- This example shows how to use CreateDate, CreateDateTime, CreateODBCDate, and CreateODBCDateTime ---> 
<h3>CreateODBCDateTime Example</h3> 
  
<cfif IsDefined("form.year")> 
Your date value, generated using CreateDateTime: 
<cfset yourDate = CreateDateTime (form.year, form.month, form.day, 
    form.hour,form.minute, form.second)> 
<cfoutput> 
<ul> 
    <li>Formatted with CreateDate: #CreateDate(form.year, form.month,form.day)# 
    <li>Formatted with CreateDateTime: #CreateDateTime(form.year,form.month, form.day,form.hour,form.minute,form.second)# 
    <li>Formatted with CreateODBCDate: #CreateODBCDate(yourDate)# 
    <li>Formatted with CreateODBCDateTime: #CreateODBCDateTime(yourDate)# 
</ul> 
<p>The same value can be formatted with DateFormat: 
<ul> z
    <li>Formatted with CreateDate and DateFormat:  
        #DateFormat(CreateDate(form.year,form.month,form.day), "mmm-dd-yyyy")# 
    <li>Formatted with CreateDateTime and DateFormat:  
        #DateFormat(CreateDateTime(form.year,form.month,form.day, form.hour,form.minute,form.second))# 
    <li>Formatted with CreateODBCDate and DateFormat:  
        #DateFormat(CreateODBCDate(yourDate), "mmmm d, yyyy")# 
    <li>Formatted with CreateODBCDateTime and DateFormat:  
        #DateFormat(CreateODBCDateTime(yourDate), "d/m/yy")# 
</ul> 
<UL>
    <LI>Now() : #Now()# 
    </LI>
    <LI>CreateODBCDateTime(Now()) : #CreateODBCDateTime(Now())#
    </LI>
    <LI>DateFormat( now(), "YYYY-MM-DD HH:MM:SS") : #DateFormat( now(), "YYYY-MM-DD HH:MM:SS")#
    </LI>
    <LI>DateFormat( CreateODBCDateTime(Now()), "YYYY-MM-DD HH:MM:SS:L") : #DateFormat( CreateODBCDateTime(Now()), "YYYY-MM-DD HH:MM:SS:LLL")#
    <LI>DateFormat( Now(), "YYYY-MM-DD HH:MM:SS:L") : #DateFormat( Now(), "YYYY-MM-DD HH:MM:SS:LLL")#
    </LI>
    <LI></LI>
</UL>
</cfoutput> 
</cfif> 
<CFFORM ACTION="test_CreateDateTime.cfm" METHOD="POST"> 
    
    <cfdump var="#FORM#" />
<p>Enter a year, month and day, as integers: 
<PRE> 
  
Year        <CFINPUT  
            TYPE="Text"NAME="year" VALUE="1998" VALIDATE="integer" REQUIRED="Yes"> 
  
Month       <CFINPUT  
            TYPE="Text" NAME="month"VALUE="6"RANGE="1,12" 
            MESSAGE="Enter a month (1-12)" VALIDATE="integer" REQUIRED="Yes"> 
  
Day     <CFINPUT TYPE="Text" NAME="day" VALUE="8" RANGE="1,31" 
            MESSAGE="Enter a day of the month (1-31)" VALIDATE="integer" REQUIRED="Yes"> 
  
Hour        <CFINPUT TYPE="Text" NAME="hour" VALUE="16" RANGE="0,23" 
            MESSAGE="You must enter an hour (0-23)" VALIDATE="integer" REQUIRED="Yes"> 
              
Minute      <CFINPUT TYPE="Text" NAME="minute" VALUE="12" RANGE="0,59" 
            MESSAGE="You must enter a minute value (0-59)" VALIDATE="integer" REQUIRED="Yes"> 
              
Second      <CFINPUT TYPE="Text" NAME="second" VALUE="33" RANGE="0,59" 
            MESSAGE="You must enter a seconds value (0-59)" VALIDATE="integer" REQUIRED="Yes"> 
</PRE> 
<p><INPUT TYPE="Submit" NAME=""> <INPUT TYPE="RESET"> 
</cfform>

<cfset todayDate = #Now()#> 
<body> 
<h3>TimeFormat Example</h3> 
<p>Today's date is <cfoutput>#todayDate#</cfoutput>. 
<p>Using Timeformat, we can display the value in different ways: 
<cfoutput> 
<ol> 
    <li>TimeFormat(todayDate)                  #TimeFormat(todayDate)# 
    <li>TimeFormat(todayDate, "hh:nn:ss")                  #TimeFormat(todayDate, "hh:nn:ss")# 
    <li>TimeFormat(todayDate, "hh:nn:sst")                  #TimeFormat(todayDate, "hh:nn:sst")# 
    <li>TimeFormat(todayDate, "hh:nn:sstt")                 #TimeFormat(todayDate, "hh:nn:sstt")# 
    <li>TimeFormat(todayDate, "HH:nn:ss")                  #TimeFormat(todayDate, "HH:nn:ss")# 
    <OL> milliseconds --->
    <li>TimeFormat(todayDate, "HH:nn:ss:L")                  #TimeFormat(todayDate, "HH:nn:ss:L")# 
    <li>TimeFormat(todayDate, "HHnnssl")                  #TimeFormat(todayDate, "HHnnssl")#
     </OL>

    <li>DateTimeFormat(Now(), "yyyyy.MMMMM.dd GGG hh:nn aaa") : #DateTimeFormat(Now(), "yyyyy.MMMMM.dd GGG hh:nn aaa")#</li>
    <li>DateTimeFormat(Now(), "yyyyy.MMMMM.dd GGG hh:nn aaa") : #DateTimeFormat(Now(), "yyyyy.MMMMM.dd GGG hh:nn aaa")#</li>
    <LI><B>DateTimeFormat(Now(), "YYYY-MM-DD HH:mm:nn:lll") : #DateTimeFormat(Now(), "yyyy-mm-dd HH:nn:ss:lll")#</B></LI>
    <LI><B>DateTimeFormat(Now(), "lll") : #DateTimeFormat(Now(), "lll")#</B></LI>
    <li>#TimeFormat(todayDate, "HH:mm:ss")##NumberFormat(TimeFormat(todayDate, "l"),"000")#
</li>
</ol> 
</cfoutput>    
<p>To generate a standard ISO 8601 W3C Date and Time string like  
1997-07-16T19:20, concatenate a DateFormat function, the character T, and a 
TimeFormat function. 
For example: dateformat(now(), "yyyy-mm-dd")TTimeFormat(now(), "HH:nn:ss") 
produces:</p> 
<cfoutput>dateformat(now(), "yyyy-mm-dd")TTimeFormat(now(), "HH:nn:ss")</cfoutput> 
</body>
<cfset todayDateTime = Now()> 
<body> 
<h3>DateTimeFormat Example</h3> 
<p>Today's date and time are <cfoutput>#todayDateTime#</cfoutput>. 
<p>Using DateTimeFormat, we can display that date and time in different ways: 
<cfoutput> 
    <HR>
<ol> 
    <LI>Now()                            ~~ #Now()#</LI>
    <LI>CreateODBCDateTime(Now())        ~~ #CreateODBCDateTime(Now())#</LI>
    <li> DateTimeFormat(todayDateTime)   ~~ #DateTimeFormat(todayDateTime)# 
    <li>  yyyy.MM.dd G 'at' HH:nn:ss z") ~~ #DateTimeFormat(todayDateTime, "yyyy.MM.dd G 'at' HH:nn:ss z")# 
    <li>  EEE, MMM d, ''yy")             ~~ #DateTimeFormat(todayDateTime, "EEE, MMM d, ''yy")# 
    <li>  h:nn a")                       ~~ #DateTimeFormat(todayDateTime, "h:nn a")# 
    <li>  hh 'o''clock' a, zzzz")        ~~ #DateTimeFormat(todayDateTime, "hh 'o''clock' a, zzzz")# 
    <li>  K:nn a, z")                    ~~ #DateTimeFormat(todayDateTime, "K:nn a, z")# 
    <li>  yyyyy.MMMMM.dd GGG hh:nn aaa") ~~ #DateTimeFormat(todayDateTime, "yyyyy.MMMMM.dd GGG hh:nn aaa")# 
    <li>  EEE, d MMM yyyy HH:nn:ss Z")   ~~ #DateTimeFormat(todayDateTime, "EEE, d MMM yyyy HH:nn:ss Z")# 
    <li>  yyMMddHHnnssZ", "GMT")         ~~ #DateTimeFormat(todayDateTime, "yyMMddHHnnssZ", "GMT")# 
    <li>  now to mm/dd/yy        ~~ #DateTimeFormat(Now(), "MM/dd/yy", "GMT")# 
</ol> 
</cfoutput>


