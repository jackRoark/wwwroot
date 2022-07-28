<!--- ==========================================================================

Template:           admin_xmlBuild_Price.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               4/20/2008    

Description:        Step 3 of 4 for update amz
                    (Product, Price, Inventory, ProductImage)

Notes:              from admin_xmlBuild_Product.cfm  
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="udf_fixPrice.inc">
<CFSET cacheDays = "#CreateTimeSpan(1, 0, 0, 0)#">
<CFPARAM NAME="writeFile" DEFAULT="true">

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail<!--- 
WHERE stk_num NOT IN (
                        SELECT vc_sku
                        FROM tb_mixedNumbers                    
                        )
<!--- ****TEMP**** --->    
AND stk_num = 6138952
OR stk_num = 30199
<!--- ****TEMP**** --->      --->                 
ORDER BY stk_num<!--- 
    WHERE stk_num NOT IN
                    (
                    SELECT sku
                    FROM tb_sellerCentral_live
                    ) --->
</CFQUERY>

<CFIF q_allInventory.RecordCount EQ 0>
    <BR><B STYLE="color:red">Nothing was written. (q_allInventory.RecordCount EQ <CFOUTPUT>#q_allInventory.RecordCount#</CFOUTPUT>)
<CFELSE>

<!--- need to make this a function of the recordcount returned in the query --->
<!--- <CFPARAM NAME="start" DEFAULT="1">
<CFPARAM NAME="finish" DEFAULT="1000">
<CFSET adder = finish - 1>
<CFSET records = "#q_allInventory.RecordCount#">
<CFSET maxLoop = Ceiling(records / 1000)> --->
    <CFSET start = 1>
    <CFSET records = "#q_allInventory.RecordCount#">
    <CFSET howManyPerFile = 1000>
    <CFSET maxLoop = Ceiling((records - start + 1) / howManyPerFile)>
    <CFSET finish = start + howManyPerFile>
    <CFSET adder = finish - 1>
<CFLOOP INDEX="i" FROM="1" TO="#maxLoop#">
    <CFSET jobName = start & "_" & finish>
    <CFXML VARIABLE="xml_thisXMLvariable">
        <AmazonEnvelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="amzn-envelope.xsd">
            <Header>
                <DocumentVersion>1.01</DocumentVersion>
                <MerchantIdentifier>M_BUYHARDWAR_462403</MerchantIdentifier>
            </Header>
            <MessageType>Price</MessageType>
            <CFLOOP QUERY="q_allInventory" STARTROW="#start#" ENDROW="#finish#">
                <CFSCRIPT>
                    this_priceMinUnits  = fixPrice(dom_qty, each_cost, ace_retail, "dontFormat", "amz");
                    this_   price          = this_priceMinUnits.price;
                    this_OMretail       = this_priceMinUnits.OMretail;
                    this_minUnits       = this_priceMinUnits.minUnits;
                    this_priceForMin    = cleanFormat(this_price    * this_minUnits);
                    this_OMretailForMin = cleanFormat(this_OMretail * this_minUnits);
                    if(this_priceForMin GT this_OMretailForMin){
                        this_OMretailForMin = this_priceForMin;
                    }
                </CFSCRIPT><!--- 
                <CFIF start EQ 304>
                    <CFABORT SHOWERROR="#this_price# #this_OMretail#;#this_priceForMin#,#this_OMretailForMin# ">
                </CFIF> --->
                <CFOUTPUT>
                    <Message>
                        <MessageID>#q_allInventory.CurrentRow#</MessageID>
                        <Price>
                            <SKU>#Trim(stk_num)#</SKU>
                            <StandardPrice currency="USD">#Trim(this_OMretailForMin)#</StandardPrice>
                            <Sale>
                                <!--- make dynamic eventually --->
                                <StartDate>2009-11-22T00:00:01-08:00</StartDate>
                                  <EndDate>2010-10-23T00:00:01-08:00</EndDate>
                                <SalePrice currency="USD">#Trim(this_priceForMin)#</SalePrice>
                            </Sale>
                        </Price>
                    </Message>
                </CFOUTPUT>
            </CFLOOP>
        </AmazonEnvelope>
    </CFXML>
    <CFSET records = "#q_allInventory.RecordCount#">
    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records><!--- 
    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & q_tbDetail.RecordCount> --->
    <CFSET fileName = "Price_" & fileNameSuffix & ".xml">
    <CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\">
    <CFSET fullPath = path & fileName>
    <CFSET string_thisString = ToString(xml_thisXMLvariable)>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing.
    
    <CFSET start = finish + 1>
    <CFSET finish = start + adder>
</CFLOOP>
</CFIF>
  