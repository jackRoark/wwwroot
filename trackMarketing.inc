<!--- ==========================================================================

Template:           trackMarketing.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com 
Date:               6/10/2004  

Description:        include for pages that are reference from marketing links 

Notes:              grabs url parameters and inserts them into marketing db
                    m = marketing company
                    
                    copied from NP 9/28/04 
                        
=========================================================================== --->
<CFPARAM NAME="URL.m" DEFAULT="">

<CFIF URL.m NEQ "">
    <CFSET this_dateReferer         = CreateODBCDateTime(Now())>
    <CFSET this_referer             = Left(cgi.HTTP_REFERER, 8000)>
    <CFSET this_ip                  = CGI.REMOTE_ADDR>
    
    <CFSWITCH EXPRESSION="#URL.m#">
        <!---yahoo product submit--->
        <CFCASE VALUE="y1">
            <CFSET this_marketingCompany = 1>
        </CFCASE>
        <!---froogle--->
        <CFCASE VALUE="g1">
            <CFSET this_marketingCompany = 2>
        </CFCASE>
        <!---google adwords--->
        <CFCASE VALUE="g2">
            <CFSET this_marketingCompany = 3>
        </CFCASE>
        <!---bizrate--->
        <CFCASE VALUE="b1">
            <CFSET this_marketingCompany = 4>
        </CFCASE>
        <!---shopping.com --->
        <CFCASE VALUE="s1">
            <CFSET this_marketingCompany = 5>
        </CFCASE>
        <!---priceGrabber --->
        <CFCASE VALUE="p1">
            <CFSET this_marketingCompany = 6>
        </CFCASE>
        <!---priceRunner --->
        <CFCASE VALUE="p2">
            <CFSET this_marketingCompany = 7>
        </CFCASE>
        <!--- sortPrice --->
        <CFCASE VALUE="sp">
            <CFSET this_marketingCompany = 8>
        </CFCASE>
        <CFDEFAULTCASE>
            <!--- nexTag = 9 --->
            <!--- smarter = 10 --->
            <!--- become = 11 --->
            <!--- theFind = 12 --->
            <!--- bing = 13 --->
            <!--- bongo = 14 --->
            <CFSET this_marketingCompany = URL.m>
        </CFDEFAULTCASE>
    </CFSWITCH>
    
    <CFQUERY NAME="q_insertMarketing" DATASOURCE="#application.bhsMarketing1#">
        INSERT tb_referer(
            dt_dateReferer,
            vc_marketingCompany,  <!---          
            vc_searchTerms,--->
            vc_referer,
            vc_ip
        )                
        VALUES(
            #this_dateReferer#,
            '#this_marketingCompany#',<!---
            '#this_searchTerms#',--->
            '#this_referer#',
            '#this_ip#'    
        )
    </CFQUERY>
</CFIF>

