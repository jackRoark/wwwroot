<!--- ==========================================================================

Template:           admin_EBAYinventory_generateEndFeed.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               2/8/2009  

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "25200">

<CFQUERY NAME="q_tbDetail" DATASOURCE="#application.bhs_inventory1#" MAXROWS="10000">    

    SELECT ch_itemID, [*Description] AS 'fuck', [ShippingService-1:Cost] AS 'ship',[ShippingService-1:AdditionalCost] AS 'shipAdd'
    FROM tb_detail, tb_ebay_active, tb_feed_ebay
    WHERE tb_detail.stk_num IN (
                            SELECT CustomLabel
                            FROM tb_ebay_active
                            )
    AND tb_detail.stk_num NOT IN (
                            SELECT vc_sku
                            FROM tb_ebay_unsold
                            )      
    AND tb_detail.stk_num = tb_ebay_active.vc_sku
    AND tb_detail.stk_num = tb_feed_ebay.CustomLabel
    AND ch_itemID < '200310253289'

    ORDER BY ch_itemID
</CFQUERY>
    
    
<CFSAVECONTENT VARIABLE="thisGeneratedContent">*Action<CFOUTPUT>#chr(9)#</CFOUTPUT>*ItemID<CFOUTPUT>#chr(9)#</CFOUTPUT>*Description<CFOUTPUT>#chr(9)#</CFOUTPUT>ShippingService-1:Option<CFOUTPUT>#chr(9)#</CFOUTPUT>ShippingService-1:Cost<CFOUTPUT>#chr(9)#</CFOUTPUT>ShippingService-1:AdditionalCost<CFOUTPUT>#chr(13)##chr(10)#</CFOUTPUT>

<CFOUTPUT QUERY="q_tbDetail">Revise<CFOUTPUT>#chr(9)#</CFOUTPUT>#ch_itemID#<CFOUTPUT>#chr(9)#</CFOUTPUT><SPAN TITLE="font-family:verdana">#fuck#</SPAN><CFOUTPUT>#chr(9)#</CFOUTPUT>UPSGround<CFOUTPUT>#chr(9)#</CFOUTPUT>#Trim(ship)#,#Trim(shipAdd)##chr(13)##chr(10)#</CFOUTPUT>
</CFSAVECONTENT>
<!--- 
<CFDUMP VAR="#thisGeneratedContent#"> --->

<CFSET date = DateFormat(Now(),"yymmdd")>
<CFSET time = TimeFormat(Now(), "hhmmss")>
<CFSET records = "#q_tbDetail.RecordCount#">        
<CFSET writeToFileName = "E:\sites\buyHardwareSupplies\marketing\ebay\revise\ebay_revise__" & date & "_" & time & "_" & records & ".csv">
<CFFILE ACTION="WRITE" FILE="#writeToFileName#" OUTPUT="#thisGeneratedContent#" ADDNEWLINE="yes">

<CFFILE ACTION="READ" FILE="#writeToFileName#" VARIABLE="thisContentsOfFile">

<SCRIPT>
    function copyToClipBoard(thisObject){
        thisObject.innerText = thisObject.value;
        thisValue = thisObject.createTextRange();
        thisValue.execCommand("Copy");
        thisObject.style.backgroundColor = 'FFFFCC';
        alert("The text, '" + thisObject.value + "' was copied and is ready to be pasted!")
    }
</SCRIPT>
<SPAN STYLE="font-family:tahoma;font-size:11px">
The following file was created:<BR><BR>
<CFOUTPUT>
    <B>Filename</B>: <INPUT ONCLICK="copyToClipBoard(this)" READONLY VALUE="ebay_end__#date#_#time#_#records#.csv" STYLE="border:0px;font-family:tahoma;font-size:11px;padding:0px;width:180;color:green"><SPAN STYLE="font-size:10px">(click to copy)</SPAN><BR><BR>
    <B>Qty</B>: #records#<BR><BR>    <!--- 
    <B>Contenet</B>:<PRE>#thisContentsOfFile#</PRE> --->
    (End of file.)
</CFOUTPUT>
</SPAN>