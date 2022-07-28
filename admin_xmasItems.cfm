<!--- 
==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<A HREF="mailto:tbilbao@gmai">tony@tonybilbao.com</A>

<CFQUERY NAME="q_xmasItems" DATASOURCE="#application.bhs_inventory1#">
    select * from tb_detail
    WHERE merch_cls_code IN(935,950,954,955)
</CFQUERY>

<OL>
	<LI>Double click on each SKU, copy and paste into acenet and click AVAIL CORP INV to see if it's available.','If AVAIL CORP INV = 0, do cn-cw','If AVAIL CORP INV is more than 0,  enter the following:
    <OL>
        <LI>Ship Method, select <B>Ship to Retailer</B></LI>
    	<LI>for Qty enter <B>1111111</B></LI>
    	<LI>then click <B>Order</B> button</LI>
        <LI>If at least TWO of the following RSCs have quantity, then it stays live: S, I, E, X</LI>
        <LI>If one or less of of the above RSCs have quantity, then do cn-cw, qty=0</LI>
        
    </OL>
</OL>
<OL>
<CFOUTPUT QUERY="q_xmasItems"><LI ONCLICK=this.style.color="red";>#Trim(stk_num)#</CFOUTPUT></OL>