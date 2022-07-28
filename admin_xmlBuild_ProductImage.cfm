<!--- ==========================================================================

Template:           admin_xmlBuild_ProductImage.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/19/2008    

Description:        Step 4 of 4 for update amz
                    (Product, Price, Inventory, ProductImage)


Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">
<CFINCLUDE TEMPLATE="udf_getImageSize2.inc">
<CFPARAM NAME="writeFile" DEFAULT="true">

<CFQUERY NAME="q_allInventory" DATASOURCE="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    
<!--- ****TEMP**** --->    

WHERE stk_num = 63026<!--- 
OR stk_num = 30199 --->
<!--- ****TEMP**** --->      

    ORDER BY stk_num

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
            <MessageType>ProductImage</MessageType>
            <CFLOOP QUERY="q_allInventory" STARTROW="#start#" ENDROW="#finish#"><!--- "finish" is larger than it needs at the last loop but that's fine --->
                <CFOUTPUT>            
                    <Message>
                        <MessageID>#CurrentRow#</MessageID>
                        <OperationType>Update</OperationType>
                        <ProductImage>
                            <SKU>#Trim(stk_num)#</SKU>
                            <ImageType>Main</ImageType>
                            <CFSCRIPT>
                                rv_newWidthOrHeight = function_makeThumbnailDimensions(stk_num,itm_graph_num,"froogleFeed");
                                image_link          = "http://www.buyhardwaresupplies.com/" & rv_newWidthOrHeight.virtualPath;
                            </CFSCRIPT>
                            <ImageLocation>#image_link#</ImageLocation>
                        </ProductImage>
                    </Message>
                </CFOUTPUT>
            </CFLOOP>
        </AmazonEnvelope>
    </CFXML>
    <CFSET fileNameSuffix = DateFormat(Now(),"yymmdd") & "_" & TimeFormat(Now(), "hhmmss") & "_" & jobName & "_" & records & "cuizinart">
    <CFSET fileName = "ProductImage_" & fileNameSuffix & ".xml">
    <CFSET path = "E:\sites\buyHardwareSupplies\amazon\amtu\DocumentTransport\production\outgoing\"><!--- checkItFirst\ --->
    <CFSET fullPath = path & fileName>
    <CFSET string_thisString = ToString(xml_thisXMLvariable)>
    <CFFILE ACTION="WRITE" FILE="#fullPath#" OUTPUT="#string_thisString#">
    <BR><B STYLE="color:green"><CFOUTPUT>#fileName#</CFOUTPUT></B> was written and moved to outgoing.
    
    <CFSET start = finish + 1>
    <CFSET finish = start + adder>
</CFLOOP>
</CFIF>