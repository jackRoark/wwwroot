<!--- ==========================================================================

Template:           cfmail_toMark.inc
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               5/1/2004

Description:        include in thankYou.cfm;

Notes:              (if to and cc have the same email address does it only send once?
                    copied over from NP 9/04
                        
=========================================================================== --->
<CFMAIL TO="Tony Bilbao<tbilbao@BuyHardwareSupplies.com>"
        FROM="BuyHardwareSupplies.com - Orders <tony@rpcpackaging.com>"
        SUBJECT="BHS Order ###this_invoiceNumber# !"
        TYPE="HTML">
<link rel="stylesheet" href="http://BuyHardwareSupplies.com/styleSheet.css" type="text/css">
    <BR><BR>
    <CFINCLUDE TEMPLATE="thankYou_content.inc">
    <BR><BR></CFMAIL>