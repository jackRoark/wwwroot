<!--- ==========================================================================

Template:           udf_spaceBeforeFirstNumber.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/13/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFFUNCTION NAME="spaceBeforeFirstNumber" RETURNTYPE="string">
    <CFARGUMENT NAME="thisdescription" TYPE="string" REQUIRED="Yes">
    
        <CFSET indexOfFirstNumber = FindOneOf("123456789",thisdescription)>
        
        <CFIF indexOfFirstNumber GT 3>
            <CFSET indexOfFirstNumberMinusOne = indexOfFirstNumber - 1>
            <CFSET betterDescription = Insert(" ", thisdescription, indexOfFirstNumberMinusOne)>
        <CFELSE>
            <CFSET betterDescription = thisdescription>
        </CFIF>
        <CFRETURN betterDescription>
</CFFUNCTION>


<CFFUNCTION NAME="fixDescription" RETURNTYPE="string">
    <CFARGUMENT NAME="thisdescription" TYPE="string" REQUIRED="Yes">

        <CFSET counter = 0>
        <CFSET theString = #ARGUMENTS.thisdescription#>
        <CFLOOP INDEX="i" FROM="1" TO="20" STEP="1">
            <CFOUTPUT>
                <CFSET temp1 = REFindNoCase("[[:digit:]][[:alpha:]]|[[:alpha:]][[:digit:]]|[[:alpha:]]&|[[:punct:]][[:alpha:]]", theString, counter, "true")>
                <CFSET temp2 = Insert(" ",  theString,  temp1.pos[1])>
                <CFSET counter = counter + temp1.pos[1]>
                <CFSET theString = temp2>
            </CFOUTPUT>
        </CFLOOP>
        <CFSET fixedDescription = Trim(TitleCase(theString))>
        
        <CFRETURN fixedDescription>
</CFFUNCTION>