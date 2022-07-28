<CFOUTPUT>
	<!--- if first time --->
	<CFIF SESSION.thisSKU NEQ '#AceStockNumber#'>
	    <CFSET SESSION.thisSKU = "#AceStockNumber#">
		          
	    <!--- first do tb_detail --->         
		<CFQUERY NAME="q_existsDetail" DATASOURCE="#application.bhs_inventory1#">
		    SELECT *
		    FROM  tb_detail
		    WHERE stk_num = '#AceStockNumber#'
		</CFQUERY>
		<CFIF q_existsDetail.RecordCount GT 0>                                                          
			<CFQUERY name="u_detailupc" datasource="#application.bhs_inventory1#">                        
			    UPDATE tb_detail
			    SET upc = '#upc#'
			    WHERE stk_num = '#AceStockNumber#'
			</CFQUERY>
			<TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
			    <TD>(#currentRow#)(a1)#upc#<!--- <B>#EHT2row#</B> ---></TD>
			    <TD>#ean#<!--- &nbsp; ---></TD>
			    <TD><!--- not in tb_detail2 ---></TD>
			    <TD>updated tb_detail</TD>
			    <TD><A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
			</TR>
	    <!--- else, tb_detail_newDeleted --->
	    <CFELSE>
		    <CFQUERY NAME="q_exists_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#">
		        SELECT stk_num
		        FROM  tb_detail_newDeleted
		        WHERE stk_num = '#AceStockNumber#'
		    </CFQUERY>
		    <CFIF q_exists_detail_newDeleted.RecordCount EQ 0>
		        <CFQUERY NAME="i_all_detail_newDeleted" DATASOURCE="#application.bhs_inventory1#"> 
		            INSERT tb_detail_newDeleted(
		                stk_num,
		                UPC         
		                )
		            VALUES(
		                '#AceStockNumber#',
		                '#upc#'
		                )
		        </CFQUERY>
		        <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
		            <TD>(#currentRow#)EHT2</TD>
		            <TD></TD>
		            <TD>not in tb_detail nor tb_detail_newDeleted</TD>
		            <TD>inserted in tb_detail_newDeleted</TD>
		            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
		           </TR>
		    <CFELSE>
		        <CFQUERY name="i_all_detail_newDeleted" datasource="#application.bhs_inventory1#">
		            UPDATE tb_detail_newDeleted
		            SET UPC = '#upc#'                          
		            WHERE stk_num = '#AceStockNumber#'
		        </CFQUERY>
		        <TR  ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
		            <TD>(#currentRow#)EHT2</TD>
		            <TD></TD>
		            <TD>not in tb_detail but already in tb_detail_newDeleted</TD>
		            <TD>updated in tb_detail_newDeleted</TD>
		            <TD><A HREF="admin_item.cfm?aceNumber=#aceNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
		           </TR>
		    </CFIF>
	    </CFIF>
	                     
	    <!--- then do tb_detail2 --->
	    <CFQUERY NAME="q_exists_detail2" DATASOURCE="#application.bhs_inventory1#">
	        SELECT *
	        FROM  tb_detail2
	        WHERE vc_AceStockNumber = '#AceStockNumber#'
	    </CFQUERY>                                   
	    <CFIF q_exists_detail2.RecordCount GT 0>
	        <CFQUERY name="u_detail2upc" datasource="#application.bhs_inventory1#">
	            UPDATE tb_detail2
	            SET ch_upc             = '#upc#',
	                ch_ean             = '#ean#',
	                dt_updatedHOT      = #CreateODBCDateTime(Now())#
	            WHERE vc_AceStockNumber = '#AceStockNumber#'
	        </CFQUERY>
	        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
	            <TD>(#currentRow#)(b1)#upc#<!--- <B>#EHT2row#</B> ---></TD>
	            <TD>#ean#<!--- &nbsp; ---></TD>
	            <TD><!--- not in tb_detail2 ---></TD>
	            <TD>updated tb_detail2</TD>
	            <TD>#AceStockNumber#</TD>
	           </TR>
	    <CFELSE>
	        <CFQUERY NAME="i_detail2" DATASOURCE="#application.bhs_inventory1#"> 
	            INSERT tb_detail2(
	                vc_AceStockNumber,
	                ch_upc,
	                ch_ean,
	                dt_updatedHOT)
	            VALUES(
	                '#AceStockNumber#',
	                '#upc#',
	                '#ean#',
	                #CreateODBCDateTime(Now())#
	                )
	        </CFQUERY>
	        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
	            <TD>(#currentRow#)(b2)#upc#<!--- <B>#EHT2row#</B> ---></TD>
	            <TD>#ean#<!--- &nbsp; ---></TD>
	            <TD><!--- not in tb_detail2 ---></TD>
	            <TD><span style=color:red>inserted</span> tb_detail2</TD>
	            <TD>#AceStockNumber#</TD>
	           </TR>
	    </CFIF>
					
					
	 <!--- else flag db and skip update --->
	 <CFELSE>
	     <CFQUERY name="u_detail2" datasource="#application.bhs_inventory1#">                        
	         UPDATE tb_detail2
	         SET b_multipleUPCs         = 1,
	             dt_updatedHOT           = #CreateODBCDateTime(Now())#
	         WHERE vc_AceStockNumber    = '#AceStockNumber#'
	     </CFQUERY>
	     <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
	         <TD>(#currentRow#)(a2)#upc#<!--- <B>#EHT2row#</B> ---></TD>
	         <TD>#ean#<!--- &nbsp; ---></TD>
	         <TD><!--- not in tb_detail2 ---></TD>
	         <TD>was repeat: b_multipleUPCs = 1</TD>
	         <TD>#AceStockNumber#</TD>
	     </TR>
	 </CFIF>      
</CFOUTPUT>             