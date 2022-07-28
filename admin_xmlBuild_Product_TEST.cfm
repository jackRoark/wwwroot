<!--- ==========================================================================

Template:           admin_xmlBuild_Product.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/11/2007   

Description:        Step 1 of 4 for update amz
                    (Product, Price, Inventory, ProductImage)

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFINCLUDE TEMPLATE="udf_bullets_amz.inc">
<CFINCLUDE TEMPLATE="udf_titleCase.inc">
<CFINCLUDE TEMPLATE="udf_buildOMtext.inc">
<CFINCLUDE TEMPLATE="udf_amzSearchTerms.inc">
<CFINCLUDE TEMPLATE="udf_description.inc">
<CFSET cacheDays = "#CreateTimeSpan(1, 0, 0, 0)#">
<CFPARAM NAME="writeFile" DEFAULT="true">
<CFPARAM NAME="uPDATEoRpARTIALuPDATE" DEFAULT="Update"><!--- 
<CFPARAM NAME="jobName" DEFAULT="500">
<CFPARAM NAME="start" DEFAULT="5011">
<CFPARAM NAME="finish" DEFAULT="500"> --->


<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#">
<!--- 
SELECT CAST(ace_retail AS money) AS "ace_retail",
	CAST(each_cost AS money) AS "each_cost", 
	CAST(wgt AS real) AS "wgt",
	stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, prod_grp_cod, dom_qty, uom_text, abb_cntry_name

FROM tb_detail
WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 8.5 ---><!--- 
--AND (uom_text = 'EA' OR uom_text = '') 
--AND CAST(wgt AS real) < 65    --->
<!--- AND     stk_num NOT IN (
    SELECT stk_num <!--- --work around  --->
    FROM tb_detail
    WHERE stk_num  IN ( 
        SELECT sku
        FROM tb_sellerCentral_live
    )
) --->

SELECT *
FROM tb_detail<!--- if you're going to update a single item then replace 61 with 1 in the loop
WHERE stk_num = 6029706 --->

ORDER BY stk_num
</CFQUERY>

<CFIF q_allInventory.RecordCount EQ 0>
    <BR><B STYLE="color:red">Nothing was written. (q_allInventory.RecordCount EQ <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT>)
<CFELSE>

<CFSET start = 59500><!--- still missing 30106-39999 --->
<CFSET records = "#q_allInventory.RecordCount#">
<CFSET howManyPerFile = 1000>
<CFSET maxLoop = Ceiling((records - start) / howManyPerFile)>
<CFSET finish = start + howManyPerFile>
<CFSET adder = finish - 1>
<!--- 
<CFTRY> --->
<CFLOOP INDEX="i" FROM="1" TO="#maxLoop#">
    <CFSET jobName = start & "_" & finish><!--- 
    <CFSET jobName = "_polyProTEch"> --->

    <CFXML VARIABLE="xml_thisXMLvariable">
        <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
            <Header>
                <DocumentVersion>1.01</DocumentVersion>
                <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
            </Header>
            <MessageType>Product</MessageType>
                <CFLOOP QUERY="q_allInventory" STARTROW="#start#" ENDROW="#finish#">
                    <!---vendor--->
                    <CFQUERY name="q_vendor" datasource="#application.bhs_inventory1#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
                        SELECT vendorName
                        FROM tb_vendorNumNam
                        WHERE vendorNumber = #q_allInventory.vendor_no#
                    </CFQUERY><!--- 
                    <CFQUERY name="q_itemType" datasource="#application.bhs_inventory1_AMZ#" CACHEDWITHIN="#cacheDays#" MAXROWS="1">
                        SELECT vc_template, vc_itemType
                        FROM tb_merchCls_AMZ
                        WHERE merchCls_id = #q_allInventory.merch_cls_code#
                    </CFQUERY> --->
                    <CFSET bullets          = getBullets(stk_num)>
                    <CFSET this_searchTerms = makeSearchTerms(bullets.periodSeparated)>
                    <CFSET rv_OMtext        = buildOMtext(dom_qty, uom_text)>
                    <CFIF rv_OMtext.omText EQ "each">
                        <CFSET omText_title = "">
                    <CFELSE>
                        <CFSET omText_title = rv_OMtext.omText & ": ">
                    </CFIF> 
                    <CFSET finalPrice       = fixPrice(dom_qty,each_cost,ace_retail,"dontFormat")><!--- 
                    <CFSET omText_fixed     = IIf(rv_OMtext.omText NEQ "each",  DE("" & #Replace(rv_OMtext.OMtext,  "##",  "lb" ,  "ALL")# & ""),  DE(""))> --->
                    <CFSET country          = Trim(titleCase(abb_cntry_name))>
                    <CFSCRIPT>
                        SKU                 = Trim(stk_num);
                        //why the FUCK am I encoding, decoding, and then formatting? --see 
                        Title               = XMLFormat(Left(Replace(omText_title & bullets.firstBullet,'"',  '' ,  'all' ) & " (" & Trim(mfr_num) & ") ", 500));
                        //Brand               = if{what's in quotes of bullet one}else{Trim(titleCase(q_vendor.vendorname));}
                        Brand               = XMLFormat(Trim(titleCase(q_vendor.vendorname)));
                        Description2        = XMLFormat("Sold as " & rv_OMtext.omText & ". " & Replace(Left(bullets.periodSeparated & " Manufacturer number: " & Trim(mfr_num) & ". Buy Hardware Supplies SKU ##: " & Trim(stk_num) & ". Country of origin: " & country & ". Distributed by " & Trim(titleCase(q_vendor.vendorname)) & ".", 2000),"..",  "." ,  "ALL" ));

                    </CFSCRIPT>
                    <CFOUTPUT>
                        <Message>
                            <MessageID>#q_allInventory.CurrentRow#</MessageID>
                            <OperationType>#uPDATEoRpARTIALuPDATE#</OperationType>
                            <Product>
                                <SKU>#SKU#</SKU>   
                                <DescriptionData>
                                    <Title>#Title#</Title><!--- 
                                    <Brand>what's in qutoes, else, mfg name</Brand> --->
                                    <CFIF Len(Brand) GT 0><Brand>#Brand#</Brand></CFIF> 
                                    <Description>#Description2#</Description>
                                </DescriptionData>
                            </Product>
                        </Message>
                    </CFOUTPUT>
                </CFLOOP>
        </AmazonEnvelope>
    </CFXML>
    <CFSET records = "#q_allInventory.RecordCount#">
    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records><!--- 
    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & q_tbDetail.RecordCount> --->
    <CFSET fileName = "Product_" & fileNameSuffix & ".xml">
    <CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\checkItFirst\">
    <CFSET fullPath = path & fileName>
    <CFSET string_thisString = ToString(xml_thisXMLvariable)>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing.
    
    <CFSET start = finish + 1>
    <CFSET finish = start + adder>
</CFLOOP>


</CFIF>
  
