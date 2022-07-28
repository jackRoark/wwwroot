in 20 seconds we're going to mars<BR>
<img src="http://assets.zuhof.com/57419a.jpg"><BR>
<CFOUTPUT>#now()#</CFOUTPUT><BR>
<CFFLUSH INTERVAL="1" />
    flushed!<BR>
    sleeping for 4 seconds....<BR><!--- 
    <CFTHREAD action="sleep" duration="20000"/> --->
<CFSCRIPT>sleep(4001);</cfscript>
<CFOUTPUT>#now()#</CFOUTPUT>