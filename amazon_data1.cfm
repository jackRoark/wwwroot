<!--- ==========================================================================

Template:           amazon_data1.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/2/2004 

Description:        for making buyhardwaresupplies3.txt for froogle feed  

Notes:              copied from yahoo_data5.cfm
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPriceAmazon.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">

start: <CFOUTPUT>#now()#</CFOUTPUT><BR>
<CFFLUSH>
<CFQUERY NAME="q_amazon" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE dom_qty = '1'
</CFQUERY>
recordCount: <CFOUTPUT>#q_amazon.RecordCount#</CFOUTPUT><BR>
<CFFLUSH>

<!---delimiter--->
<CFSET d = "	">
<CFSET currentRow = 1>
<CFSET batchNumber_start = 44001>
<CFSET batchNumber_finish = 47798>
<CFOUTPUT>
batchNumber_start #batchNumber_start#<BR>
batchNumber_finish #batchNumber_finish#<BR>
<CFFLUSH>
</CFOUTPUT>

<CFSAVECONTENT variable="content"><CFOUTPUT>item-is-marketplace#d#product-id#d#product-id-type#d#item-condition#d#item-note#d#price#d#sku#d#item-name#d#item-description#d#category1#d#image-url#d#quantity#d#add-delete#d#expedited-shipping#d#will-ship-internationally#d#shipping-fee#d#browse-path#d#storefront-feature#d#boldface#d#asin1#d#asin2#d#asin3#chr(13)##chr(10)#</CFOUTPUT>
	<CFLOOP QUERY="q_amazon" STARTROW="#batchNumber_start#" ENDROW="#batchNumber_finish#">   
        <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
	
        <CFSET bullets = getBullets(stk_num)>
        
        <CFSCRIPT>				
            //Required Marketplace Column Headers
            item_is_marketplace			= "y";
            product_id					= upc;
            product_id_type				= 3;
            item_condition				= 11;
            item_note					= "";
            price						= DecimalFormat(fixPrice(1,each_cost,ace_retail,"dontFormat") * 1.15);//+ (greaterPrice * .15)
            sku							= Trim(stk_num);
            item_name					= Left(bullets.firstBullet, 80);
            item_description			= Left(bullets.periodSeparated, 4000);
            category1 					= "69200";
            image_url					= "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
            quantity					= 74;
            //Optional Amazon Marketplace Column Headers
            add_delete					= "";
            expedited_shipping			= "y";
            will_ship_internationally	= 1;
            shipping_fee				= "";
            browse_path					= "";
            storefront_feature			= "y";//see email
            boldface					= "";
            asin1						= "";
            asin2						= "";
            asin3						= "";
        </CFSCRIPT>
<!---can't have space on the left--->
<CFOUTPUT>#item_is_marketplace##d##product_id##d##product_id_type##d##item_condition##d##item_note##d##price##d##sku##d##item_name##d##item_description##d##category1##d##image_url##d##quantity##d##add_delete##d##expedited_shipping##d##will_ship_internationally##d##shipping_fee##d##browse_path##d##storefront_feature##d##boldface##d##asin1##d##asin2##d##asin3##chr(13)##chr(10)#</CFOUTPUT>
        <CFSET currentRow = currentRow + 1>    
	</CFLOOP>
</CFSAVECONTENT>



<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET writeToFileName = "C:\buyHardwareSupplies\marketing\amazon\amazom_data2Output" & batchNumber_start & "_" & batchNumber_finish & ".txt">
<CFELSE>
	<CFSET writeToFileName = "G:\inetpub\wwwroot\buyHardwareSupplies\marketing\amazon\amazom_data2_output" & batchNumber_start & "_" & batchNumber_finish & ".txt">
</CFIF>
<CFFILE ACTION="WRITE" FILE="#writeToFileName#" OUTPUT="#content#" ADDNEWLINE="yes">

end: <CFOUTPUT>#now()#</CFOUTPUT>