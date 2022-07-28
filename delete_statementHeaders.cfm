
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFSET asdf = '"' & '$12,453.229' & '"'>
<CFSET qwer = ' ($27.41)   '>

<cfoutput>
    [#asdf#]<br />
    [#qwer#]<br />
    #cleanFormat(asdf)#<br />
    #cleanFormat(qwer)#</cfoutput>
    
    <br /><br /><br />
    <CFSET pastDue = 19997.44>
        <CFSET pastDue          = DecimalFormat(pastDue)>
    <cfdump var="#pastDue#">
    