<!--- ==========================================================================

Template:           udf_makeTitleCase.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com 
Date:               9/5/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFSCRIPT>
function makeTitleCase(theString){
    if(Len(theString) > 1){
        theFirstLetter = Left(theString, 1);
        theRestOfTheString = RemoveChars(theString, 1, 1);
        theString_titleCase = UCase(theFirstLetter) & LCase(theRestOfTheString);
        return theString_titleCase; 
    }
}
</CFSCRIPT>