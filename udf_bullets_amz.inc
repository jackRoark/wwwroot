<!--- ==========================================================================

Template:           udf_bullets_amz.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/14/2004 

Description:        to deal with first bullet of long desc, which is the name
                    and remaining bullets which are BHS's bullets on 5.cfm

Notes:              also removes the "Discover..." bullets, which deal with
                    planograms
                    
                    pass in acenumber 
                        
=========================================================================== --->
<CFFUNCTION NAME="getBullets" RETURNTYPE="struct">
    
    <CFARGUMENT NAME="thisAceNumber" TYPE="string" REQUIRED="Yes">

        <CFQUERY name="q_longDesc" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
            SELECT bullet_text
            FROM tb_longDesc
            WHERE ace_sku = '#ARGUMENTS.thisAceNumber#'
            ORDER BY sequence_number
        </CFQUERY>
        
        <CFSET list_valueList = ValueList(q_longDesc.bullet_text)>
        
        <CFSET list_bullets = "">
        <CFLOOP QUERY="q_longDesc">
            <CFSET list_bullets = ListAppend(list_bullets, Trim(bullet_text),  "~")>
        </CFLOOP>
                
        <!---first bullet with "~"--->
        <CFSET firstBullet_dirty = (SpanExcluding(list_bullets, "*"))>
        <CFIF Len(firstBullet_dirty) IS 0>
            <CFSET firstBullet_dirty = " ">
        </CFIF>
        
        <!---first bullet ohne "~"--->
        <CFSET firstBullet_clean = Replace(firstBullet_dirty, "~", " ", "ALL")>

        <!---find "discovery"--->
        <CFSET discoveryPosition = ListContainsNoCase(list_bullets, "discover",  "~")>
        <!---delete it if it exists--->
        <CFIF discoveryPosition GT 0>
            <CFSET list_bulletsOhneDiscovery = ListDeleteAt(list_bullets, discoveryPosition, "~")>
        <CFELSE>
            <CFSET list_bulletsOhneDiscovery = list_bullets>
        </CFIF>
        
        <!---replace instances of "ace #"--->
        <CFSET list_bulletsOhneDiscovery = ReplaceNoCase(list_bulletsOhneDiscovery,"Ace No.", "SKU ## ", "ALL")>
        <CFSET list_bulletsOhneDiscovery = ReplaceNoCase(list_bulletsOhneDiscovery,"Ace Nos.", "SKU ## ", "ALL")>
        <CFSET list_bulletsOhneDiscovery = ReplaceNoCase(list_bulletsOhneDiscovery,"Ace~No.", "SKU ## ", "ALL")>
        <CFSET list_bulletsOhneDiscovery = ReplaceNoCase(list_bulletsOhneDiscovery,"Ace~Nos.", "SKU ## ", "ALL")>
        <CFSET list_bulletsOhneDiscovery = ReplaceNoCase(list_bulletsOhneDiscovery,"Ace##", "SKU ## ", "ALL")>
        <CFSET list_bulletsOhneDiscovery = ReplaceNoCase(list_bulletsOhneDiscovery,"Ace~##", "SKU ## ", "ALL")>
        
        <!---remaining bullets with "~"--->
        <CFSET list_remainingBullets_dirty = Replace(list_bulletsOhneDiscovery, firstBullet_dirty, "")>
        
        <!---separate bullets with periods and spaces (for yahoo)--->
        <CFSET list_periods                 = Replace(list_remainingBullets_dirty, "*", "", "one")>
        <CFSET list_periods                 = Replace(list_periods, "~*", ". ", "ALL") & ".">
        <CFSET list_periods                 = Replace(list_periods               , "~", " ", "ALL")>
        
        <!---remaining bullets ohne "~"--->
        <CFSET list_remainingBullets_clean = Replace(list_remainingBullets_dirty, "~", " ", "ALL")>
         
        <!---asterisks replaced with bullets--->
        <CFSET list_remainingBullets_clean_LIs = "<UL CLASS=t5>" & Replace(list_remainingBullets_clean, "*",  "<LI>" ,  "ALL" ) & "</UL>">            

        <CFSET bullets                  = StructNew()> 
        <CFSET bullets.firstBullet      = Trim(TitleCase(firstBullet_clean))>
        <CFSET bullets.remainingBullets = list_remainingBullets_clean_LIs>
        <CFSET bullets.periodSeparated  = list_periods><!---
        <CFIF debug>--->
            <CFSET bullets.list_valueList 				= list_valueList>         
            <CFSET bullets.list_bullets  				= list_bullets>            
            <CFSET bullets.firstBullet_dirty  			= firstBullet_dirty>      
            <CFSET bullets.firstBullet_clean  			= firstBullet_clean>        
            <CFSET bullets.list_bulletsOhneDiscovery  	= list_bulletsOhneDiscovery>
            <CFSET bullets.list_remainingBullets_dirty  = list_remainingBullets_dirty>
            <CFSET bullets.list_periods  				= list_periods>
            <CFSET bullets.list_remainingBullets_clean  = list_remainingBullets_clean>
			<CFSET bullets.list_remainingBullets_clean_LIs = list_remainingBullets_clean_LIs><!---
        </CFIF>--->

        <!---for amz--->
        <CFIF ListLen(list_remainingBullets_clean,"*") GT 0>
            <CFSET bullets.forDesc = ListGetAt(list_remainingBullets_clean,1,"*" )>
        <CFELSE>
            <CFSET bullets.1 = "">
        </CFIF>  <!---
        <CFLOOP LIST="">
                <CFIF>

                </CFIF>--->
                
            <CFIF ListLen(list_remainingBullets_clean,"*") GT 1>
                <CFIF Len(ListGetAt(list_remainingBullets_clean,1,"*" ) GTE 1 AND ListGetAt(list_remainingBullets_clean,1,"*" ) LTE 100)>
                    <CFSET bullets.1 = ListGetAt(list_remainingBullets_clean,1,"*" )>
                <CFELSE>
                    <CFSET bullets.1 = "the">
                </CFIF>
            <CFELSE>
                <CFSET bullets.1 = "the">
            </CFIF> 
            <CFIF ListLen(list_remainingBullets_clean,"*") GT 2>
                <CFIF Len(ListGetAt(list_remainingBullets_clean,2,"*" ) GTE 1 AND ListGetAt(list_remainingBullets_clean,2,"*" ) LTE 100)>
                    <CFSET bullets.2 = ListGetAt(list_remainingBullets_clean,2,"*" )>
                <CFELSE>
                    <CFSET bullets.2 = "the">
                </CFIF>
            <CFELSE>
                <CFSET bullets.2 = "the">
            </CFIF> 
            <CFIF ListLen(list_remainingBullets_clean,"*") GT 3>
                <CFIF Len(ListGetAt(list_remainingBullets_clean,1,"*" ) GTE 1 AND ListGetAt(list_remainingBullets_clean,3,"*" ) LTE 100)>
                    <CFSET bullets.3 = ListGetAt(list_remainingBullets_clean,3,"*" )>
                <CFELSE>
                    <CFSET bullets.3 = "the">
                </CFIF>
            <CFELSE>
                <CFSET bullets.3 = "the">
            </CFIF> 
            <CFIF ListLen(list_remainingBullets_clean,"*") GT 4>
                <CFIF Len(ListGetAt(list_remainingBullets_clean,4,"*" ) GTE 1 AND ListGetAt(list_remainingBullets_clean,4,"*" ) LTE 100)>
                    <CFSET bullets.4 = ListGetAt(list_remainingBullets_clean,4,"*" )>
                <CFELSE>
                    <CFSET bullets.4 = "the">
                </CFIF>
            <CFELSE>
                <CFSET bullets.4 = "the">
            </CFIF> 
            <CFIF ListLen(list_remainingBullets_clean,"*") GT 5>
                <CFIF Len(ListGetAt(list_remainingBullets_clean,5,"*" ) GTE 1 AND ListGetAt(list_remainingBullets_clean,5,"*" ) LTE 100)>
                    <CFSET bullets.5 = ListGetAt(list_remainingBullets_clean,5,"*" )>
                <CFELSE>
                    <CFSET bullets.5 = "the">
                </CFIF>
            <CFELSE>
                <CFSET bullets.5 = "the">
            </CFIF> <!---
        </CFLOOP> --->
        
        
        <CFRETURN bullets>
        
</CFFUNCTION>

