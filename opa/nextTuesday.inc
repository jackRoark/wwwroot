<!--- ==========================================================================

Template:           nextTuesday.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               opa
Date:               Tony 10/17/16 9:57A Monday
 

Notes:              get and use nextTuesday
                    test this over at \\25.18.124.16\wwwroot\opa\test_nextTuesday.cfm
                    clever according to ai: https://www.meta.ai/prompt/906809495841504
=========================================================================== --->
<CFSET dateTimeNow = Now()><!--- 
<CFSET dateTimeNow = "2016-10-11 12:50:00.000"> go test at test_nextTuesday.cfm --->
<CFSET dateNow = DateFormat(Now(),"mm/dd/yy")>
<CFSET todayNumber = DayOfWeek(dateTimeNow)>
<CFSET timeNow = TimeFormat(dateTimeNow)>

<!--- tue is 3, so --->
<CFIF todayNumber LT 2><!--- mon is 2 --->
    <!--- 
    if 1, add 2 (3-1)
    if 2, add 1 (3-2)
    --->
    <CFSET adder = 2 - todayNumber> 
<CFELSEIF todayNumber EQ 2>
    <!--- latest time you can add to wof --->
    <CFIF timeNow LT "11:00 AM">
        <!--- add 0 --->
        <CFSET adder = 0>
    <CFELSE>
        <!--- add 1 week --->
        <CFSET adder = 7>
    </CFIF>
<CFELSE>
        <!--- 
        > 3
        3 + 7 days = 10, so
        if 4, add 6 (10-4=6)
        if 5, add 5 (10-5=5)
        if 6, add 4 (10-6=4)
        if 7, add 3 (10-7=3)
        so: 
        --->
        <CFSET adder = 9 - todayNumber>        
</CFIF>    
<!--- 
<BR>
<CFOUTPUT>
    dateTimeNow:   #dateTimeNow#<BR>
    dateNow:       #dateNow#<BR>
    todayNumber:   #todayNumber#<BR>
    timeNow    :   #timeNow#<BR>
    adder      :   #adder#<BR>
    nextTuesday:   #DateAdd("d",adder,dateNow)#<BR>
    nextTuesday:   #DateFormat((DateAdd("d",adder,dateNow)),"mm/dd/yy")#
</CFOUTPUT> --->
<CFSET nextTuesday = DateFormat((DateAdd("d",adder,dateNow)),"mm/dd/yy")>
