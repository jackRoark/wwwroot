<!--- ==========================================================================

Template:           5.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/22/2004 

Description:        the main table cell of 5.cfm

Notes:              d
                        
=========================================================================== --->
<CFIF itemNotIn_tb_detail_newDeleted NEQ "">
<BR><BR><BR>
<DIV STYLE="font-family:verdana;font-size:17px;font-weight:bold;background-color:FFFFCC;border:1px solid black;color:red;padding:5">
                                This item (SKU # <CFOUTPUT>#itemNotIn_tb_detail_newDeleted#</CFOUTPUT>) is no longer available.
                                </DIV>	<BR><DIV ALIGN="center"><A HREF="javascript:history.back(1)">back</A></DIV><BR>
</CFIF>
<CFOUTPUT query="q_detail">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="1">
    <TR>        
        <TD VALIGN="top">
            <IMG SRC="images/blank.gif" WIDTH="210" HEIGHT="1" ALT="" BORDER="0"><BR>
            <TABLE CELLPADDING="5" CELLSPACING="0" BORDER="0" ALIGN="center" WIDTH="100%" STYLE="border:1px solid cccccc">
                <TR>
                    <TD ALIGN="center" VALIGN="middle" HEIGHT="210">
                        <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"200","200")>
                        <CFIF rv_newWidthOrHeight.newHeight IS "none" OR b_itemIsAceCraftsman IS true>
                            <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>
                            <CFIF itemDiscontinued IS "no">
                                Image<BR>coming<BR>soon!
                            <CFELSE>
                                No<BR>image
                            </CFIF><BR><BR></DIV><BR>
                        <CFELSE>
                            <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#" ALT="#debuggedDescription_thisOne#" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
                        </CFIF></TD>
            	</TR>
            	<TR>
                    <TD ALIGN="center">
                        <!---if larger image exists, show link for popup, //but only if it's a jpg--->
                        <CFIF rv_newWidthOrHeight.isReduced IS true AND rv_newWidthOrHeight.newHeight NEQ "none"<!--- AND isJPG IS true--->>
                            <CFSET popupWidth = rv_newWidthOrHeight.originalWidth + 50>
                            <CFIF popupWidth GT 780>
                                <CFSET popupWidth = 780>
                            </CFIF>
                            <CFSET popupHeight = rv_newWidthOrHeight.originalHeight + 100>
                            <CFIF popupHeight GT 550>
                                <CFSET popupHeight = 550>
                            </CFIF>
                            <IMG SRC="images/icon_magnifyingGlass3.gif" ALT="" WIDTH="11" HEIGHT="11" BORDER="0" STYLE="position:relative;top:3;left:-2">
                            <!---URLEncodedFormat twice for pound sign issue--->
                            <A HREF="javascript:popWindow('largerImage.cfm?path=#thisImageVirtualPath#&title=#URLEncodedFormat(URLEncodedFormat(firstBullet))#&width=#rv_newWidthOrHeight.originalWidth#&height=#rv_newWidthOrHeight.originalHeight#','win_invoice#RandRange( 1,  999999)#','#popupWidth#','#popupHeight#','0','0','no','yes')" CLASS="viewLargerImage">view larger image</A>
                        </CFIF></TD>	
                    </TR>
                </TABLE></TD>
        <TD>
            <IMG SRC="images/blank.gif" WIDTH="10" HEIGHT="1" ALT="" BORDER="0"></TD>
		<TD VALIGN="top" STYLE="padding-right:5"><!--- 
            <SPAN CLASS="t5_subHeader">#debuggedDescription_thisOne#</SPAN><BR> --->
            <SPAN CLASS="t5_subHeader">#ReplaceList(debuggedDescription_thisOne,'Ace ,Cm , Ace, Cm','')#</SPAN><BR>
            <SPAN CLASS="header" STYLE="position:relative;top:3">#ReplaceList(firstBullet,'"Ace" ,Ace ,"Craftsman" ,Craftsman ','')#</SPAN>                                                              
            <!---regex for remainingBullets ---><!--- 
            <CFSET theRegex = "[^>]SKU[ ]+##[ ]+\b(\d{5}|\d{7})\b"> --->
            <CFSET theRegex = "(\b\d{7}\b|\b\d{5}\b)">
            <CFSET remainingBullets = REReplace(remainingBullets,theRegex,"<A HREF=http://www.buyhardwaresupplies.com/?t=5&itemNumber=\1>\1</A>","all")>
            #remainingBullets#
            <CFSET list_relatedSKUs = ""><!--- 
            <CFLOOP CONDITION= 'REFind(theRegex, remainingBullets, 1) GT 0'>
                <CFSET skuOhneLink_posLen = REFind(theRegex,  remainingBullets, 1, True)>
                <CFSET skuOhneLink = REReplace(Mid(remainingBullets, skuOhneLink_posLen.pos[1], skuOhneLink_posLen.len[1]),"[^0-9]",  "" ,  "ALL" )>
                <CFSET skuMitLink = "<A HREF=http://www.buyhardwaresupplies.com/?t=5&itemNumber=" & skuOhneLink & ">" & skuOhneLink & "</A>">
                <CFSET remainingBullets = Replace(remainingBullets,  skuOhneLink,  skuMitLink, "ALL")>
                <CFSET list_relatedSKUs = ListAppend(list_relatedSKUs,  skuOhneLink )> 
            </CFLOOP> --->
            <CFLOOP CONDITION= 'REFind(theRegex, remainingBullets, 1) GT 0'>
                <CFSET skuOhneLink_posLen = REFind(theRegex,  remainingBullets, 1, True)>
                <CFSET skuOhneLink = Mid(remainingBullets, skuOhneLink_posLen.pos[1], skuOhneLink_posLen.len[1])>
                <CFSET remainingBullets = Replace(remainingBullets, skuOhneLink, "","all")>
                <CFSET list_relatedSKUs = ListAppend(list_relatedSKUs, skuOhneLink)> 
            </CFLOOP>
            <IMG SRC="images/blank.gif" HEIGHT="5" WIDTH="1" ALT="" BORDER="0"><BR>
            
            
            <!--- price --->
            <CFSET this_priceMinUnits = fixPrice(dom_qty, each_cost, ace_retail)>
            <CFSET this_price = this_priceMinUnits.price>
            <CFIF ListContains("1002591,1017490,10289,1073931,1073956,1073964,11364,11500,11502", #Trim(stk_num)#) GT 0>
                <CFSET this_OMretail = 29.99>
            <CFELSE>
                <CFSET this_OMretail = this_priceMinUnits.OMretail>
            </CFIF>
            <CFSET this_price    = this_priceMinUnits.price>
            <CFIF Trim(stk_num) EQ "5361886">
                <CFSET this_minUnits = 2>
            <CFELSE>
                <CFSET this_minUnits = this_priceMinUnits.minUnits>
            </CFIF>
            
            <CFIF itemDiscontinued IS "no">
                <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                    <CFIF this_OMretail GT cleanFormat(this_price) AND stk_num NEQ "5495072">
                        <TR>
                        	<TD ALIGN="right" STYLE="color:969696;padding-right:4;padding-top:2">
                                Retail:</TD>
                        	<TD CLASS="t5_price" STYLE="color:##C0C0C0;text-decoration:line-through" ALIGN="right">
                                $#Trim(this_OMretail)#</TD>
                            <TD STYLE="padding-left:4;color:969696;padding-top:2">
                                <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
                                #rv_OMtext.OMtext#</TD>
                        </TR>
                    </CFIF>
                    <TR>
                    	<TD ALIGN="right" STYLE="color:666666;padding-right:4;padding-top:2">
                            Our Price:</TD>
                    	<TD CLASS="t5_price" ALIGN="right">
                            #this_price#</TD>
                        <TD STYLE="padding-left:4;color:666666;padding-top:2">
                           <CFSET rv_OMtext = buildOMtext(dom_qty, uom_text)>
                           #rv_OMtext.OMtext#</TD>
                    </TR>
                </TABLE>
            </CFIF>
            
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                <CFIF itemDiscontinued IS "no">
                    <TR>
                        <TD COLSPAN="3" STYLE="padding-top:10;padding-left:0;padding-bottom:5;color:424242">
                            <IMG SRC="images/blank.gif" HEIGHT="10" WIDTH="1" ALT="" BORDER="0"><BR>
                            <CFIF this_minUnits GT 1>
                                Minimum order: #this_minUnits# 
                            </CFIF></TD>
                    </TR>
                </CFIF>
                <CFIF itemDiscontinued IS "no">
                    <FORM name="form_5inc" action="template_checkout.cfm?step=cart" method="post" ONSUBMIT="return forceNumeric(this.qty.value,#this_minUnits#,#stk_num#)"><!--- return submitFormDrillDown5(this) --->
                        <TR>
                            <TD CLASS="t5_qty" VALIGN="top">
                                #rv_OMtext.label#:</TD>
                            <TD VALIGN="top">
                                <INPUT TYPE="text" NAME="qty" VALUE="#this_minUnits#" CLASS="t5_textBox_units" MAXLENGTH="4" xONBLUR="forceNumeric(this.value,#this_minUnits#,#stk_num#)"></TD>
                            <TD CLASS="t5_addToCart">
                                <INPUT TYPE="image" NAME="submit_addToCart" VALUE="Add to Cart" SRC="images/button_addToCart.gif" WIDTH="94" HEIGHT="21" BORDER="0"></TD>	
                        </TR>
                    
                        <INPUT TYPE="Hidden" NAME="itemID"          VALUE="#stk_num#">
                        <INPUT TYPE="Hidden" NAME="itemNumber"      VALUE="#stk_num#">
                        <INPUT TYPE="Hidden" NAME="itemDesc"        VALUE='#Left(debuggedDescription_thisOne, 50)#'>
                        <INPUT TYPE="Hidden" NAME="price"           VALUE="#Replace(this_price, "$",  "" ,  "ALL" )#">
                        <INPUT TYPE="Hidden" NAME="className"       VALUE='#Left(firstBullet, 75)#'>
                        <INPUT TYPE="Hidden" NAME="hidden_action"   VALUE="addItem">
                    </FORM>
                <CFELSE>
                        <TR>
                            <TD COLSPAN="3" STYLE="font-family:verdana;font-size:17px;font-weight:bold;background-color:FFFFCC;border:1px solid black;color:red;padding:5">
                                This item is no longer available.</TD>	
                        </TR>
                </CFIF>
                        
                    <CFIF itemDiscontinued IS "no">
                        <CFIF rv_OMtext.explantoryText NEQ "">
                                <TR>
                                    <TD CLASS="t5_explanatoryText" COLSPAN="3">
                                        (1 Unit = #rv_OMtext.OMtext#)</TD>	
                                </TR>
                        </CFIF>
                    </CFIF>
            </TABLE>            
            <IMG SRC="images/blank.gif" WIDTH="350" HEIGHT="1" ALT="" BORDER="0"><BR>
		</TD>
	</TR>
	<TR>
		<TD COLSPAN="3">
            <BR>
            <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="border:1px solid ##999999" WIDTH="1">
                <TR>
                	<TD CLASS="t5_details_headerTop" COLSPAN="4">
                        additional details</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="100" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="200" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="130" HEIGHT="1" ALT="" BORDER="0"></TD>
                	<TD CLASS="t5_details_line">
                        <IMG SRC="images/blank.gif" WIDTH="130" HEIGHT="1" ALT="" BORDER="0"></TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">manufacturer:</TD>
                	<TD CLASS="t5_details_content"><CFIF b_itemIsAceCraftsman IS false>#titleCase(ReplaceList(q_vendor.vendorname,"ACE TRADING -,ACE TRADING-,ACE TRADING",","))#<CFELSE>n/a</CFIF></TD>
                	<TD CLASS="t5_details_header">SKU ##</TD>
                	<TD CLASS="t5_details_content">#Trim(stk_num)#</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">made in:</TD>
                	<TD CLASS="t5_details_content"><!--- <CFIF Trim(titleCase(abb_cntry_name)) EQ "United States">TBA<CFELSE>#titleCase(abb_cntry_name)#</CFIF> --->#titleCase(abb_cntry_name)#</TD>
                	<TD CLASS="t5_details_header">cubic measure</TD>
                	<TD CLASS="t5_details_content"><CFIF TRIM(cubic_mea) LT .01>0.01<CFELSE>#DecimalFormat(cubic_mea)#</CFIF> ft.&sup3;</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">mfg ##</TD>
                	<TD CLASS="t5_details_content">#mfr_num#</TD>
                	<TD CLASS="t5_details_header">unit weight</TD>
                	<TD CLASS="t5_details_content">#NumberFormat(wgt,"999.9")# lbs.</TD>
                </TR>
                <TR>
                	<TD CLASS="t5_details_header">UPC code</TD>
                	<TD CLASS="t5_details_content">#upc#</TD>
                	<TD CLASS="t5_details_header">UPC code (formatted)</TD>
                	<TD CLASS="t5_details_content">#Left(upc, 1)# #Mid(upc, 2,5)# #Mid(upc, 7,5)# #Right(upc, 1)#</TD>
                </TR>
            </TABLE>            
</CFOUTPUT>
            <BR>
            <CFINCLUDE TEMPLATE="content_shippingInfo.inc">
            <BR>
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    <!--- 
                        <SPAN CLASS="t5_shipping_leadIns">Shipping is free on orders totaling $50.00 or more.</SPAN>  For 
                        orders totaling less than $50.00, a flat rate of $5.95 
                        is charged.  Shipping is via UPS&reg; Ground.  UPS&reg; 2nd 
                        Day Air and UPS&reg; Next Day Air are available upon request 
                        and for an additional charge. Please <A HREF="mailto:service@buyhardwaresupplies.com" CLASS="contentSmall">contact us</A> for the cost before placing your order.
                        <BR><BR>
                        <SPAN CLASS="t5_shipping_leadIns">Orders to Alaska and Hawaii</SPAN> can only be shipped UPS&reg; 2nd 
                        Day Air or UPS&reg; Next Day Air.  Please <A HREF="mailto:service@buyhardwaresupplies.com" CLASS="contentSmall">contact us</A> for the cost before placing your order.
                        <BR><BR>
                        UPS&reg; does not deliver to APOs or P.O. Boxes.
                        <BR><BR>
                        BuyHardwareSupplies.com only ships within the United States and only uses UPS&reg;. ---></TD>
                </TR>
            </TABLE>
            <BR>
<!---       REPLACED BELOW      
            <CFSET listOfSpecialOffers = "7064249,2100139">
            <CFIF ListFind("#listOfSpecialOffers#", "#Trim(q_detail.stk_num)#") LT 1>

                        <!---from 1.inc--->            
                        <STYLE>
                            .introItem_header{font-family:tahoma,arial;font-size:11px;font-weight:bold;color:333333;
                            padding-left:7;padding-top:1;padding-bottom:1;background-color:EEEEEE;background-image:url("images/bg_topNav_yellow.gif")}
                        </STYLE>
                        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                            <TR>
                            	<TD COLSPAN="3">
                                    <CFOUTPUT>
                                        <SPAN STYLE="font-family:verdana;font-size:13px;font-weight:bold;color:navy"><CFIF ListLen(list_relatedSKUs) GT 0>Related Products<CFELSE>Special Offers</CFIF></SPAN><BR>
                                    </CFOUTPUT>
                                    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="8" ALT="" BORDER="0"></TD>
                            </TR>
                            <TR>
                        
                                    <CFQUERY NAME="q_homeIntroItems" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                                        SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost, comdtygrp_num
                                        FROM tb_detail
                                        WHERE stk_num IN <CFIF ListLen(list_relatedSKUs) GT 0>(#list_relatedSKUs#)<CFELSE>(#listOfSpecialOffers#)</CFIF>
                                    </CFQUERY>
                                    
                                    <CFOUTPUT QUERY="q_homeIntroItems">
                                        <CFSET i = CurrentRow>
                                        <CFQUERY NAME="q_parentGroups" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                                            SELECT *
                                            FROM tb_commGrp
                                            WHERE commGrp_id = '#q_homeIntroItems.comdtygrp_num#'
                                        </CFQUERY>
                                         
                                        <CFSET thisParentGroupDesc = Trim(TitleCase(q_parentGroups.commGrp_desc))>
                                        <CFSET thisParentGroupLink = "hardware_supplies.cfm?t=2&commGrp_id=" & q_parentGroups.commGrp_id>
                                        <CFINCLUDE TEMPLATE="introItem.inc">
                                    
                                    
                                        <CFIF NOT CurrentRow Mod 2>
                                           </TR>
                                           <TR>
                                        </CFIF>
                                    
                                    </CFOUTPUT>
                                    
                            <TR>
                            	<TD COLSPAN="3"></TD>
                            </TR>
                        </TABLE>
            </CFIF> --->
            
            
            <CFIF ListLen(list_relatedSKUs) GT 0>
                <CFQUERY NAME="q_homeIntroItems" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                    SELECT stk_num, itm_graph_num, description, ace_retail, dom_qty, uom_text, each_cost, comdtygrp_num
                    FROM tb_detail
                    WHERE stk_num IN (#list_relatedSKUs#)
                </CFQUERY>
                <CFIF q_homeIntroItems.RecordCount GT 0>
                    <!---from 1.inc--->            
                    <STYLE>
                        .introItem_header{font-family:tahoma,arial;font-size:11px;font-weight:bold;color:333333;
                        padding-left:7;padding-top:1;padding-bottom:1;background-color:EEEEEE;background-image:url("images/bg_topNav_yellow.gif")}
                    </STYLE>
                    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
                        <TR>
                            <TD COLSPAN="3">
                                <CFOUTPUT>
                                    <SPAN STYLE="font-family:verdana;font-size:13px;font-weight:bold;color:navy">Related Products</SPAN><BR>
                                </CFOUTPUT>
                                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="8" ALT="" BORDER="0"></TD>
                        </TR>
                        <TR>                                
                                <CFOUTPUT QUERY="q_homeIntroItems">
                                    <CFSET i = CurrentRow>
                                    <CFQUERY NAME="q_parentGroups" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#application.cacheQueries#">
                                        SELECT *
                                        FROM tb_commGrp
                                        WHERE commGrp_id = '#q_homeIntroItems.comdtygrp_num#'
                                    </CFQUERY>
                                     
                                    <CFSET thisParentGroupDesc = Trim(TitleCase(q_parentGroups.commGrp_desc))>
                                    <CFSET thisParentGroupLink = "hardware_supplies.cfm?t=2&commGrp_id=" & q_parentGroups.commGrp_id>
                                    <CFINCLUDE TEMPLATE="introItem.inc">
                                
                                
                                    <CFIF NOT CurrentRow Mod 2>
                                       </TR>
                                       <TR>
                                    </CFIF>
                                
                                </CFOUTPUT>
                                
                        <TR>
                            <TD COLSPAN="3"></TD>
                        </TR>
                    </TABLE>
                </CFIF>
            </CFIF>
            
            
            
            
            
            
            
            
            
            
            
            
            
            <!--- </TD>
	</TR>
	<TR>
		<TD COLSPAN="3"><!---
            <BR>
            <TABLE>
                <TR>
                	<TD><CFOUTPUT>#previousItemNumber#</CFOUTPUT>
                        <CFSET thisPreviousImage = function_makeThumbnailDimensions(previousItemNumber,"75","100")>
                        <CFIF thisPreviousImage.newHeight IS "none">none<!---
                            <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR>coming<BR>soon!<BR><BR>---><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
                            <CFELSE>
                            <DIV STYLE="background-color:black;width:#thisPreviousImage.newWidth#;height:#thisPreviousImage.newHeight#" ALIGN="center"><IMG SRC="#thisPreviousImage.virtualPath#" ALT="" BORDER="0" WIDTH="#thisPreviousImage.newWidth#" HEIGHT="#thisPreviousImage.newHeight#"></DIV>
                        </CFIF></TD>
                	<TD></TD>
                	<TD></TD>
                </TR>
            </TABLE>---></TD>
	</TR>
</TABLE> --->