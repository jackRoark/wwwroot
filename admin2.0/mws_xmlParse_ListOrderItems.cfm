<!--- ==========================================================================

  Template:     mws_xmlParse_ListOrderItems.cfm
    Author:     Tony Bilbao (tony@tonybilbao.com) 
   Project:     amz 2.0
      Date:     1/18/17 12:02P Wednesday

Description:    parse xml file retrieved by mws_xmlGet_ListOrderItems.cfm and 
                insert/update dB
                
      Notes:    

                    
=========================================================================== --->    
<STYLE>
    BODY{font-family: verdana;font-size: 13px}B{}
    TABLE{border-collapse: collapse;}
    TD   {padding:2;font-family:tahoma;font-size:11px;border:1px solid gray;white-space: nowrap;}
</STYLE>
<CFSET thePath = "Z:\xmlReceived\">
<CFSET thisXMLFileName = "two.xml">
<CFSET thisXMLFileFullPath = thePath & thisXMLFileName>

<CFFILE ACTION="READ" FILE="#thisXMLFileFullPath#" VARIABLE="thisXMLfile">

<CFSET thisXMLfile_parsed = XmlParse(thisXMLfile)>
<CFSET thisRoot       = thisXMLfile_parsed.ListOrderItemsResponse.ListOrderItemsResult.OrderItems>
<CFSET thisRootResult = thisXMLfile_parsed.ListOrderItemsResponse.ListOrderItemsResult>
<CFSET numberOfOrderItems = ArrayLen(thisRoot.OrderItem)>
<CFOUTPUT>## of orders in #thisXMLFileName#: #numberOfOrderItems#<BR></CFOUTPUT>
<CFSCRIPT>
    if(StructKeyExists(thisRootResult,"NextToken")){NextToken     = thisRootResult.NextToken    ;}else{NextToken = "noNextToken";}
    /*required*/                                    AmazonOrderId = thisRootResult.AmazonOrderId.xmlText;
</CFSCRIPT>
<CFOUTPUT><B>
        NextToken:::#NextToken#    <BR>
    AmazonOrderId:::#AmazonOrderId#<BR></B>
</CFOUTPUT><!--- 
<CFDUMP VAR="#thisXMLfile_parsed#"></CFDUMP> --->

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">
    <TR>
        <TD>AmazonOrderId</TD>
        <TD>SellerSKU</TD>                       
        <TD>ASIN</TD>         
        <TD>OrderItemId</TD>                       
        <TD>QuantityOrdered</TD>         
        <TD>Title</TD>                       
        <TD>QuantityShipped</TD>         
        <TD>CurrencyCode</TD>                       
        <TD>ItemPrice</TD>         
        <TD>PriceDesignation</TD>                       
        <TD>ItemTax</TD>         
        <TD>ShippingPrice</TD>                       
        <TD>ShippingDiscount</TD>         
        <TD>ShippingTax</TD>                       
        <TD>PromotionDiscount</TD>         
        <TD>PromotionIds</TD>                       
        <TD>ConditionId</TD>         
        <TD>ConditionSubtypeId</TD>                       
        <TD>ConditionNote</TD>
    </TR>
    <CFLOOP FROM="1" TO="#numberOfOrderItems#" INDEX="i">
        <CFSCRIPT>
            /*required*/                                                 thisAmazonOrderId      = thisRootResult.AmazonOrderId.xmlText                                       ;
            if(StructKeyExists(thisRoot.OrderItem[i],"SellerSKU"      )){thisSellerSKU          = thisRoot.OrderItem[i].SellerSKU.xmlText         ;}else{thisSellerSKU          = "";}
            if(StructKeyExists(thisRoot.OrderItem[i],"ASIN"           )){thisASIN               = thisRoot.OrderItem[i].ASIN.xmlText              ;}else{thisASIN               = "";}
            /*required*/                                                 thisOrderItemId        = thisRoot.OrderItem[i].OrderItemId.xmlText                                         ;
            /*required*/                                                 thisQuantityOrdered    = thisRoot.OrderItem[i].QuantityOrdered.xmlText                                     ;
            if(StructKeyExists(thisRoot.OrderItem[i],"Title"          )){thisTitle              = thisRoot.OrderItem[i].Title.xmlText             ;}else{thisTitle              = "";} 
            if(StructKeyExists(thisRoot.OrderItem[i],"QuantityShipped")){thisQuantityShipped    = thisRoot.OrderItem[i].QuantityShipped.xmlText   ;}else{thisQuantityShipped    = "";} 
            if(StructKeyExists(thisRoot.OrderItem[i],"CurrencyCode"   )){thisCurrencyCode       = thisRoot.OrderItem[i].CurrencyCode.xmlText      ;}else{thisCurrencyCode       = "";} 

            if(StructKeyExists(thisRoot.OrderItem[i],"ItemPrice")){
                if(StructKeyExists(thisRoot.OrderItem[i].ItemPrice, "Amount"        )){thisItemPrice         = thisRoot.OrderItem[i].ItemPrice.Amount.xmlText        ;}else{thisItemPrice         = 0 ;} 
                if(StructKeyExists(thisRoot.OrderItem[i].ItemPrice, "CurrencyCode"  )){thisCurrencyCode      = thisRoot.OrderItem[i].ItemPrice.CurrencyCode.xmlText  ;}else{thisCurrencyCode      = "";} 
            }else{
                thisAmount       = 0;
                thisCurrencyCode = "";
            }

            if(StructKeyExists(thisRoot.OrderItem[i],"PriceDesignation"             )){thisPriceDesignation  = thisRoot.OrderItem[i].PriceDesignation.xmlText        ;}else{thisPriceDesignation  = "";} 

            if(StructKeyExists(thisRoot.OrderItem[i],"ItemTax")){
                if(StructKeyExists(thisRoot.OrderItem[i].ItemTax, "Amount"          )){thisItemTax           = thisRoot.OrderItem[i].ItemTax.Amount.xmlText          ;}else{thisItemTax           = 0 ;} 
            }else{
                thisItemTax = 0;
            }

            if(StructKeyExists(thisRoot.OrderItem[i],"ShippingPrice")){
                if(StructKeyExists(thisRoot.OrderItem[i].ShippingPrice, "Amount"    )){thisShippingPrice     = thisRoot.OrderItem[i].ShippingPrice.Amount.xmlText    ;}else{thisShippingPrice     = 0 ;} 
            }else{
                thisShippingPrice = 0;
            }

            if(StructKeyExists(thisRoot.OrderItem[i],"ShippingDiscount")){
                if(StructKeyExists(thisRoot.OrderItem[i].ShippingDiscount, "Amount" )){thisShippingDiscount  = thisRoot.OrderItem[i].ShippingDiscount.Amount.xmlText ;}else{thisShippingDiscount  = 0 ;} 
            }else{
                thisShippingDiscount = 0;
            }

            if(StructKeyExists(thisRoot.OrderItem[i],"ShippingTax")){
                if(StructKeyExists(thisRoot.OrderItem[i].ShippingTax, "Amount"      )){thisShippingTax       = thisRoot.OrderItem[i].ShippingTax.Amount.xmlText      ;}else{thisShippingTax       = 0 ;} 
            }else{
                thisShippingTax = 0;
            }

            if(StructKeyExists(thisRoot.OrderItem[i],"PromotionDiscount")){
                if(StructKeyExists(thisRoot.OrderItem[i].PromotionDiscount, "Amount")){thisPromotionDiscount = thisRoot.OrderItem[i].PromotionDiscount.Amount.xmlText;}else{thisPromotionDiscount = 0 ;} 
            }else{
                thisPromotionDiscount = 0;
            }

            if(StructKeyExists(thisRoot.OrderItem[i],"PromotionIds"      )){thisPromotionIds       = thisRoot.OrderItem[i].PromotionIds.xmlText      ;}else{thisPromotionIds       = "";} 
            if(StructKeyExists(thisRoot.OrderItem[i],"ConditionId"       )){thisConditionId        = thisRoot.OrderItem[i].ConditionId.xmlText       ;}else{thisConditionId        = "";} 
            if(StructKeyExists(thisRoot.OrderItem[i],"ConditionSubtypeId")){thisConditionSubtypeId = thisRoot.OrderItem[i].ConditionSubtypeId.xmlText;}else{thisConditionSubtypeId = "";} 
            if(StructKeyExists(thisRoot.OrderItem[i],"ConditionNote"     )){thisConditionNote      = thisRoot.OrderItem[i].ConditionNote.xmlText     ;}else{thisConditionNote      = "";} 
        </CFSCRIPT>    
           <CFQUERY NAME="q_checkIfORDERiTEMexists" DATASOURCE="#application.bhsOrderInfo1#">
                SELECT TOP 1 pk_orderItem
                FROM tb_mwsOrderItems
                WHERE ch_OrderItemId = '#thisOrderItemId#'
            </CFQUERY>
            <CFIF q_checkIfORDERiTEMexists.RecordCount EQ 0>
                <CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
                    INSERT INTO tb_mwsOrderItems(
                        ch_AmazonOrderId,
                        vc_SellerSKU,
                        ch_ASIN,
                        ch_OrderItemId,
                        in_QuantityOrdered,
                        vc_Title,
                        in_QuantityShipped,
                        ch_CurrencyCode,
                        sm_ItemPrice,
                        vc_PriceDesignation,
                        sm_ItemTax,
                        sm_ShippingPrice,
                        sm_ShippingDiscount,
                        sm_ShippingTax,
                        sm_PromotionDiscount,
                        vc_PromotionIds,
                        vc_ConditionId,
                        vc_ConditionSubtypeId,
                        vc_ConditionNote     
                    )
                    VALUES (
                        '#thisAmazonOrderId#',
                        '#thisSellerSKU#',
                        '#thisASIN#',
                        '#thisOrderItemId#',
                         #thisQuantityOrdered#,
                        '#thisTitle#',
                         #thisQuantityShipped#,
                        '#thisCurrencyCode#',
                         #thisItemPrice#,
                        '#thisPriceDesignation#',
                         #thisItemTax#,
                         #thisShippingPrice#,
                         #thisShippingDiscount#,
                         #thisShippingTax#,
                         #thisPromotionDiscount#,
                        '#thisPromotionIds#',
                        '#thisConditionId#',
                        '#thisConditionSubtypeId#',
                        '#thisConditionNote#'
                    )
                </CFQUERY>
            <CFELSE><!--- line items don't get udpated
            <CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
                UPDATE tb_mwsOrderItems
                SET                                       
                    ch_AmazonOrderId      ='#thisAmazonOrderId#',
                    vc_SellerSKU          ='#thisSellerSKU#',
                    ch_ASIN               ='#thisASIN#',
                    ch_OrderItemId        ='#thisOrderItemId#',
                    in_QuantityOrdered    = #thisQuantityOrdered#,
                    vc_Title              ='#thisTitle#',
                    in_QuantityShipped    = #thisQuantityShipped#,
                    ch_CurrencyCode       ='#thisCurrencyCode#',
                    sm_ItemPrice          = #thisItemPrice#,
                    vc_PriceDesignation   ='#thisPriceDesignation#',
                    sm_ItemTax            = #thisItemTax#,
                    sm_ShippingPrice      = #thisShippingPrice#,
                    sm_ShippingDiscount   = #thisShippingDiscount#,
                    sm_ShippingTax        = #thisShippingTax#,
                    sm_PromotionDiscount  = #thisPromotionDiscount#,
                    vc_PromotionIds       ='#thisPromotionIds#',
                    vc_ConditionId        ='#thisConditionId#',
                    vc_ConditionSubtypeId ='#thisConditionSubtypeId#',
                    vc_ConditionNote      ='#thisConditionNote#'
                WHERE pk_order = #q_checkIfORDERiTEMexists.pk_orderItem#
            </CFQUERY> --->
                <TR STYLE="color:purple">
            </CFIF>            
            <CFOUTPUT>
                <TD>#thisAmazonOrderId#</TD>
                <TD>#thisSellerSKU#</TD>
                <TD>#thisASIN#</TD>
                <TD>#thisOrderItemId#</TD>
                <TD>#thisQuantityOrdered#</TD>
                <TD>#thisTitle#</TD>
                <TD>#thisQuantityShipped#</TD>
                <TD>#thisCurrencyCode#</TD>
                <TD>#thisItemPrice#</TD>
                <TD>#thisPriceDesignation#</TD>
                <TD>#thisItemTax#</TD>
                <TD>#thisShippingPrice#</TD>
                <TD>#thisShippingDiscount#</TD>
                <TD>#thisShippingTax#</TD>
                <TD>#thisPromotionDiscount#</TD>
                <TD>#thisPromotionIds#</TD>
                <TD>#thisConditionId#</TD>
                <TD>#thisConditionSubtypeId#</TD>
                <TD>#thisConditionNote#</TD>
            </CFOUTPUT></TR>
    </CFLOOP>  
</TABLE>