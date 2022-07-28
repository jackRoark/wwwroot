<!--- ==========================================================================

Template:           udf_amzSearchTerms.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               6/5/2006  

Description:        from  udf_keywords.inc

Notes:              pass in dirty list
                        
=========================================================================== --->
<CFFUNCTION NAME="makeSearchTerms" RETURNTYPE="struct">
    
    <CFARGUMENT NAME="searchWordList" TYPE="string" REQUIRED="Yes">
	
    <!---remove anything that's not a word--->
	<CFSET listAlphaOnly = REReplaceNoCase(Lcase(ARGUMENTS.searchWordList), "[^[:alpha:]]", ",", "ALL")>
	
    <!---remove terms of 4 characters or less--->
	<CFSET list_longTerms = "">	
	<CFLOOP LIST="#listAlphaOnly#" INDEX="i">
		<CFIF Len(i) GT 4>
			<CFSET list_longTerms = ListAppend(list_longTerms,i,",")>
		</CFIF>
	</CFLOOP>
    
	<CFSET list_searchTerms1 = "">	
	<CFSET list_searchTerms2 = "">	
	<CFSET list_searchTerms3 = "">	
	<CFSET list_searchTerms4 = "">	
	<CFSET list_searchTerms5 = "">	
    <CFSET searchTerms= StructNew()> 
	
	<CFSET stop = "no">	
    <CFLOOP CONDITION="stop IS 'no' AND ListLen(list_longTerms) GT 0">
        <CFSET elementToInsert = ListGetAt(list_longTerms,"1")>
        <CFSET proposedLength = Len(ListAppend(list_searchTerms1, elementToInsert))>
        <CFIF proposedLength LTE 50>
            <CFSET list_searchTerms1 = ListAppend(list_searchTerms1, elementToInsert)>
            <CFSET list_longTerms = ListDeleteAt(list_longTerms, "1")>
        <CFELSE>
        	<CFSET stop = "yes">	
        </CFIF>
    </CFLOOP>
    <CFSET searchTerms.1 = list_searchTerms1>
    
    <CFIF ListLen(list_longTerms) GT 0>
    	<CFSET stop = "no">	
        <CFLOOP CONDITION="stop IS 'no' AND ListLen(list_longTerms) GT 0">
            <CFSET elementToInsert = ListGetAt(list_longTerms,"1")>
            <CFSET proposedLength = Len(ListAppend(list_searchTerms2, elementToInsert))>
            <CFIF proposedLength LTE 50>
                <CFSET list_searchTerms2 = ListAppend(list_searchTerms2, elementToInsert)>
                <CFSET list_longTerms = ListDeleteAt(list_longTerms, "1")>
            <CFELSE>
            	<CFSET stop = "yes">	
            </CFIF>
        </CFLOOP>
        <CFSET searchTerms.2 = list_searchTerms2>
    <CFELSE>
        <CFSET searchTerms.2 = "a">
    </CFIF>  
    
    <CFIF ListLen(list_longTerms) GT 0>
    	<CFSET stop = "no">	
        <CFLOOP CONDITION="stop IS 'no' AND ListLen(list_longTerms) GT 0">
            <CFSET elementToInsert = ListGetAt(list_longTerms,"1")>
            <CFSET proposedLength = Len(ListAppend(list_searchTerms3, elementToInsert))>
            <CFIF proposedLength LTE 50>
                <CFSET list_searchTerms3 = ListAppend(list_searchTerms3, elementToInsert)>
                <CFSET list_longTerms = ListDeleteAt(list_longTerms, "1")>
            <CFELSE>
            	<CFSET stop = "yes">	
            </CFIF>
        </CFLOOP>
        <CFSET searchTerms.3 = list_searchTerms3>
    <CFELSE>
        <CFSET searchTerms.3 = "a">
    </CFIF>  
    
    <CFIF ListLen(list_longTerms) GT 0>
    	<CFSET stop = "no">	
        <CFLOOP CONDITION="stop IS 'no' AND ListLen(list_longTerms) GT 0">
            <CFSET elementToInsert = ListGetAt(list_longTerms,"1")>
            <CFSET proposedLength = Len(ListAppend(list_searchTerms4, elementToInsert))>
            <CFIF proposedLength LTE 50>
                <CFSET list_searchTerms4 = ListAppend(list_searchTerms4, elementToInsert)>
                <CFSET list_longTerms = ListDeleteAt(list_longTerms, "1")>
            <CFELSE>
            	<CFSET stop = "yes">	
            </CFIF>
        </CFLOOP>
        <CFSET searchTerms.4 = list_searchTerms4>
    <CFELSE>
        <CFSET searchTerms.4 = "a">
    </CFIF>  
    
    <CFIF ListLen(list_longTerms) GT 0>
    	<CFSET stop = "no">	
        <CFLOOP CONDITION="stop IS 'no' AND ListLen(list_longTerms) GT 0">
            <CFSET elementToInsert = ListGetAt(list_longTerms,"1")>
            <CFSET proposedLength = Len(ListAppend(list_searchTerms5, elementToInsert))>
            <CFIF proposedLength LTE 50>
                <CFSET list_searchTerms5 = ListAppend(list_searchTerms5, elementToInsert)>
                <CFSET list_longTerms = ListDeleteAt(list_longTerms, "1")>
            <CFELSE>
            	<CFSET stop = "yes">	
            </CFIF>
        </CFLOOP>
        <CFSET searchTerms.5 = list_searchTerms5>
    <CFELSE>
        <CFSET searchTerms.5 = "a">
    </CFIF>  
            
        
	<CFRETURN searchTerms>
        
</CFFUNCTION>
