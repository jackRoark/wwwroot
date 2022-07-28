<!--- ==========================================================================

Template:           udf_listLeft.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/16/2004 

Description:        from 
                    http://www.macromedia.com/cfusion/webforums/forum/messageview.cfm?catid=3&threadid=891612&forumid=1

Notes:              
                        
=========================================================================== --->
<cfscript>
function ListLeft(list, numElements){
    loopMax = min(listLen(list),numElements);
    newList = "";
    for (loop = 1; loop LTE loopMax; loop = loop + 1){
        newList = listAppend(newList, Trim(TitleCase(listGetAt(list,loop))));
    }
    return newList;
}
</cfscript>
