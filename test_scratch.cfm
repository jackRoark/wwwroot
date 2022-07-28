<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<BODY style="font-family:verdana;font-size:11px;">
<CFPARAM NAME="aceNumber" DEFAULT="1398213">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

<CFIF IsDefined("FORM.textArea_longDesc")>
    original:<br />
    <TEXTAREA style="font-size: 12px;font-family: Arial;width:400;height:200"><cfoutput>#FORM.textArea_longDesc#</cfoutput></TEXTAREA>
    <HR>
    <CFSET array_bullets = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <CFLOOP FROM="1" TO="#ArrayLen(array_bullets)#" INDEX="i">

        <!--- pad with 0 if needed ---><!--- MOVE INSIDE SECOND LOOP --->
        <CFIF Len(i) IS 1>
            <CFSET thisSequenceNumber = "0" & i>
        <CFELSE>
            <CFSET thisSequenceNumber = i>
        </CFIF>

        <CFSET thisBullet = Trim(array_bullets[i])>
        <!--- prefix with * if not first bullet --->
        <CFIF Left(thisBullet,1) NEQ '"'>
            <CFSET thisBullet = "*" & thisBullet>
        </CFIF>

        <!--- cut up long lines ---><!---
        <CFLOOP CONDITION="Len(thisBullet) GT 42"> --->
        <CFIF Len(thisBullet) GT 42>
            <HR><span style="font-family:'lucida console';font-size:11px">
            <CFSCRIPT>
                lastWordBeforeSpace = ListLast(Left(thisBullet,42)," ");/*no good*/
                positionOfLastWordBeforeSpace=Find(lastWordBeforeSpace, thisBullet);/*no good*/
                firstChunk=Left(thisBullet,positionOfLastWordBeforeSpace-2);//don't grab first letter of last word piece, nor the space-NO GOOD

                first42 = Left(thisBullet,42);
                regex = "(\w\s)";
                positionsOfAllSpaces = REFind(regex,first42,1,true);
                numberOfPositions = StructCount(positionsOfAllSpaces);
                lastMatchPosition = positionsOfAllSpaces.pos[numberOfPositions];

                //thisBullet = firstChunk;
            </CFSCRIPT>
            <cfoutput>
                A-<SPAN style=color:blue>thisBullet:</SPAN>                    #thisBullet#<br />
                B-<SPAN style=color:blue>thisBullet:</SPAN> 123456789<span style=color:blue>0</span>123456789<span style=color:red>0</span>123456789<span style=color:blue>0</span>123456789<span style=color:red>0</span>123456789<span style=color:blue>0</span>123456789<span style=color:red>0</span><br />
                C-<SPAN style=color:blue>thisBulletListLen:</SPAN>             #ListLen(thisBullet," ")#<br />
                D-<SPAN style=color:blue>first42:</SPAN>           #first42#<br />
                --positionsOfAllSpaces<cfdump var="#positionsOfAllSpaces#"><br />
                --<cfdump var="#numberOfPositions#"><br />
                lastMatchPosition: #lastMatchPosition# <br />
                E-<SPAN style=color:blue>lastWordBeforeSpace:</SPAN>           #lastWordBeforeSpace#<br />
                F-<SPAN style=color:blue>positionOfLastWordBeforeSpace:</SPAN> #positionOfLastWordBeforeSpace#<br />
                G-<SPAN style=color:blue>firstChunk:</SPAN>                    #firstChunk#<br />
                H-<SPAN style=color:blue>thisSequenceNumber</SPAN>             #thisSequenceNumber#<br />
                I-<SPAN style=color:blue>thisBullet</SPAN>                     #thisBullet#<br />
            </cfoutput>
            <CFSCRIPT>
                secondChunk = Right(thisBullet,Len(thisBullet)-Len(firstChunk)-1);
            </CFSCRIPT>
            <cfoutput><span style="font-family:'lucida console';font-size:11px">
                0th:#thisBullet#(#Len(Trim(thisBullet))#)<br />
                1st:#firstChunk#(#Len(firstChunk)#)<br />
                2nd:#secondChunk#(#Len(thisBullet)#-#Len(firstChunk)-1#=#Len(thisBullet)-Len(firstChunk)-1#)
            </cfoutput>
            <HR></span>
        <CFELSE><!---
            <cfoutput>
                #thisSequenceNumber#
                #thisBullet#    <br />
            </cfoutput> --->
        </CFIF><!---
        loop through all bullets first? adding *s where needed?, then append sequence number? --->


             <!---
        </CFLOOP> --->

        <cfoutput>#thisSequenceNumber# #thisBullet#(#Len(thisBullet)#)<br /></cfoutput>

        <CFQUERY name="q_longDesc" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_longDesc
            WHERE ace_sku = '#FORM.hidden_aceNumber#'
            AND sequence_number = '#thisSequenceNumber#'
        </CFQUERY>
        <CFIF q_longDesc.RecordCount IS 0><!---
            <CFQUERY name="q_i" DATASOURCE="#application.bhs_inventory1#">
                INSERT tb_longDesc(
                    ace_sku,
                    sequence_number,
                    bullet_text
                )
                VALUES(
                    '#FORM.hidden_aceNumber#',
                    '#thisSequenceNumber#',
                    '#Trim(array_bullets[i])#'
                )
            </CFQUERY> ---><!---
            <cfoutput>
                #thisSequenceNumber#
                #thisBullet#    <br />
            </cfoutput> --->
        </CFIF>
    </CFLOOP>
    <cfoutput>#ArrayLen(array_bullets)#</cfoutput>
</CFIF>

<CFSET bullets          = getBullets(aceNumber)>
<CFSET firstBullet      = bullets.firstBullet>
<CFSET remainingBullets = bullets.remainingBullets>

<CFOUTPUT><!---
    <CFIF firstBullet NEQ ""> --->

    <DIV CLASS="detailUsed" STYLE="font-weight:normal;FONT-SIZE: 10pt;border:1px solid green">
    <B STYLE="color:green">raw <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B>
        <BR>
        #firstBullet#
        #remainingBullets#
        <!--- "ok as is" button --->
        <FORM NAME="form3_longDescOK" METHOD="post">
            <INPUT TYPE="Hidden" NAME="hidden_noChangesLongDesc">
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="ok as is">
        </FORM>
        <BR>

        <FORM NAME="form3_longDesc" METHOD="post">
            <B STYLE="color:green">Enter new Description for <CFOUTPUT>#aceNumber#</CFOUTPUT>:</B><br />
            <TEXTAREA NAME="textArea_longDesc" STYLE="width:300;height:220;font:8pt 'MS Sans Serif'"></TEXTAREA><BR>
            <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#aceNumber#">
            <INPUT TYPE="Submit" VALUE="save">
        </FORM>
    </DIV>
</CFOUTPUT>