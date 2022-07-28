<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        (805) 501-1116
=========================================================================== --->
731 286 2724 <BR>

<CFSCRIPT>
    areaCode = '805';
    firstThree = '501';
    lastFour = '1116';
    all = areaCode & '-' & firstThree & '-' & lastFour;
</CFSCRIPT>
 
<CFQUERY NAME="bhs_all" DATASOURCE="#application.bhs_cart1#">
    USE bhs_cart1
    SELECT * 
    FROM tb_customers
    WHERE vc_phone = '#all#'
</CFQUERY>


<CFQUERY NAME="amz" DATASOURCE="#application.bhsOrderInfo1#">
SELECT vc_BuyerPhoneNumber, ch_AmazonOrderID
FROM tb_sellerCentralOrders
WHERE vc_BuyerPhoneNumber LIKE '%#areaCode#%'
AND vc_BuyerPhoneNumber LIKE '%#firstThree#%'
AND vc_BuyerPhoneNumber LIKE '%#lastFour#%'
</CFQUERY>


<CFQUERY NAME="bhs" DATASOURCE="#application.bhs_cart1#">
SELECT * 
FROM tb_customers
WHERE vc_phone LIKE '%areaCode%'
AND vc_phone LIKE '%firstThree%'
AND vc_phone LIKE '%lastFour%'
</CFQUERY>


<CFDUMP VAR="#bhs_all#">
<CFDUMP VAR="#amz#">
<CFDUMP VAR="#bhs#">