<CFINCLUDE template="udf_cleanFormat.cfm">
<CFSCRIPT>
    thisString            = "9271180,5,$6,123.87,,06/18/2014";
    thisString_partPosLen = REFind("\$(.*?),(.*?)\...", thisString, 1, TRUE);
    //position              = thisString_partPosLen.pos[1];
    //length                = thisString_partPosLen.len[1];
    thisString_part       = Mid(thisString, thisString_partPosLen.pos[1], thisString_partPosLen.len[1]);
    thisString_partFixed0 = cleanFormat(thisString_part);
    //thisString_partFixed  = Replace(thisString_part,",","");
    thisString_fixed      = REReplace(thisString,  "\$(.*?),(.*?)\...", thisString_partFixed0);
</CFSCRIPT>
<CFOUTPUT>
<PRE>
thisString:               #thisString#<BR>      
<!--- thisString_part start pos:#thisString_partPosLen#<BR> breaks cuz it's now an array'--->   <!---    
position:                 #position#      
length:                   #length#       --->
thisString_part:          #thisString_part#   
thisString_partFixed0:    #thisString_partFixed0#
<!--- thisString_partFixed:     #thisString_partFixed#    --->   
thisString_fixed:         #thisString_fixed#      



   
     
</CFOUTPUT>

the regex is getting from the dollar sign to the comma, then everyting up to the decimal point, plus two more characters

but what about counting commas
if commas = 1 more, delete the nth one