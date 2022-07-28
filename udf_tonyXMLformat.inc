<!--- ==========================================================================

Template:           udf_tonyXMLformat.inc  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               12/11/2008  

Description:        like XMLFormat but no bugs

Notes:              where the FUCK is the extra space at the position 1 coming
                    from?!?
                        
=========================================================================== --->
<CFFUNCTION name="tonyXMLFormat" returnType="string" access="public"> 
     
    <CFARGUMENT name="arg_thisString" type="string" required="Yes">

    <!--- first replace any unknown chars (anything not punctuation nor alpha nor numeric with a space --->
    <CFSET thisString = REReplace(ARGUMENTS.arg_thisString,"[^[:punct:][:alnum:]]"," ","all")>
    
    <!--- then replace any known chars with Escaped representation --->
    <CFSET thisString = XMLFormat(thisString)>
    
    <!--- then replace the &apos; with &#39;  --->
    <CFSET thisString_done = Replace(thisString, "&apos;", "&##39;","all")>
    
    <CFRETURN thisString_done>

</CFFUNCTION>

