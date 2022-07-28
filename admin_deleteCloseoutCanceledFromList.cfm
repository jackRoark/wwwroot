
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFIF IsDefined("URL.go")>

    <CFSET counter = 1>
    <CFLOOP list="list_closeouts" delimiters=",">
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
                        '#FORM.text_status#', 
                        '#FORM.text_reason#
                        )
                
                    DELETE        
                    FROM bhs_cart1.dbo.tb_orders
                    WHERE in_item_id = '#q_getSKUs.stk_num#'
                    AND in_status_id = 1
                </CFQUERY>
                <CFOUTPUT>#q_getSKUs.stk_num#<BR></CFOUTPUT>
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
                        ch_status = '#FORM.text_status#',
                        vc_reasonDeleted = '#FORM.text_reason#'
                    WHERE in_aceNumber = #Trim(q_getSKUs.stk_num)#
                
	                DELETE        
	                FROM bhs_cart1.dbo.tb_orders
	                WHERE in_item_id = '#q_getSKUs.stk_num#'
	                AND in_status_id = 1
                </CFQUERY>
                <SPAN STYLE="color:red"><CFOUTPUT>#q_getSKUs.stk_num#</CFOUTPUT> was already in tb_canceledNew_admin</SPAN><BR>
            </CFIF>
        <CFSET counter = counter + 1>
    </CFLOOP>
</CFIF>  
                
                 
<CFDUMP VAR="#list_closeouts#">   
A<A HREF="?go">delete</A>delete list_closeouts<br />A

<CFDUMP VAR="#list_canceled#">  
delete list_canceled<br />  

