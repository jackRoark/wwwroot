<!--- ==========================================================================

Template:           admin_returns_insertItem.cfm  
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               10/28/2008   

Description:        for manually inserting returned items 

Notes:              from admin_insertItem.cfm  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSET databaseToUse = application.bhs_inventory1>


<STYLE>BODY,TD,INPUT,LI{font-family:tahoma;font-size:11px}
    BODY{margin : 10 10 10 10}</STYLE>
<!--- <TITLE>Insert Returned Item</TITLE> --->
<BODY BGCOLOR="aliceblue">
<SPAN STYLE="font: bold 17px verdana">Returns Admin &nbsp;&nbsp; </SPAN>
<A HREF="admin_returns_searchOrders.cfm" TARGET="frame_adminItem_searchOrders">Search Orders</A> &nbsp;&nbsp; 
<A HREF="admin_returns_item.cfm" TARGET="frame_adminItem_searchOrders">Item Lookup</A> &nbsp;&nbsp; 
<A HREF="admin_returns_insertedToday.cfm" TARGET="frame_adminItem_searchOrders">Returns Inserted Today </A>
<OL>
<LI>Open package an grab the packing slip. Find the order number which appears in the "COMMENTS" column and enter it below 
    in <A HREF="admin_returns_searchOrders.cfm" TARGET="frame_adminItem_searchOrders">Search 
    Orders</A> in the "order number" box, then click the search button.
    <UL>
        <LI>If there's no packing slip, look for a printout of an email. Order numbers are usually in the subject of the email and are 
            always in one of the following 3 formats:
            <UL>
                <LI>BHS: 500xxxxx; ex.: 50016796
                <LI>Amazon: xxx-xxxxxxx-xxxxxxx; ex.: 103-0806991-0677015
                <LI>eBay: xxxxxxxxxxxx; ex.: 236283576003
            </UL> 
        <LI>If there's no email printout, get the numeric digits (ignore letters) from the RMA number on the label. (This is the 
            partial order number which can be used to find the entire order number.) Enter these numbers in "order number" below.
        <LI>If there's no RMA # on label, try to find by customer last name, or, if too many results, try first name and last name, 
            exactly as it appears on the return address.
        <LI>If more that one order is returned, find the correct one by matching the customer's name as well (usually near the top, since 
            the results are displayed in descending chronological order).
    </UL>

<LI>Click on the SKU to confirm the  details of the item on the <A HREF="admin_returns_item.cfm" TARGET="frame_adminItem_searchOrders">Item Lookup</A> screen.
<LI>Confirm the image, mfg # and UPC code then click the Next button.
<LI>Enter the rest of the info so that every box has data in it, then click the Insert button
<LI>Flatten box and spray paint over anything the customer might have written or any labels the customer might have had stuck on.
<LI>Next!
    
<!---  
qty = "Ord Qty" from 'Find Order Number" results 
shortDesc = short description(which is in bold black, above blue title) from http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&itemNumber=xxxxxxx where xxxxxxx is the sku.cost = "Total Cost" from 'Find Order Number" results 
cost= "" from 'Find Order Number" results 
order number = "Comments/Store P.O.#" from 'Find Order Number" results 
mfr # = model number from actual item 
UPC = upc number from actual item
confirm data 
does image from step 3.3 above match actual item? 
yes: goto step 4.2 
no:
 --->


</BODY>