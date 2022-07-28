<!--- ==========================================================================

   Template:    generateEmails.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    amz 2.0
       Date:    12/10/17 9:16A Sunday 

Description:    reqeust 5 star if shipping was quick and no communication took
                took place previously
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFINCLUDE template="/udf_makeTitleCase.inc">
<SCRIPT>
    function copyToClipBoard(thisObject){
        thisObject.innerText = thisObject.value;
        thisValue = thisObject.createTextRange();
        thisValue.execCommand("Copy");
        thisObject.style.backgroundColor = 'FFFFCC';
    }
</SCRIPT>
<STYLE>
    BODY{margin:5 5 5 5}
    INPUT,TEXTAREA,BODY{font-family:verdana; font-size:10px}
    .headers{font-family:tahoma; font-size:10px;font-weight:bold}
</STYLE>


<CFQUERY NAME="q_emailees" DATASOURCE="#application.bhsOrderInfo1#">
    SELECT top 20
        tb_mwsOrders.ch_AmazonOrderId                   AS AmazonOrderID,
        tb_mwsOrders.vc_buyeremail                AS emailContent_toEmail,
        tb_mwsOrders.vc_buyerName                AS buyerName,
        
        tb_mwsOrderItems.vc_Title                       AS title, 
        
        tb_mwsOrders.dt_PurchaseDate                    AS purchaseDate,
        tb_specialOrderListings.dt_delivered           AS deliveredDate, 
        CONVERT(VARCHAR(8),  DATEDIFF(day,tb_specialOrderListings.dt_delivered, tb_mwsOrders.dt_PurchaseDate), 108)AS diff,
        tb_mwsOrders.dt_EarliestShipDate                AS EarliestShip, 
        
        tb_specialOrderListings.dt_createDate           AS createDate, 
        tb_mwsOrders.vc_ShipmentServiceLevelCategory    AS ShippingMethodLC,
        tb_specialOrderListings.vc_upsService           AS upsService,
        tb_specialOrderListings.vc_upsStatusType           AS upsStatusType     
    FROM tb_mwsOrders, tb_mwsOrderItems, tb_specialOrderListings
    WHERE tb_mwsOrders.ch_AmazonOrderId = tb_mwsOrderItems.ch_AmazonOrderId
    AND (
            Left(tb_mwsOrderItems.ch_AmazonOrderID,10) = Left(tb_specialOrderListings.vc_customerPON,10) 
             OR  tb_mwsOrderItems.ch_AmazonOrderID     =      tb_specialOrderListings.vc_commentsStorePON
         )
    AND tb_specialOrderListings.vc_upsStatusType     = 'DELIVERED'
    AND tb_mwsOrders.vc_ShipmentServiceLevelCategory = 'Standard'

    AND tb_mwsOrders.vc_buyeremail NOT IN (
        SELECT vc_emailAmz
        FROM tb_amzCustomerEmails_171101_171209
    )
    --not these who already left feedback
    AND vc_buyerName NOT IN (
        '%Twylar Williams%',
        'Don Ludlow'
    )
    ORDER BY diff, createDate DESC
</CFQUERY>

<CFOUTPUT QUERY="q_emailees">
    <CFSCRIPT>
        //if no space, that's the first name
        if (Find(" ",q_emailees.buyerName) IS 0){
            buyerFirstName = buyerName;
        }else if (Find(" ",q_emailees.buyerName) IS 2){
            buyerFirstName = Left(q_emailees.buyerName,Find(" ",q_emailees.buyerName,3)-1);
        }else{
            buyerFirstName = Left(q_emailees.buyerName,Find(" ",q_emailees.buyerName)-1);
        }
    </CFSCRIPT>
    <HR style="border:4px solid orange">
    <FORM METHOD="post">
    Requester: <INPUT TYPE="Text" NAME="text_toEmail" VALUE="#emailContent_toEmail#" STYLE="width:300" ONCLICK="copyToClipBoard(this)" READONLY><BR>

    <CFSET emailContent_subject = "I'm the one who shipped your order. " & AmazonOrderID & " [Important]">
    Subject: <INPUT TYPE="Text" NAME="text_toEmail" VALUE="#emailContent_subject#" STYLE="width:500" ONCLICK="copyToClipBoard(this)" READONLY><BR>
    <!--- 
    <TEXTAREA NAME="textArea_content" STYLE="width:400;height:200;border:1px solid gray" ONKEYDOWN="this.style.backgroundColor = 'FFFFFF'" 
        ONCLICK="copyToClipBoard(this)">#emailConte     nt_body#</TEXTAREA> --->
    <HR>
    <SPAN style="font-size:13px;font-family:verdana">
        re: "#title#"
        <P>   
        Hi #makeTitleCase(buyerFirstName)#,<BR>
        <BR>
        After you placed your order on #DateFormat(purchaseDate,"m/d")# for the above item, it arrived the <B>very next day</B>--without 
        you having to pay extra for Expedited shipping or 2nd Day Air! <!--- 
                <B>It was my pleasure making that happen!</B> --->
         IT WAS MY PLEASURE making that happen! 
         Could you please take two seconds right now to give me a 5-star rating here?: <BR>
        <BR>
        <A HREF="amzn.com/gp/feedback/leave-consolidated-feedback.html/?orderID=#AmazonOrderID#">amzn.com/gp/feedback/leave-consolidated-feedback.html/?orderID=#AmazonOrderID#</A><BR>
        <BR>
        It would really help me out. Thank you very much and Merry Christmas!<BR>
        <BR>
        Sincerely, <BR>
        Tillie Zuhof
        <P>   
        <P>   
        PS: If you'd like to leave any feedback about the actual PRODUCT itself, that's done separately here: amzn.com/review/create-review
</SPAN>
</FORM>

</CFOUTPUT>
