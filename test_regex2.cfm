<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<BODY style="font-family:'lucida console';font-size:11px">
						   10   15   18  20
<CFSET thisLine = "Loxley (X)	1244	$1.35"><!---
                   123456789022222222221234567890 --->
<CFSET theRegex = "\t.+\t"><!--- trimmed down from (\t)(.*?)(\t)--->
<CFSET skuOhneLink_posLen = REFind(theRegex, thisLine, 1, True)>

<CFOUTPUT>
thisLine #thisLine#<br>
skuOhneLink_posLen: <cfdump var="#skuOhneLink_posLen#"><br>
skuOhneLink_posLen.pos[1]: #skuOhneLink_posLen.pos[1]#<br>
skuOhneLink_posLen.len[1]: #skuOhneLink_posLen.len[1]#<br>

<CFSET qtyLa = Mid(thisLine, skuOhneLink_posLen.pos[1], skuOhneLink_posLen.len[1])>
<CFSET qtyLb = Mid(thisLine, skuOhneLink_posLen.pos[1]+1, skuOhneLink_posLen.len[1]-2)>
<CFSET qtyLc = Trim(Mid(thisLine, skuOhneLink_posLen.pos[1], skuOhneLink_posLen.len[1]))>

qtyLa: |#qtyLa#|<br>
qtyLb: |#qtyLb#|<br>
qtyLb: |#qtyLc#|<br>
pos of $: #Find("$",thisLine)#<br>

see the issue with the spaces?
so I decided to go with this:
<!---  mid(string  , start              , count                                  )--->
|#Trim(Mid(thisLIne, Len("Loxley (X)")+1, Find("$",thisLine)-Len("Loxley (X)")-1))#|
<!--- which is good only if leftSidePhrase starts at pos=1... --->
</CFOUTPUT>

hmm...should I put above in a function? yeah, because I can also use for "Vendor Info - Codes"<br>


	<cfscript>
		entireLine = "Wilton (E)	20	$17.82";
		leftSidePhrase = "Wilton (E)";
		leftSidePhrase_pos = Find(leftSidePhrase,entireLine);
		leftSidePhrase_len = Len(leftSidePhrase);
		rightSidePhrase = "$";
		rightSidePhrase_pos = Find(rightSidePhrase,entireLine);
	</cfscript><cfoutput>
<!---  mid(string    , start                                              , count                                                 )--->
     |#Mid(entireLine, Find(leftSidePhrase,entireLine)+Len(leftSidePhrase), Find(rightSidePhrase,entireLine)-Find(leftSidePhrase,entireLine)-Len(leftSidePhrase))#|
	<BR>
	#entireLine# (entireLine)<br>
	123456789|123456789|123456789|123456789|12XXXXXXX|XXXXXXXXX|<br>
	#leftSidePhrase# (leftSidePhrase)<BR>
	#leftSidePhrase_pos# (leftSidePhrase_pos)<BR>
	#leftSidePhrase_len# (leftSidePhrase_len)<BR>
	#rightSidePhrase_pos# (rightSidePhrase_pos)<BR>
</cfoutput>
<CFFUNCTION name="fn_getValueZwischenPhrases" returntype="String">
    <CFARGUMENT name="arg_entireLine"     type="string" required="Yes">
    <CFARGUMENT name="arg_leftSidePhrase" type="string" required="Yes">
    <CFARGUMENT name="arg_rightSidePhrase" type="string" required="No" DEFAULT="$">
    <CFSCRIPT>
		entireLine = ARGUMENTS.arg_entireLine;
		leftSidePhrase = ARGUMENTS.arg_leftSidePhrase;
		rightSidePhrase = ARGUMENTS.arg_rightSidePhrase;
		desiredValue = Trim(Mid(entireLine, Find(leftSidePhrase,entireLine)+Len(leftSidePhrase), Find(rightSidePhrase,entireLine)-Find(leftSidePhrase,entireLine)-Len(leftSidePhrase)));
	</CFSCRIPT>
    <CFRETURN desiredValue>
</CFFUNCTION><HR>
<cfdump var="#fn_getValueZwischenPhrases("Sacramento (S)	23	$17.82","Sacramento (S)")#">