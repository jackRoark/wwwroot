<!--- ==========================================================================

Template:           thankYou.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com
Date:               4/29/2004

Description:        cybercash gets processed and this page is displayed if 
                order was successful 

Notes:              coming from checkout3 or checkout4 

                if successful:
                    extract and display
                        -invoice
                        -billing
                        -shipping
                        -payment
                    
=========================================================================== --->
Admin for fixing "invoiceInstanceBlank" when customer's card WAS INDEED charged (appears as either "Settled Successfully" or "Captured/Pending Settlement" in authorize.net, and NOT "Declined")<BR><BR>


<CFPARAM NAME="URL.orderNumber" DEFAULT="50001194">

<CFQUERY NAME="billing" DATASOURCE="#application.bhs_cart1#">
    SELECT * 
    FROM tb_address 
    WHERE pk_address_id IN (
                            SELECT in_address_bill_id 
                            FROM tb_customers 
                            WHERE pk_customer_ID IN (
                                                      SELECT in_customer_id 
                                                      FROM tb_invoices 
                                                      WHERE pk_invoice_ID = #URL.orderNumber#
                                                      ) 
                          ) 
</CFQUERY>
<CFQUERY NAME="customers" DATASOURCE="#application.bhs_cart1#">
    SELECT * FROM tb_customers WHERE pk_customer_id IN (SELECT in_customer_id FROM tb_invoices WHERE pk_invoice_ID = #URL.orderNumber#) 
</CFQUERY>
<CFQUERY NAME="shipping" DATASOURCE="#application.bhs_cart1#">
    SELECT * FROM tb_address WHERE pk_address_id IN (SELECT in_address_ship_id FROM tb_customers WHERE pk_customer_ID IN (SELECT in_customer_id FROM tb_invoices WHERE pk_invoice_ID = #URL.orderNumber#) ) 
</CFQUERY>
<CFQUERY NAME="payments" DATASOURCE="#application.bhs_cart1#">
    SELECT * FROM tb_payments WHERE pk_payment_id IN (SELECT in_payment_id FROM tb_customers WHERE pk_customer_id IN (SELECT in_customer_id FROM tb_invoices WHERE pk_invoice_ID = #URL.orderNumber#) ) 
</CFQUERY>


<CFQUERY NAME="checkIfExists" DATASOURCE="#application.bhs_cart1#">
    SELECT * FROM tb_invoiceInstance WHERE in_invoice_id = #URL.orderNumber#
</CFQUERY>


<CFIF checkIfExists.RecordCount EQ 0>
    <!---record permanent invoice--->
    <CFQUERY NAME="q_insertInvoiceInstance" DATASOURCE="#application.np2003cart1#">
        INSERT tb_invoiceInstance(
            in_invoice_id,
            
            vc_b_nameLast,
            vc_b_nameFirst,
            vc_b_company,
            vc_b_address1,
            vc_b_address2,
            vc_b_city,
            vc_b_state,
            vc_b_zipcode,
            
            vc_firstName,
            vc_lastName,
            vc_email,
            vc_phone,
                            
            vc_s_nameLast,
            vc_s_nameFirst,
            vc_s_company,
            vc_s_address1,
            vc_s_address2,
            vc_s_city,
            vc_s_state,
            vc_s_zipcode,
                            
            vc_ccnumberVisible,
            in_ccmonth,
            in_ccyear
        )                
        VALUES(
            #URL.orderNumber#,
            
            '#billing.VC_NAME_LAST#',
            '#billing.VC_NAME_FIRST#',
            '#billing.VC_COUNTRY#',
            '#billing.VC_ADDRESS1#',
            '#billing.VC_ADDRESS2#',
            '#billing.VC_CITY#',
            '#billing.VC_STATE#',
            '#billing.VC_ZIP#',
            
            '#customers.VC_FIRSTNAME#',
            '#customers.VC_LASTNAME#', 
            '#customers.VC_USERNAME#',
            '#customers.VC_PHONE#',
            
            '#shipping.VC_NAME_LAST#',
            '#shipping.VC_NAME_FIRST#',
            '#shipping.VC_COUNTRY#',
            '#shipping.VC_ADDRESS1#',
            '#shipping.VC_ADDRESS2#',
            '#shipping.VC_CITY#',
            '#shipping.VC_STATE#',
            '#shipping.VC_ZIP#',
            
            '#payments.VC_CARD_NUMBER#',
            #payments.IN_EXP_MONTH#,
            #payments.IN_EXP_YEAR#       
        )
    </CFQUERY>
<CFELSE>
    <CFIF IsDefined("FORM.orderNumber")>
        <B STYLE="color:red"><BR><CFOUTPUT>#URL.orderNumber#</CFOUTPUT> is already in tb_invoiceInstance!</B>
</CFIF>
</CFIF>

<CFQUERY NAME="invoiceInstance" DATASOURCE="#application.bhs_cart1#">
    SELECT * FROM tb_invoiceInstance WHERE in_invoice_id = #URL.orderNumber# 
</CFQUERY>

<FORM>order number:<BR><INPUT TYPE="Text" NAME="orderNumber">then hit Enter</FORM>
<!--- 
<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018702>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018702</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018703>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018703</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018704>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018704</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018705>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018705</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018706>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018706</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018707>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018707</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018708>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018708</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018709>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018709</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018710>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018710</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018711>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018711</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018712>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018712</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018713>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018713</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018714>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018714</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018715>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018715</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018716>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018716</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018717>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018717</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018718>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018718</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018719>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018719</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018720>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018720</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018721>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018721</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018722>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018722</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018723>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018723</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018724>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018724</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018725>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018725</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018726>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018726</A>,<A HREF=http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018727>http://buyhardwaresupplies.com/thankYou_createInvoiceInstance.cfm?ORDERNUMBER=50018727</A>,





    SELECT * FROM tb_customers WHERE pk_customer_id IN (
        SELECT in_customer_id FROM tb_invoices WHERE pk_invoice_ID IN(
         (50018338,50018339,50018422,50018660,50018702,50018703,50018704,50018705,50018706,50018707,50018708,50018709,50018710,50018711,50018712,50018713,50018714,50018715,50018716,50018717,50018718,50018719,50018720,50018721,50018722,50018723,50018724,50018725,50018726,50018727)
    ) ) 




<CFQUERY NAME="customers" DATASOURCE="#application.bhs_cart1#">
    SELECT * FROM tb_customers WHERE pk_customer_id IN (SELECT in_customer_id FROM tb_invoices WHERE pk_invoice_ID IN(
        SELECT vc_
    ) ) 
</CFQUERY>







a
schachtman@fifieldco.com,santobianco@yahoo.com,drranchtx@earthlink.net,david@scherflooringservices.com,sherlyn0321@frontiernet.net,amanojakumo@verizon.net,aidas_gausas@hotmail.com,schorne1@yahoo.com,snowflakeny@hotmail.com,arung@gigundagroup.com,matt_hellhake@hotmail.com,szimmer@central.com,cojavic@comcast.net,w.moulden@comcast.net,shassant2@gmail.com,hartsofco@aol.com,larson.jan@comcast.net,rclubb@sbcglobal.net,davis@davisdoodlings.com,joe4150@gmail.com,gloremt@sbcglobal.net,don@torchcut.com,ledjo4894@gmail.com,

 --->

<!--- 
<CFDUMP VAR="#invoiceInstance#"> --->