<!--- ==========================================================================

Template:           udf_cleanFormat.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               12/5/2004

Description:        like dollarFormat and DecimalFormat but without $ nor comma
                    and cleans first

Notes:              like _cartMoneyValue.cfm
                    now replacing parenthesis with a negative sign

=========================================================================== --->
<CFFUNCTION name="cleanFormat" returnType="string" access="public">

    <CFARGUMENT name="arg_thisNumber" type="string" required="Yes">

    <CFSET thisNumber_noCommas       = Replace(ARGUMENTS.arg_thisNumber,",","","all")>
    <CFSET thisNumber_noQuotes       = Replace(thisNumber_noCommas,'"','','all')>
    <CFSET thisNumber_noDollarSign   = Replace(thisNumber_noQuotes,"$","","all")>

    <!--- turn a negative number in parenthesis to a regular negative number --->
    <CFIF FindOneOf("(",thisNumber_noDollarSign,0)>
        <CFSET thisNumber_noDollarSign = -1 * ReplaceList(thisNumber_noDollarSign, "(,)", "")>
    </CFIF>

    <CFSET thisNumber_2DecimalPlaces = DecimalFormat(thisNumber_noDollarSign)>


    <!---strip commas again--->
    <CFSET thisNumber_done           = Replace(thisNumber_2DecimalPlaces,",","","all")>

    <CFRETURN thisNumber_done>

</CFFUNCTION>
