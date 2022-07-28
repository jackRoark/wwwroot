<!--- ==========================================================================

Template:           udf_fixPrice.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               8/19/2004 

Description:        calculate price according to OM, cost, retail

Notes:              pass in OM, cost, retail
                    primarily needed because items sold in bulk to dealer may 
                    have an each retail ex. flags: 82759 
                    
                    formating shouldn't be done here, but rather right before
                    displaying 

                    D E P R E C  A T E D
                        
=========================================================================== --->
<CFFUNCTION name="fixPrice" returnType="string" access="public"> 
     
    <CFARGUMENT name="arg_OM"  		type="string" required="Yes">
    <CFARGUMENT name="arg_cost"  	type="string" required="Yes">
    <CFARGUMENT name="arg_retail" 	type="string" required="Yes">
    <CFARGUMENT name="arg_format" 	type="string" required="No" DEFAULT="yesFrmat">    
        
        <CFSET costNoHC     = ARGUMENTS.arg_cost>
        <CFSET costYesHC    = costNoHC + (costNoHC * .10)>
        <CFSET retail       = ARGUMENTS.arg_retail>
        <CFSET om           = ARGUMENTS.arg_OM>
        <CFSET OMcost       = costYesHC * om>
        <CFSET OMretail     = retail * om>
        <CFSET OMretailDisc = OMretail* .97><!--- minus 3% to compete with Ace --->
        <CFSET OMcost35     = OMcost * 1.35>
        
        <CFSET greaterPrice = Max(OMretailDisc, OMcost35)>
        
        <CFSET thisPrice = greaterPrice + 2><!---plus line charge--->
        <CFSET amzPrice = greaterPrice * 1.15 + 2><!---add 15% first--->
        
        <CFIF OMcost GT 200>
            <CFSET thisPrice = OMcost35>
            <CFSET amzPrice = OMcost35 * 1.15 + 2><!---add 15% first--->
        </CFIF>
        
        <!---remove zero before decimal if margin allows--->
        <CFIF (Right(Fix(thisPrice),1) IS "0") AND ((thisPrice - OMcost) GT 20.00)>
            <CFSET thisPrice = thisPrice - 1>
        </CFIF>
        <!---
            <CFOUTPUT><SPAN STYLE="color:red;font-weight:normal"><BR>
                costNoHC:: #costNoHC#<BR>
                costYesHC:: #costYesHC#<BR>
                retail:: #retail#<BR>
                om:: #om#<BR>
                OMcost:: #OMcost#<BR>
                OMretail:: #OMretail#<BR>
                OMretailDisc:: #OMretailDisc#<BR>
                OMcost35:: #OMcost35#<BR>
                greaterPrice:: #greaterPrice#<BR>
                thisPrice:: #thisPrice#<BR>
                <SPAN STYLE="font-weight:normal">amz::#amzPrice#<BR></SPAN></SPAN>
            </CFOUTPUT>
        --->
    <CFIF ARGUMENTS.arg_format IS "dontFormat"><!---
		<CFRETURN DecimalFormat(thisPrice)>--->
		<CFRETURN thisPrice>
	<CFELSE><!---
		<CFRETURN DollarFormat(thisPrice)>--->
		<CFRETURN thisPrice>
	</CFIF> 

</CFFUNCTION>
