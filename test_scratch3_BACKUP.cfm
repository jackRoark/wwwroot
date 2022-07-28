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
    thisString =  '*AAH  AAL AAS ABA ABS ABY ACE ACT ADD ADO ADS ADZ AFF
as AGA AGE AGO AHA AHI AHS AID AIL AIM AIN AIR AIS
as ALA ALB ALE ALL ALP ALS ALT AMA AMI AMP AMU ANA
as ANE ANI ANT ANY APE APP APT ARB ARC ARE ARF ARK
as ARS ART ASH ASK ASP ASS ATE ATT AUK AVA AVE AVO
as AWE AWL AWN AXE AYE AYS AZO ';/*
                   123456789|123456789|123456789|123456789|12XXXXXXX|123456789|123456789|123456789|123456789|123456789|123456789|123456789|123456789|*/
    positionOfSpace = 2;//because 1 will make cutHere 0
</CFSCRIPT>

<CFOUTPUT>
    <CFLOOP CONDITION = "Len(thisString) GT 42">
    
        <CFLOOP CONDITION = "positionOfSpace GT 1">  
            thisString:<br />
            <span style=color:green>#thisString#</span><br />
            123456789|123456789|123456789|123456789|12XXXXXXX|XXXXXXXXX|XXXXXXXXX|XXXXXXXXX|<br />
            positionOfSpace BEFORE: #positionOfSpace#<br />
            <CFSCRIPT>        
                positionOfSpace=Find(" ",thisString,positionOfSpace);
                positionOfSpace = positionOfSpace + 1;
            </CFSCRIPT>
            positionOfSpace AFTER find: #positionOfSpace#<br />
            
            <cfif positionOfSpace GT 45><!--- because cutHere is minus 3 below --->
                <cfbreak>
            </cfif>
            
            <cfif positionOfSpace GT 1>
                <cfset positionOfLastSpace = positionOfSpace - 1>     
                <cfset cutHere = positionOfSpace - 2>            
            </cfif>
            
            positionOfLastSpace (positionOfSpace - 1): #positionOfLastSpace#<br /> 
            cutHere (positionOfSpace - 2): #cutHere#<br />
             
            <cfset firstChunk = Left(thisString,cutHere)>
            firstChunk:<br />
            #firstChunk#<br />
            123456789|123456789|123456789|123456789|123456789|123456789|123456789|123456789|<br />
            <HR />
            
        </cfloop>
        <HR>
        <cfoutput>
            cutHere (positionOfSpace - 2): #cutHere#<br />
            first chunk:<br /><B style=color:blue>|#Left(thisString,cutHere)#|</B><br />
            <B>|123456789|123456789|123456789|123456789|12|</B>3456789|123456789|123456789|123456789|<br />
            <cfset thisString = Mid(thisString,cutHere+2,Len(thisString))>
            <CFSCRIPT>        
                positionOfSpace=2;
            </CFSCRIPT>
            <em>new string:</em> <span style=color:gray>#thisString#</span><br />
            <i>new positionOfLastSpace:</i> #positionOfSpace#<br />
            <B>#Left(thisString,positionOfLastSpace)#</B><br />
            <B>123456789|123456789|123456789|123456789|12</B>3456789|123456789|123456789|123456789|<br />
            <HR><HR>
        </cfoutput>
    
    </CFLOOP>

    <B>|#thisString#|</B>  
</CFOUTPUT>

 
      