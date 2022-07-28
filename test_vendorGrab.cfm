<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<!--- ==========================================================================

Template:           alt_f_a_copy
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               menukey_s_enter

Description:

Notes:

=========================================================================== --->

            <CFELSEIF Left(currentLine,4) IS "EVND">
                <CFINCLUDE TEMPLATE="admin_hotsheets_EVNDvariables.inc"><!---
                update vendorName, vendorNumber --->
                    <!--- see if vendor number there already --->
                    <CFQUERY NAME="q_exists_vendor" DATASOURCE="#application.bhs_inventory1#">
                        SELECT *
                        FROM  tb_vendorNumNam
						WHERE vendorNumber = '#vendorNumber#'
                    </CFQUERY>
    				<CFIF q_exists_vendor.RecordCount GT 0>
    					<CFQUERY name="u_vendor" datasource="#application.bhs_inventory1#">
    						UPDATE tb_vendorNumNam
    						SET vendorName = '#vendorName#'
    						WHERE vendorNumber = '#vendorNumber#'
    					</CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD><!--- <B>#EVNDrow#</B> --->#vendorNumber#</TD>
                            <TD>#vendorName#<!--- &nbsp; ---></TD>
                            <TD><!--- not in tb_detail2 ---></TD>
                            <TD>updated in tb_vendorNumNam</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                       	</TR>
                    <CFELSE>
                        <CFQUERY NAME="i_vendor" DATASOURCE="#application.bhs_inventory1#">
                            INSERT tb_vendorNumNam(
                                vendorName,
                                vendorNumber)
                            VALUES(
                                '#vendorName#',
                                '#vendorNumber#')
                        </CFQUERY>
                        <TR ONCLICK="this.style.backgroundColor = 'mistyrose'" ONDBLCLICK="this.style.backgroundColor = 'FFFFFF'">
                            <TD><!--- <B>#EVNDrow#</B> --->#vendorNumber#</TD>
                            <TD>#vendorName#<!--- &nbsp; ---></TD>
                            <TD><!--- not in tb_detail2 ---></TD>
                            <TD><SPAN STYLE="color:blue">inserted</SPAN> in tb_vendorNumNam</TD>
                            <TD><A HREF="admin_item.cfm?aceNumber=#AceStockNumber#" TARGET="frame_item">#AceStockNumber#</A></TD>
                       	</TR>
                    </CFIF>
            </CFIF>



			"qwer""