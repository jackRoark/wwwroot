<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<CFMAIL BCC="tony@buyhardwaresupplies.com" TO="PAUL HAGGETT <xxxxxx@xxxxxxxxx.xxxxxxx>"
        FROM="Buy Hardware Supplies<service@buyhardwaresupplies.com>" 
        SUBJECT="Thank you for your order! (50021174)"
        <!--- SERVER="smtp.gmail.com" ---> <!--- or smtp.googlemail.com --->
        <!--- PORT=465  ---><!--- 
        TYPE="HTML"  ---><!--- 
        useSSL="yes"
        password="7432tt"
        username="service@buyhardwaresupplies.com" --->>
Dear Paul Haggett,

This email confirms your order at BuyHardwareSupplies.com.

Order number:  50021174

Item(s):  
1) Supurr-Flex Metallic Ducting, Duct Supurr- Flx 3" X 25 


Total amount:  $32.16

This amount has been charged to your credit card
ending with digits 1008.

Thank you for shopping at BuyHardwareSupplies.com,

BuyHardwareSupplies.com Staff
service@buyhardwaresupplies.com
http://BuyHardwareSupplies.com
</CFMAIL>
done