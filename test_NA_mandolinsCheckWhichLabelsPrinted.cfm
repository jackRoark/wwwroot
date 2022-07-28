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

<STYLE>BODY{font-family:tahoma;font-size:12px;}A.visited:black</STYLE>
<BODY LINK="Black" VLINK="Black" ALINK="Red">
<OL>

<LI><B>click on the label that's already printed</B>
<CFQUERY NAME="q_scInvoices" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT ch_AmazonOrderID
    FROM tb_sellerCentralOrders
    WHERE ch_AmazonOrderID IN 
(
'102-5622511-7357849','002-7550703-4957823','102-6766449-3533822','105-0775601-3005025','105-6215834-9701841','103-8479524-8667432','002-5245070-5877801','102-1916829-6564211','002-2382487-7691452','002-5744968-1931464','103-1451569-3181005','105-8225939-2625827','103-6647511-7398660','103-8259380-6842654','103-7061537-4649027','102-3175021-0856222','002-8005521-5377001','104-2174702-9304245','105-6652778-4302656','103-4479320-5213837','104-7498506-9669836','103-9331589-5589031 ','103-9549732-8637834','105-2623284-2670664','103-7309717-0198623','103-7747931-6219469','103-5234640-4006663','105-5130302-8497839','103-7655048-9808235','102-7516696-3384264','102-0134215-6210661','102-0663988-6549800','104-6854708-3650605','103-2882547-1713822','104-7472762-9661848','103-8371157-3659419','002-7654976-9702660','102-0405022-4908215','104-9801068-9210618','105-5530186-8799455','002-5001025-6418624','002-4736206-3323419','103-3644710-1643435','105-2351437-1225039'
)
    ORDER BY ch_AmazonOrderID
</CFQUERY>
<OL>
<CFOUTPUT QUERY="q_scInvoices">

<LI>
    
    <span ONDBLCLICK="this.style.color='black'" ONCLICK="this.style.color='red'"<CFIF ch_AmazonOrderID IS "002-5744968-1931464">
 STYLE="font-weight:bold"
</CFIF>>#ch_AmazonOrderID#</span><CFIF ch_AmazonOrderID IS "002-5744968-1931464">
<B style=color:green>DOUBLE</B>
</CFIF></CFOUTPUT><LI>102-5626318-7663457</OL>

