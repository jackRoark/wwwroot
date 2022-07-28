<!--- Setup timing test ---> 
<cfset iterationCount = 100000> 
<!--- Time an empty loop with this many iterations ---> 
<cfset tickBegin = GetTickCount()> 
<cfloop Index = i From = 1 To = #iterationCount#></cfloop> 
<cfset tickEnd = GetTickCount()> 
<cfset loopTime = tickEnd - tickBegin> 
 



 <CFSCRIPT>
iterationCount_ = iterationCount  / 60000;
tickBegin_      = tickBegin       / 60000;
tickEnd_        = tickEnd         / 60000;

 </CFSCRIPT>
<!--- Report ---> 
<cfoutput>
    Loop time (#iterationCount# iterations) was: #loopTime# , /60,000 = #iterationCount_#
     milliseconds<BR>
tickBegin <B>#tickBegin#, /60,000 = #tickBegin_# </B><BR>
tickEnd <B>#tickEnd#, /60,000 = #tickEnd_#</B>
 </cfoutput>