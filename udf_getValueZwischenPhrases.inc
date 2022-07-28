<!--- ==========================================================================

Template:       udf_getValueZwischenPhrases.inc
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 3/15/15 10:38A Sunday

Description:    grab a value between two known phrases

Notes:          built at test_regex3.cfm

                had originally done this with a regex but there was a strange
                counting of spaces because of tabs. see test_regex2.cfm

				pass in entire line, left phrase [and right phrase if not
				coming from rsc quaitities [and right phrase position if not
				the first appearance]]

                there's no need for this to be as a CFFUNCTION instead of just
				simply in this style:

				<cfscript>
					function twoPower(exponent) {
					    return 2^exponent;
					}
				</cfscript>

                ("The most important advantage of using the cffunction tag over
				defining a function in CFScript is that you can include CFML
				tags in the function...")

                DEPRECATED! see notes in test_regex3.cfm
                NO, WAIT: still used for rsc qtys
=========================================================================== --->
<CFFUNCTION name="fn_getValueZwischenPhrases" returntype="String">
    <CFARGUMENT name="arg_entireLine"              type="string"    required="Yes">
    <CFARGUMENT name="arg_leftSidePhrase"          type="string"    required="Yes">
    <CFARGUMENT name="arg_rightSidePhrase"         type="string"    required="No" DEFAULT="$">
    <cfargument name="arg_rightSidePhraseStatrPos" type="numeric"   required="No" DEFAULT="1">
    <CFSCRIPT>
		entireLine      = ARGUMENTS.arg_entireLine;
		leftSidePhrase  = ARGUMENTS.arg_leftSidePhrase;
        rightSidePhrase = ARGUMENTS.arg_rightSidePhrase;
        rightSidePos    = ARGUMENTS.arg_rightSidePhraseStatrPos;

        // first remove "Search result for [XXXXXxx]" which appears sometimes (when qtys copied before page has fully loaded?)
        regex_searchResultsFor = "Search result for +([0-9]+)";
        entireLine = REReplace(entireLine, regex_searchResultsFor,"","ALL");

        // rightSidePhrase is string
		if (not isNumeric(rightSidePhrase)){
	        desiredValue = Trim(Mid(
                                    entireLine,
                                    
                                    /*pos is where left phrase starts, plus its length..*/
	                                Find(leftSidePhrase,entireLine)+Len(leftSidePhrase),
                                    
                                    /*...until where right side starts minus???*/
	                                Find(rightSidePhrase,entireLine,rightSidePos)-Find(leftSidePhrase,entireLine)-Len(leftSidePhrase)));
		// rightSidePhrase is end pos
        }else{
            desiredValue = Trim(Mid(entireLine,
                                    Find(leftSidePhrase,entireLine)+Len(leftSidePhrase),
                                    rightSidePhrase));
		}
	</CFSCRIPT>
    <CFRETURN desiredValue>
</CFFUNCTION> 