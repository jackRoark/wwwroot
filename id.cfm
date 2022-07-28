<!--- ==========================================================================

Template:           alt_f_a_copy 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               menukey_s_enter 

Description:        

Notes:              
                        
=========================================================================== <CFINCLUDE TEMPLATE="notPublic.inc">
--->

<CF__cartIsCustomer 
	rIsCustomer = "[true|false]"
	rID = "[integer]">
    
	<CFOUTPUT>
	rIsCustomer {#rIsCustomer#}<BR>
	rID  {#rID#}<BR>
    session.custID {#session.custID#}<BR>
    
<CFDUMP VAR="#SESSION#" LABEL="session">
<CFDUMP VAR="#COOKIE#" LABEL="cookie">
<CFDUMP VAR="#CLIENT#" LABEL="client">
<CFDUMP VAR="#FORM#" LABEL="the form"><!---
<CFDUMP VAR="#VARIABLES#" LABEL="variables">

(#URL.m#)(#SESSION.marketing#)---></CFOUTPUT>