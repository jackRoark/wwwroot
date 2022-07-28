<!--- ==========================================================================

Template:           udf_phoneFormat.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/30/2008  

Description:        

Notes:              
                        
=========================================================================== --->



<CFFUNCTION name="phoneFormat" returnType="string" access="public"> 
     
    <CFARGUMENT name="arg_phoneNumber_dirty" type="string" required="Yes">

    <CFSET phoneNumber_clean = ReReplace(ARGUMENTS.arg_phoneNumber_dirty, "[^0-9]", "", "ALL")>
    
    <CFSET areaCode = Left(phoneNumber_clean, 3)>
    <CFSET firstThree = Mid(phoneNumber_clean, 4,3)>
    <CFSET lastFour = Right(phoneNumber_clean, 4)>
    <CFSET allTen = "(" & areaCode & ") " & firstThree & "-" & lastFour>

    <CFRETURN allTen>

</CFFUNCTION>
