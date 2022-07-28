<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

    <HR STYLE="color:red">
     start template<BR>
    <HR STYLE="color:blue">
    <SPAN STYLE="font-family:'lucida console';font-size:11px">
<CFSET thisString = ";'[, the backslash \, the caret ^, the dollar sign $, the & period or dot ., the vertical bar or pipe symbol |, the question mark ?, the asterisk or star *, the plus sign +, the opening round bracket ( and the closing round bracket ). ">

    <HR STYLE="color:green">
    <CFOUTPUT>#thisString#</CFOUTPUT> <BR>
    <HR STYLE="color:purple">
    <CFSET thisString = REReplace(thisString,"[^A-Za-z0-9:punct:]"," ","all")>
    <CFOUTPUT>#thisString#</CFOUTPUT> --->
    
    

    <HR STYLE="color:orange">
    
    

    
    
    
  
    <!--- 
    <CFSET thisString = REReplace(thisString,"[^A-Za-z0-9\s\$\.\?\+\(\)<>:;!@&\s,='"]","~","all")> --->
    
    
    <CFINCLUDE TEMPLATE="udf_tonyXMLFormat.inc">
    <CFOUTPUT>
    0a.)((( #thisString#)))<hr>
    0b.)[[[#tonyXMLFormat(thisString)#]]]
    </CFOUTPUT>
    </SPAN>
    <HR STYLE="color:red">
     end template<BR>
    <HR STYLE="color:blue">