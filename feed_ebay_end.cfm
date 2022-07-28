<!--- ==========================================================================

Template:           feed_ebay_end.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               3/9/2008       

Description:        end items on ebay after they've been removed from tb_detail

Notes:              end items in Active that are not in tb_detail
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">


<CFSET fileToRead = "E:\sites\buyHardwareSupplies\marketing\ebay\active\FileExchange_Response_4903322.csv">

<CFQUERY NAME="q_ebay" DATASOURCE="dsn_csvFiles" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#"><!--- had set up dsn_scLateOrders at tab-delimited but doesn't work now dsn_csvFiles does ?! --->
    SELECT [Custom Label] AS sku, [Item ID] AS itemID
    FROM #fileToRead#
</CFQUERY>

<CFQUERY NAME="q_bhs" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#">
    SELECT in_aceNumber
    FROM tb_canceledNew_admin
    WHERE ch_status <> 'll'
    
</CFQUERY>

<!--- 
<CFSET list_itemID = QuotedValueList(q_ebay.sku)>  --->
<!--- 
<CFABORT SHOWERROR="ok"> 
        WHERE in_aceNumber IN (#Replace(list_itemID,"''","'","ALL")#) 
        

<CFQUERY NAME="q_all" DATASOURCE="#application.bhs_inventory1#">
    SELECT stk_num
    FROM tb_detail
    WHERE stk_num NOT IN (#Replace(list_itemID,"''","'","ALL")#)
</CFQUERY>
 --->


<CFQUERY dbtype="query" name="asdfasdfasdfasd">
    SELECT q_ebay.itemID
    FROM q_ebay, q_bhs
    WHERE q_ebay.sku IN (q_bhs.in_aceNumber)

</CFQUERY>


ALL ABOVE DEPRECATED

DTS IS DONE
I just queried via query analyzer then copied and pasted into 
O:\sites\buyHardwareSupplies\marketing\ebay\end\ebay_end_090126.csv


2/10/2009
COMPLETELY DEPRECATED, SEE admin_EBAYinventory.cfm