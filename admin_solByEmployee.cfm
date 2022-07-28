<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFSET todaysDate = DateFormat(Now(),"mm/dd/yyyy")>
orders placed <CFOUTPUT>#todaysDate#</CFOUTPUT><BR>
    <CFQUERY NAME="q_rosa" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT COUNT (*) AS "total_rosa"
        FROM tb_specialOrderListings
        WHERE vc_logonID = 'rluna'
        AND dt_createDate = '#todaysDate#' 
        </CFQUERY>
        <!--- 
        <CFDUMP VAR="#q_rosa#" LABEL="rosa"> --->
    <CFQUERY NAME="q_duff" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT COUNT (*) AS "total_duffy"
        FROM tb_specialOrderListings
        WHERE vc_logonID = 'duffy'
        AND dt_createDate = '#todaysDate#' 
        </CFQUERY>
        <!--- 
        <CFDUMP VAR="#q_duff#" LABEL="duffy"> --->
    <CFQUERY NAME="q_perry" DATASOURCE="#application.bhsOrderInfo1#">
        SELECT COUNT (*) AS "total_perry"
        FROM tb_specialOrderListings
        WHERE vc_logonID = 'perry'
        AND dt_createDate = '#todaysDate#' 
        </CFQUERY>        <!--- 
        <CFDUMP VAR="#q_perry#" LABEL="perry"> --->
        
        
        <CFOUTPUT>
        rosa: #q_rosa.total_rosa#<BR>
        duffy: #q_duff.total_duffy#<BR>
        perry: #q_perry.total_perry#
        
        
        </CFOUTPUT>