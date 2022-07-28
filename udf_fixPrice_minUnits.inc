<!--- ==========================================================================

Template:           udf_fixPrice_minUnits.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               1/14/2009  

Description:        calculate price according to OM, cost, retail

Notes:              pass in OM, cost, retail
                    primarily needed because items sold in bulk to dealer may 
                    have an each retail ex. flags: 82759 
                    
                    formating shouldn't be done here, but rather right before
                    displaying, so clean number coming in and going out with:
                    udf_cleanFormat.cfm 
                    
                    from udf_fixPrice.inc
                    
                    THIS ONE WAS GOING TO BE USED BUT ENDED UP EDITING 
                    udf_fixPrice.inc
                    Now this is only used in admin_item.cfm 

                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">

<CFFUNCTION name="fixPrice" returnType="struct" access="public"> 
     
    <CFARGUMENT name="arg_OM"  		type="string" required="Yes">
    <CFARGUMENT name="arg_cost"  	type="string" required="Yes">
    <CFARGUMENT name="arg_retail" 	type="string" required="Yes">
    <CFARGUMENT name="arg_format" 	type="string" required="No" DEFAULT="yesFrmat">  
    <CFARGUMENT name="arg_venue" 	type="string" required="No" DEFAULT="bhs">      
        
        <CFSET costNoHC     = (ARGUMENTS.arg_cost)>
        <CFSET costYesHC    = costNoHC + (costNoHC * .10)>
        <CFSET retail       = (ARGUMENTS.arg_retail)>
        <CFSET om           = ARGUMENTS.arg_OM>
        <CFSET OMcost       = costYesHC * om>
        <CFSET OMretail     = retail * om>
        <CFSET OMretailDisc = OMretail * .97><!--- minus 3% to compete with Ace, when OM is 1 --->
        <CFSET OMcost35     = OMcost * 1.35><!---for when OMcost GT 570, margin need not be so high--->
        <CFSET OMcostBulk   = OMcost * 2 * .95><!---for when a whole unit is sold instead of the usual individual pieces i.e. flags (82759)--->
        <CFSET minRetail    = OMcost * 1.4>
        
        <!---determine which price before adding line charge and amz 15% ------>
        <!---35% of 570 is 200 which covers LTL plus profit--->
        <CFIF OMcost GT 570>
            <CFSET preLcAmz = OMcost35>
            <CFSET preLcAmz0 = OMcost35>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>OMcost GT 570, OMcost35</CFIF>
        <CFELSEIF OMretail LT OMcost>
            <CFSET preLcAmz = OMcostBulk>
            <CFSET preLcAmz0 = OMcostBulk>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>OMretail LT OMcost, OMcostBulk</CFIF>
        <CFELSEIF om IS 1>
            <CFSET preLcAmz = OMretailDisc>
            <CFSET preLcAmz0 = OMretailDisc>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>om IS 1, OMretailDisc</CFIF>
        <!---when OM is > 1--->
        <CFELSE>
            <!--- minus 3% to compete with Ace, Ace does -10% of OM retail --->
            <CFSET preLcAmz = (   (OMretail  - (OMretail * .10))  -  (OMretail  - (OMretail * .10)) * .03)    >
            <CFSET preLcAmz0 = (   (OMretail  - (OMretail * .10))  -  (OMretail  - (OMretail * .10)) * .03)    >
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>none of the above (om > 1), OMretail-10%-3%</CFIF>
        </CFIF>
        
        <!---
        <CFSET greaterPrice = Max(OMretailDisc, OMcost35)>--->
        
        <CFIF preLcAmz LT minRetail>
            <CFSET preLcAmz = minRetail>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>ace retail too low, minRetail used</CFIF>
        </CFIF>
        
        <CFSET thisPrice = preLcAmz><!---plus line charge---no, need to be 3% under ace's retail 
        (but let's add line charge to ebay and amz?)--->
        <CFSET amzPrice = preLcAmz * 1.15 + 4.50><!---add 15% first--->
        
        
        <!---remove zero before decimal if margin allows--->
        <CFIF (Right(Fix(thisPrice),1) IS "0") AND ((thisPrice - OMcost) GT 20.00)>
            <CFSET thisPrice = thisPrice - 1>
            <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>remove zero</CFIF>
        </CFIF>
        
        <!--- while OM  --->
        <!--- 
        cust. total price:
            price
            shipping
            
        bhs total cost:
            cost
            line charge
            shipping
            advertising
         ---><BR>
        <CFSCRIPT>
            minUnits = 1;
            lineCharge = 4.50;
            //shippingAvg_bhs = 8.50;
            //shippingAvg_cust = 9.50;
            //advertising = 0/*OMcost * 0.15*/;
            minProfit = 6.00;
            if(ARGUMENTS.arg_venue IS "amz"){
                minProfit = 13.00;
            }
            if(ARGUMENTS.arg_venue IS "ebay"){
                minProfit = 13.00;
            }
            
            
            //totalCost_bhs = OMcost * minUnits + lineCharge + shippingAvg_bhs + advertising;
            
            //totalPrice_cust = thisPrice * minUnits + shippingAvg_cust;
        
            price_cust = cleanFormat(thisPrice) * minUnits;
            cost_bhs = OMcost * minUnits + lineCharge;
            profit = price_cust - cost_bhs;
        </CFSCRIPT>
        <STYLE>.column1{color:blue}.column2{color:green}</STYLE>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
            <TR>
            	<TD>minUnits</TD>
                
            	<TD>thisPrice</TD>
            	<TD>* thisPrice</TD><!--- 
            	<TD CLASS="column1">+ sh cust</TD> --->
                
            	<TD>OMcost</TD>
            	<TD>* OMcost</TD><!--- 
            	<TD>+ sh bhs</TD> --->
            	<TD CLASS="column2">+ LC</TD>
                
            	<TD>profit (overage)</TD>
            </TR>
            <CFOUTPUT>            
            <TR>
            	<TD>#minUnits#</TD>
                
            	<TD>#cleanFormat(thisPrice)#</TD>
            	<TD CLASS="column1">#cleanFormat(thisPrice)#</TD>
                
            	<TD>#cleanFormat(OMcost)#</TD>
            	<TD>#cleanFormat(OMcost)#</TD><!--- 
            	<TD>+ sh bhs</TD> --->
                <CFSET cost_bhs = OMcost * minUnits + lineCharge>
            	<TD CLASS="column2">#cleanFormat(cost_bhs)#</TD>
                
            	<TD>#cleanFormat(profit)#</TD>
            </TR>
            </CFOUTPUT>
        <CFLOOP CONDITION="profit LT minProfit">
            <CFSCRIPT>
                minUnits = minUnits + 1;
                if(minUnits EQ 2){//only do it once (when it hits 2)
                    thisPrice = thisPrice * .97;//remove another 3 %
                }
                price_cust = cleanFormat(thisPrice) * minUnits;
                cost_bhs = OMcost * minUnits + lineCharge;
                profit = price_cust - cost_bhs;
                overage = profit - minProfit;
                if(overage GT 2.00){
                    thisPrice = (price_cust - overage + 1.00 ) / minUnits; //why? what's this for?
                    price_cust = (thisPrice) * minUnits;
                    cost_bhs = OMcost * minUnits + lineCharge;
                    profit = (price_cust) - cost_bhs;
                }
            </CFSCRIPT>
            <CFOUTPUT>
            <TR>
            	<TD>#minUnits#</TD>
                
            	<TD>#cleanFormat(thisPrice)#</TD>           
            	<TD>#cleanFormat(price_cust)#</TD>               
                
            	<TD>#cleanFormat(OMcost)#</TD>
                <CFSET OMcost_new = OMcost * minUnits>
            	<TD>#cleanFormat(OMcost_new)#</TD>                
            	<TD CLASS="column2">#cleanFormat(cost_bhs)#</TD>
                
            	<TD>#cleanFormat(profit)# (#cleanFormat(overage)#)</TD>
            </TR>
            </CFOUTPUT>
        </CFLOOP>
<CFOUTPUT>        
            <TR>
            	<TD COLSPAN="7">
                    <SPAN STYLE="font-weight:bold;color:red">#ARGUMENTS.arg_venue#</SPAN><BR>
                    $#cleanFormat(price_cust)# for #minUnits# units<BR>
                    Buy #minUnits# units for #cleanFormat(thisPrice)# each<BR>
                    Buy #minUnits# units @ #cleanFormat(thisPrice)# each<BR>
                    (#minUnits# units for #cleanFormat(price_cust)# plus shipping)<BR>
                    $#cleanFormat(thisPrice)# per unit<BR>
                    Minimum order: #minUnits# units<BR>
                    (1 Unit = #rv_OMtext.OMtext#) not fucking working! why not?<BR>
                    <DIV style="color:purple;background-color:white">
                        om= #om#;minUnits=#minUnits#<BR>

                        <CFSET numberOfCases = 1>
                        <CFSET caseQty       = 1>

                        <CFIF minUnits GT 1>
                            <CFSET numberOfCases = minUnits>
                        </CFIF>
                        <CFIF om GT 1>
                            <CFSET caseQty = om>
                        </CFIF>

                        <CFSET totalEaches = numberOfCases * caseQty>
                        <CFIF numberOfCases GT 1>
                            #numberOfCases# Cases (#caseQty# per case) [total of #totalEaches#]
                        </CFIF>    

                    </DIV>
                </TD>
            </TR>
</CFOUTPUT>            
        </TABLE>
        
        <CFIF Find("admin_item", CGI.SCRIPT_NAME) GT 0>
            <CFOUTPUT><SPAN STYLE="color:red;font-weight:normal"><BR>
                costNoHC:: #costNoHC#<BR>
                costYesHC:: #(costYesHC)#<BR>
                retail:: #(retail)#<BR>
                om:: #om#<BR>
                OMcost:: #(OMcost)#<BR>
                OMretail:: #(OMretail)#<BR>
                OMretailDisc:: #(OMretailDisc)#<BR>
                OMcost35:: #(OMcost35)#<BR>
                OMcostBulk:: #(OMcostBulk)#<BR>
                minRetail::#(minRetail)#<BR>
                preLcAmz0::#(preLcAmz0)#<BR>
                preLcAmz::#(preLcAmz)#<BR>
                thisPrice:: #(thisPrice)#<BR>
                <SPAN STYLE="font-weight:normal">amz::#(amzPrice)#<BR></SPAN></SPAN>
            </CFOUTPUT>
        </CFIF>
        <!--- 
    <CFIF ARGUMENTS.arg_format IS "dontFormat">
		<CFRETURN (thisPrice)>
	<CFELSE>
		<CFRETURN DollarFormat(thisPrice)>
	</CFIF>  --->
    
    
        <CFSET price_minUnits= StructNew()> 
        <CFIF ARGUMENTS.arg_format IS "dontFormat">
            <CFSET price_minUnits.price = thisPrice>
    	<CFELSE>
            <CFSET price_minUnits.price = DollarFormat(thisPrice)>
    	</CFIF> 
        <CFSET price_minUnits.minUnits  = minUnits>
        <CFRETURN price_minUnits>
            
        <CFDUMP VAR="#price_minUnits#">
</CFFUNCTION>
