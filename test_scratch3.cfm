<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<BODY style="font-family:'lucida console';font-size:11px">
<!---


<CFSCRIPT>

    thisString =  '"CELEBRATIONS" EDISON BULB NOVELTY LIGHT S';
                 /*123456789|123456789|123456789|123456789|123456789|123456789|123456789|123456789|*/
    positionOfSpace = 1;
</CFSCRIPT>


<CFLOOP index="positionOfSpace" from="1" to="50" >

    <cfoutput>(#positionOfSpace#)</cfoutput>|
    <CFSCRIPT>

        positionOfSpace=Find(" ",thisString,positionOfSpace);
        positionOfSpace = positionOfSpace + 1;


    </CFSCRIPT>
    <cfoutput>#positionOfSpace#</cfoutput><br />
</CFLOOP> --->
<HR>
<CFSCRIPT>
    thisString =  '*This section provides a basic introduction to using flow-control tags.';/*
                   123456789|123456789|123456789|123456789|12XXXXXXX|123456789|123456789|123456789|123456789|123456789|123456789|123456789|123456789|*/
    positionOfSpace = 2;//because 1 will make cutHere 0
</CFSCRIPT>

<CFOUTPUT>
    <CFLOOP CONDITION = "Len(thisString) GT 42">

        <CFLOOP CONDITION = "positionOfSpace GT 1">
            thisString:<br />
            <span style=color:green>#thisString#</span><br />
            123456789|123456789|123456789|123456789|12XXXXXXX|XXXXXXXXX|XXXXXXXXX|XXXXXXXXX|<br />
            positionOfSpace BEFORE FIND: #positionOfSpace#<br />
            <CFSCRIPT>
                //get position of first space
                positionOfSpace=Find(" ",thisString,positionOfSpace);
            </CFSCRIPT>
            positionOfSpace AFTER FIND: #positionOfSpace#<br />

            <!--- after max length of words w/spaces is reached, exit to spit out first chunk and next chunk --->
            <CFIF positionOfSpace GT 42>
                break occurred<br />
                <CFBREAK>
            </CFIF>

            <CFSCRIPT>
                //don't include trailing space of first chunk
                cutHere = positionOfSpace - 1;

                //don't include leading space of next chunk
                beginingOfNextChunk = positionOfSpace + 1;

                //move the starting up one to pass up previous space found
                positionOfSpace = positionOfSpace + 1;
            </CFSCRIPT>
            cutHere: #cutHere#<br />
            beginingOfNextChunk: #beginingOfNextChunk#<br />

            <!---

            after max length of words w/spaces is reached, exit to spit out first chunk and next chunk
            <cfif positionOfSpace GT 42>
                break occurred<br />
                <CFBREAK>
            </cfif> --->
            <!---
            <cfif positionOfSpace GT 1>
                <cfset positionOfLastSpace = positionOfSpace - 1>
                <cfset cutHere = positionOfSpace - 2>
            </cfif> ---><!---

            positionOfLastSpace (positionOfSpace - 1): <B>#positionOfLastSpace#</B><br />
            cutHere (positionOfSpace - 2): #cutHere#<br /> --->

            <cfset firstChunk = Left(thisString,cutHere)>
            firstChunk:<br />
            #firstChunk#<br />
            123456789|123456789|123456789|123456789|12XXXXXXX|XXXXXXXXX|XXXXXXXXX|XXXXXXXXX|<br />
            <HR />

        </cfloop>
        <HR>
        <cfoutput>
            cutHere (positionOfSpace - 2): #cutHere#<br />
            first chunk:<br /><B style=color:blue>|#Left(thisString,cutHere)#|</B><br />
            <B>|123456789|123456789|123456789|123456789|12|</B>3456789|123456789|123456789|123456789|<br />
            <cfset thisString = Mid(thisString,cutHere+2,Len(thisString))>

            <!--- reset starting position of find in the new, shorter string --->
            <CFSCRIPT>
                positionOfSpace=2;
            </CFSCRIPT>

            <!--- add * to subsequent chunks and asign  --->
            <em>new string:</em> <span style=color:gray>#thisString#</span><br />
            <i>new position 0f last space:</i> #positionOfSpace#<br />
            <B>#Left(thisString,positionOfSpace)#</B><br />
            <B>123456789|123456789|123456789|123456789|12</B>3456789|123456789|123456789|123456789|<br />
            <HR><HR>
        </cfoutput>

    </CFLOOP>

    <B>|#thisString#|<br />
    |123456789|123456789|123456789|123456789|12XXX
</CFOUTPUT>


