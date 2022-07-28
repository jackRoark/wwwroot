<!--- ==========================================================================

Template:           udf_description.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/13/2004 

Description:        fixes "description" of tb_detail

Notes:              inserts a space where needed:
                    
                        between number and letter
                        between letter and number
                        between letter and ampersand 
                        between punctuation (exclamation-mark,quotation-mark,number-sign,ampersand) and letter) 
                            ex.:  2"long = 2" long
                        between double quotes and number
                            ex.: 8.5"3500 = 8.5" 3500
                            
                    then converts to titlecase
                        
=========================================================================== --->
<CFFUNCTION NAME="fixDescription" RETURNTYPE="string">
    <CFARGUMENT NAME="thisdescription" TYPE="string" REQUIRED="Yes">
        <CFSET position = 2>
        <CFSET currentPos = 2>
        <CFSET theString = #ARGUMENTS.thisdescription#>
        <CFLOOP CONDITION="currentPos GT 0">
            <CFSET arrayLenPos = REFindNoCase('[[:digit:]][[:alpha:]]|[[:alpha:]][[:digit:]]|[[:alpha:]]&|[[:punct:]][[:alpha:]]|(")[[:digit:]]', theString, position, "true")>
            <CFSET currentLen = arrayLenPos.len[1]>
            <CFSET currentPos = arrayLenPos.pos[1]>
            <CFIF currentPos GT 0>
                <CFSET theString = Insert(" ",  theString,  currentPos)>
            </CFIF>
            <CFSET position = currentPos + currentLen>
            <CFSET fixedDescription = Trim(TitleCase(theString))>
        </CFLOOP>       
        <CFRETURN fixedDescription>
</CFFUNCTION>