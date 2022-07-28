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
                    displaying, so clean number coming in and going out with:
                    udf_cleanFormat.cfm 
                    
                    debug display was moved to udf_fixPrice_minUnits.inc

                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<CFFUNCTION name="fixPrice" returnType="struct" access="public"> 
     
    <CFARGUMENT name="arg_OM"  		type="string" required="Yes">
    <CFARGUMENT name="arg_cost"  	type="string" required="Yes">
    <CFARGUMENT name="arg_retail" 	type="string" required="Yes">
    <CFARGUMENT name="arg_format" 	type="string" required="No" DEFAULT="yesFormat">  
    <CFARGUMENT name="arg_venue" 	type="string" required="No" DEFAULT="bhs">    
        
        <CFSET costNoHC     = cleanFormat(ARGUMENTS.arg_cost)>
        <CFSET costYesHC    = costNoHC + (costNoHC * .10)>
        <CFSET retail       = cleanFormat(ARGUMENTS.arg_retail)>
        <CFSET om           = ARGUMENTS.arg_OM>
        <CFSET OMcost       = costYesHC * om>
        <CFSET OMretail     = retail * om>
        <CFSET OMretailDisc = OMretail * .97><!--- minus 3% to compete with Ace, when OM is 1 --->
        <CFSET OMcost35     = OMcost * 1.35><!---for when OMcost GT 570, margin need not be so high--->
        <CFSET OMcostBulk   = OMcost * 2 * .95><!---for when a whole unit is sold instead of the usual individual pieces i.e. flags (82759)---><!--- perhaps in the future store "retail units" coming from hotsheets? --->
        <!--- no longer needed since minUnit ??? perhaps still, to keep min units from getting to high, like what happened with 1366509 --->
        <CFSET minRetail    = OMcost * 1.4>
        <CFSET OMretail_fake = 0><!--- needs to be set here for SKUs no longer in tb_detail --->
        
        <!---determine which price before adding line charge and amz 15% ------>
        <!---35% of 570 is 200 which covers LTL plus profit--->
        <CFIF OMcost GT 570>
            <CFSET preLcAmz = OMcost35>
            <CFSET preLcAmz0 = OMcost35>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>OMcost GT 570, </CFIF>
        <!--- when retail units GT om, like flags --->
        <CFELSEIF OMretail LT OMcost>
            <CFSET OMretail_fake = OMcost * 2>
            <CFSET preLcAmz = OMcostBulk>
            <CFSET preLcAmz0 = OMcostBulk>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>OMretail LT OMcost, </CFIF>
        <CFELSEIF om IS 1>
            <CFSET preLcAmz = OMretailDisc>
            <CFSET preLcAmz0 = OMretailDisc>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>om IS 1, </CFIF>
        <!---when OM is > 1--->
        <CFELSE>
            <!--- minus 3% to compete with Ace, Ace does -10% of OM retail --->
            <CFSET preLcAmz = (   (OMretail  - (OMretail * .10))  -  (OMretail  - (OMretail * .10)) * .03)    >
            <CFSET preLcAmz0 = (   (OMretail  - (OMretail * .10))  -  (OMretail  - (OMretail * .10)) * .03)    >
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>none of the above (om > 1)</CFIF>
        </CFIF>
        
        <!---
        <CFSET greaterPrice = Max(OMretailDisc, OMcost35)>--->
        
        <CFIF preLcAmz LT minRetail>
            <CFSET preLcAmz = minRetail>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>ace retail too low, minRetail used</CFIF>
        </CFIF>
        
        <CFSET thisPrice = preLcAmz><!---plus line charge---no, need to be 3% under ace's retail --->
        <CFSET amzPrice = preLcAmz * 1.15 + 2><!---add 15% first--->
        
        
        <!---remove zero before decimal if margin allows--->
        <CFIF (Right(Fix(thisPrice),1) IS "0") AND ((thisPrice - OMcost) GT 20.00)>
            <CFSET thisPrice = thisPrice - 1>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>remove zero</CFIF>
        </CFIF>
        
        <!--- minimum unit------------------------------------------------- --->
        <CFSCRIPT>
            minUnits = 1;
            lineCharge = 4.50;
            minProfit = 6.00;
            if(ARGUMENTS.arg_venue IS "amz"){
                minProfit = 10.00;
            }
            if(ARGUMENTS.arg_venue IS "ebay"){
                minProfit = 13.00;
            }
            price_cust = thisPrice * minUnits;
            cost_bhs = OMcost * minUnits + lineCharge;
            profit = price_cust - cost_bhs;
        </CFSCRIPT>
        <CFLOOP CONDITION="profit LT minProfit">
            <CFSCRIPT>
                minUnits = minUnits + 1;
                if(minUnits EQ 2){//only do it once (when it hits 2)
                    thisPrice = thisPrice * .97;//remove another 3 %
                }
                price_cust = thisPrice * minUnits;
                cost_bhs = OMcost * minUnits + lineCharge;
                profit = price_cust - cost_bhs;
                overage = profit - minProfit;
                if(overage GT 2.00){
                    thisPrice = (price_cust - overage + 1.00 ) / minUnits;
                    price_cust = (thisPrice) * minUnits;
                    cost_bhs = OMcost * minUnits + lineCharge;
                    profit = (price_cust) - cost_bhs;
                }
            </CFSCRIPT>
        </CFLOOP>
        
        <CFSET price_minUnits= StructNew()> 
        <CFIF ARGUMENTS.arg_format IS "dontFormat">
            <CFSET price_minUnits.price = cleanFormat(thisPrice)>
    	<CFELSE>
            <CFSET price_minUnits.price = DollarFormat(thisPrice)>
    	</CFIF> 
        <CFIF OMretail LT OMcost>
            <CFSET price_minUnits.OMretail  = cleanFormat(OMretail_fake)>
        <CFELSE>
            <CFSET price_minUnits.OMretail  = cleanFormat(OMretail)>
        </CFIF>
        <CFSET price_minUnits.minUnits  = minUnits>
        
        <CFRETURN price_minUnits>
        
</CFFUNCTION>
