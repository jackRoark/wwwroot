<!--- ==========================================================================

Template:           bizrate_data1.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/4/2004 

Description:        

Notes:              copied from amazon_data1.cfm 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFINCLUDE TEMPLATE="udf_bullets.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
	
<CFQUERY NAME="q_yahoo" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM temp2
</CFQUERY>

<!---delimiter--->
<CFSET d = "	">
        
<CFSAVECONTENT variable="content"><CFOUTPUT>Category#d#Manufacturer#d#Title#d#Description#d#Link#d#Image#d#SKU#d#Quantity on Hand#d#Condition#d#Shipping Weight#d#Shipping Cost#d#Bid#d#Promo Text#d#Other#d#Price#chr(13)##chr(10)#</CFOUTPUT>
	<CFLOOP QUERY="q_yahoo">   
    <!---skip items with no images--->
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(itm_graph_num)>
	    <CFIF (rv_newWidthOrHeight.newHeight NEQ "none") AND (rv_newWidthOrHeight.type EQ "jpg")>
		
		    <!---vendor--->
		    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(300, 0, 0, 0)#" MAXROWS="1">
		        SELECT vendorName
		        FROM tb_vendorNumNam
		        WHERE vendorNumber = '#q_yahoo.vendor_no#'
		    </CFQUERY>
		    
			<CFSET bullets = getBullets(stk_num)>
	
		    <CFSCRIPT>								
				Category			= "25000300";			
				Manufacturer		= Trim(titleCase(q_vendor.vendorname));
				Title				= Replace(Left(bullets.firstBullet, 100), "(", "--", "all" );
				Title				= Replace(Title, ")", "--", "all" );
				Description			= Replace(bullets.periodSeparated  , "(", "--", "all" );
				Description			= Replace(Description, ")", "--", "all" );
				Link				= "http://www.buyhardwaresupplies.com/hardware_supplies.cfm?t=5&m=b1&itemNumber=" & Trim(stk_num);
				Image				= "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
				SKU					= upc;
				Quantity_on_Hand	= "In Stock";
				Condition			= "New";
				Shipping_Weight		= NumberFormat(wgt, "0.0");
				Shipping_Cost		= 0.00;
				Bid					= "";
				Promo_Text			= "";
				Other				= "";
				Price				= fixPrice(1,each_cost,ace_retail,"dontFormat");
		    </CFSCRIPT>
<!---can't have space on the left--->
<CFOUTPUT>#Category##d##Manufacturer##d##Title##d##Description##d##Link##d##Image##d##SKU##d##Quantity_on_Hand##d##Condition##d##Shipping_Weight##d##Shipping_Cost##d##Bid##d##Promo_Text##d##Other##d##Price##chr(13)##chr(10)#</CFOUTPUT>
		</CFIF>
	</CFLOOP>
</CFSAVECONTENT>

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
	<CFFILE ACTION="WRITE" FILE="C:\buyHardwareSupplies\marketing\bizrate\bizrate_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">
<CFELSE>
	<CFFILE ACTION="WRITE" FILE="G:\inetpub\wwwroot\buyHardwareSupplies\marketing\bizrate\bizrate_data1_output.txt" OUTPUT="#content#" ADDNEWLINE="yes">
</CFIF>