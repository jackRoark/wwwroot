
<CFSETTING requestTimeOut = "25200">
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFIF IsDefined("FORM.text_merchClass")>
    <CFIF FORM.text_merchClass EQ '' OR FORM.text_merchClass EQ '' OR FORM.text_status EQ ''>
        <CFABORT SHOWERROR="text_merchClass or text_prodGroup or text_status were empty">
    </CFIF>
    <!---get all skus in merchClass, prodGroup--->
    <CFQUERY NAME="q_getSKUs" DATASOURCE="#application.bhs_inventory1#"> <!--- 
        SELECT *
        FROM tb_detail
        WHERE merch_cls_code = '#FORM.text_merchClass#'   
        AND prod_grp_cod = '#FORM.text_prodGroup#'  --->
        <!---
        SELECT stk_num
        FROM tb_detail
        WHERE stk_num IN (
                            SELECT in_aceNumber
                            FROM tb_canceledNew_admin
                            WHERE ch_status = 'cw')--->
<!--- first time: 10,019 SKUs ---><!--- 
        SELECT *
        FROM tb_detail
        WHERE stk_num IN (
                SELECT     ace_sku
                FROM         tb_longDesc
                where (
                   bullet_text LIKE 'ace %' 
                or bullet_text LIKE '"ace"%' 
                or bullet_text LIKE 'craftsman ' 
                or bullet_text LIKE '"craftsman"%') 
                AND sequence_number = '01'
        )                             --->
<!--- second time: 313 SKUs ---><!--- 
SELECT *
FROM tb_detail
WHERE stk_num IN (
    select vc_AceStockNumber
    from tb_detail2
    WHERE vc_BrandName LIKE 'craftsman%' OR vc_BrandName LIKE 'ace %' OR vc_BrandName LIKE 'sears %'
) --->
<!--- third time time: 313 SKUs --->
SELECT *
FROM tb_detail
WHERE vendor_no IN (
                    select DISTINCT vendorNumber
                    from tb_vendorNumNam
                    where vendorName  LIKE 'ace paint%'
                        )

                                    
    </CFQUERY>
    <CFSET counter = 1>
    <CFLOOP QUERY="q_getSKUs">
            <!---check if already in tb_canceledNew_admin --->
            <CFQUERY NAME="q_checkIfPresent" DATASOURCE="#application.bhs_inventory1#">
                SELECT *
                FROM tb_canceledNew_admin
                WHERE in_aceNumber = '#q_getSKUs.stk_num#'   
            </CFQUERY>
            <CFIF q_checkIfPresent.RecordCount EQ 0>
                <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                    INSERT INTO tb_detail_newDeleted                    
                    SELECT *
                    FROM  tb_detail
                    WHERE stk_num = '#q_getSKUs.stk_num#'
                    
                    DELETE 
                    FROM  tb_detail
                    WHERE stk_num = '#q_getSKUs.stk_num#'
                         
                    INSERT tb_canceledNew_admin(
                        in_aceNumber,
                        dt_dateUpdated,
                        ch_status,
                        vc_reasonDeleted
                        )
                    VALUES(
                        '#q_getSKUs.stk_num#',
                        #CreateODBCDateTime(Now())#,
                        'ac', 
                        'ace brand'
                        )
                
                    DELETE        
                    FROM bhs_cart1.dbo.tb_orders
                    WHERE in_item_id = '#q_getSKUs.stk_num#'
                    AND in_status_id = 1
                </CFQUERY><!--- 
                <CFOUTPUT>#q_getSKUs.stk_num#<BR></CFOUTPUT> --->
            <CFELSE>     
                <CFQUERY NAME="q_idu" DATASOURCE="#application.bhs_inventory1#">
                    INSERT INTO tb_detail_newDeleted                    
                    SELECT *
                    FROM  tb_detail
                    WHERE stk_num = '#q_getSKUs.stk_num#'
                    
                    DELETE 
                    FROM  tb_detail
                    WHERE stk_num = '#q_getSKUs.stk_num#'
                         
                    UPDATE tb_canceledNew_admin
                    SET dt_dateUpdated = #CreateODBCDateTime(Now())#, 
                        ch_status = 'ac',
                        vc_reasonDeleted = 'ace brand'
                    WHERE in_aceNumber = #Trim(q_getSKUs.stk_num)#
                
	                DELETE        
	                FROM bhs_cart1.dbo.tb_orders
	                WHERE in_item_id = '#q_getSKUs.stk_num#'
	                AND in_status_id = 1
                </CFQUERY><!--- 
                <SPAN STYLE="color:red"><CFOUTPUT>#q_getSKUs.stk_num#</CFOUTPUT> was already in tb_canceledNew_admin</SPAN><BR> --->
            </CFIF>
        <CFSET counter = counter + 1>
    </CFLOOP>
    <CFDUMP VAR="#counter#">
</CFIF>  
                
                     
<FORM METHOD="post" NAME="form_moveSection">
merchClass<BR>
<INPUT TYPE="Text" NAME="text_merchClass"><BR><BR>

prodGroup<BR>
<INPUT TYPE="Text" NAME="text_prodGroup"><BR><BR>

status<BR>
<INPUT TYPE="Text" NAME="text_status"><BR><BR>
reason<BR>
<INPUT TYPE="Text" NAME="text_reason"><BR><BR>
<INPUT TYPE="Submit">


</FORM>