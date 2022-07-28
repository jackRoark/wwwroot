<!--- ==========================================================================

Template:           admin_xmlBuild_Inventory.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               9/3/2007   

Description:        use for after adding new product (and zero-ing as well?)
                    Step 3 of 4 for update amz
                    (Product, Price, Inventory, ProductImage)


Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFPARAM NAME="writeFile" DEFAULT="true">

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#"><!--- 
    SELECT CAST(ace_retail AS money) AS "ace_retail",
    	CAST(each_cost AS money) AS "each_cost", 
    	CAST(wgt AS real) AS "wgt",
    	stk_num, upc, itm_graph_num, vendor_no, mfr_num, comdtygrp_num, merch_cls_code, prod_grp_cod, dom_qty, uom_text, abb_cntry_name
    
    FROM tb_detail
    WHERE CAST(ace_retail AS money) - CAST(each_cost AS money) > 8.5 --->
    SELECT *
    FROM tb_detail<!--- 
    WHERE stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_mixedNumbers                    
                            )<!--- 
    AND stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_sellerCentral_failedProductCfm                    
                            ) --->
                            
<!--- ****TEMP**** --->    
AND stk_num = 6138952
OR stk_num = 30199
<!--- ****TEMP**** --->      --->


    ORDER BY stk_num<!--- 
        SELECT sku AS stk_num
            FROM tb_sellerCentral_live --->
</CFQUERY>

<CFIF q_allInventory.RecordCount EQ 0>
    <BR><B STYLE="color:red">Nothing was written. (q_allInventory.RecordCount EQ <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT>)
<CFELSE>

<CFPARAM NAME="start" DEFAULT="1">
<CFPARAM NAME="finish" DEFAULT="1000">
<CFSET adder = finish - 1>
<CFSET records = "#q_allInventory.RecordCount#">
<CFSET maxLoop = Ceiling(records / 1000)>
<CFLOOP INDEX="i" FROM="1" TO="#maxLoop#">
    <CFSET jobName = start & "_" & finish>
    <CFXML VARIABLE="xml_thisXMLvariable">
        <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
            <Header>
                <DocumentVersion>1.01</DocumentVersion>
                <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
            </Header>
            <MessageType>Inventory</MessageType>
            <CFLOOP QUERY="q_allInventory" STARTROW="#start#" ENDROW="#finish#">
                <CFOUTPUT>            
                    <Message>
                        <MessageID>#CurrentRow#</MessageID>
                        <OperationType>Update</OperationType>
                        <Inventory>
                            <SKU>#Trim(stk_num)#</SKU>
                            <Quantity>702</Quantity>
                            <!--- 602 is 1/28, after min unit --->
                            <!--- 700 is 7/2/2009, after fixing price in comments and reactivating 
                                    and omitting mixed 
                                    and omitting skus that failed product cfm    --->
                        </Inventory>
                    </Message>
                </CFOUTPUT>
            </CFLOOP>
        </AmazonEnvelope>
    </CFXML>
    <CFSET records = "#q_allInventory.RecordCount#">
    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records>
    <CFSET fileName = "Inventory_" & fileNameSuffix & ".xml">
    <CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\"><!--- checkItFirst\ --->
    <CFSET fullPath = path & fileName>
    <CFSET string_thisString = ToString(xml_thisXMLvariable)>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing.
    
    <CFSET start = finish + 1>
    <CFSET finish = start + adder>
</CFLOOP>
</CFIF>