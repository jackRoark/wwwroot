<!--- ==================================================================================

                                *** _cartMoneyValue.CFM ***

Template:       _cartMoneyValue.cfm
Description:    Returns a numeric value with no more than 2 decimal places, no commas, no "$".
Author:         Brian Willy (bwilly)
Date:           9/26/99

Syntax:         <CF__cartMoneyValue pNumber     = "[integer]"
                                    rMoneyValue = "[real]">

Example:        pNumber = 3425.2255 THEN rMoneyValue = 3425.23

*** NOTES:

==================================================================================== --->

<CFSET x = DecimalFormat(attributes.pNumber)>
<CFSET x = Replace(x, ",", "", "all")>
<CFSET x = Val(Trim(x))>

<CFSET caller.rMoneyValue = x>



