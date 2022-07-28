<!--- ==========================================================================

Template:           udf_businessDaysAdd.inc  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/22/2010  

Description:        "Allows you to only add business days to a date (in other 
                    words, it ignores weekends). Unlike dateAdd(), it only works 
					with days. "

Notes:              from http://www.cflib.org/udf/BusinessDaysAdd
                        
=========================================================================== --->


<cfscript>
/**
* Works just like dateAdd(), except it only adds business days
* Version 2 by Steven Van Gemert, svg2@placs.net
*
* @param date      Date you want to add business days to. (Required)
* @param number      Number of business days to add to date. (Required)
* @return Returns a date object.
* @author Billy Cravens (svg2@placs.netbilly@architechx.com)
* @version 2, August 10, 2005
*/
function businessDaysAdd(date,number) {
var cAdded = 0;
var tempDate = date;
var direction = compare(number,0);
while (cAdded LT abs(number)) {
    tempDate = dateAdd("d",direction,tempDate);
if (dayOfWeek(tempDate) GTE 2 AND dayOfWeek(tempDate) LTE 6) {
cAdded = incrementValue(cAdded);
}
}
return tempDate;
}
</cfscript>