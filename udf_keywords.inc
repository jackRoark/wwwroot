<!--- ==========================================================================

Template:           udf_keywords.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/2/2004 

Description:        format keywords for meta tag 

Notes:              pass in content, and number of keywords you want returned if 
                    you want a number other that 20 
                        
=========================================================================== --->
<CFFUNCTION NAME="makeKewordList" RETURNTYPE="string">
    
    <CFARGUMENT NAME="keywordList" TYPE="string" REQUIRED="Yes">
    <CFARGUMENT NAME="numberOrWords" TYPE="numeric" REQUIRED="No" DEFAULT="20">
	
	<CFSET listAlphaOnly = REReplaceNoCase(Lcase(ARGUMENTS.keywordList), "[^[:alpha:]]", ",", "ALL")>
	
	<CFSET newList = "">
	
	<CFLOOP INDEX="listElement" LIST="#listAlphaOnly#" DELIMITERS=",">
		<CFIF Len(listElement) GT 4>
			<CFSET newList = ListAppend(newList,listElement,",")>
		</CFIF>
	</CFLOOP>
	
	<CFSET choppedList = Lcase(ListLeft(newList, ARGUMENTS.numberOrWords))>
	
	<CFRETURN choppedList>
        
</CFFUNCTION>