<!--- ==========================================================================

Template:           leftNav.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com) 
Site:               buyHardwareSupplies.com 
Date:               7/22/2004 

Description:        leftNav for all 5 hardware_supplies.cfm renditions

Notes:              2 and 3 general arrays so that desc by ID can be obtained 
                    without having to run a query again 
                        
=========================================================================== --->

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
<TR>
	<TD>
        <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" WIDTH="166" CLASS="leftNav_table" ALIGN="left">
            <TR>
                <TD CLASS="leftNav_header">
                    <CFOUTPUT>#thisLeftNavHeader#</CFOUTPUT></TD>
            </TR>
            <TR>
                <TD CLASS="leftNav_line">
                    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="1" ALT="" BORDER="0"></TD>	
            </TR>
            <TR>
                <TD CLASS="leftNav_cell">
                    <CFSWITCH EXPRESSION="#thisTemplate#">
                        <CFCASE VALUE="1,content_shippingInfo,content_contactUs,content_returnPolicy">
                                    <CFOUTPUT QUERY="q_commGroups">
                                        <A HREF="?t=2&commGrp_id=#commGrp_id#" CLASS="leftNav">#Trim(TitleCase(commGrp_desc))#</A><BR>
                                    </CFOUTPUT>
                        </CFCASE>
                        <CFCASE VALUE="2">
                                    <!---for introItems in 2.inc--->
                                    <CFSET struct_merchClassDescriptions = ArrayNew(1)>
                                    <CFOUTPUT QUERY="q_merchClass">
                                        <A HREF="?t=3&merchCls_id=#merchCls_id#" CLASS="leftNav">#Trim(TitleCase(merchCls_desc))#</A><BR>
                                        <!---for introItems in 2.inc--->
                                        <CFSET struct_merchClassDescriptions[merchCls_id] = "#Trim(TitleCase(merchCls_desc))#">
                                    </CFOUTPUT>
                                    <CFIF q_merchClass.RecordCount GT 40>
                                        <CFSET showContactUs = false>
                                    </CFIF>
                        </CFCASE>
                        <CFCASE VALUE="3">
                                    <!---for introItems in 3.inc--->
                                    <CFSET array_prodGroupDescriptions = ArrayNew(1)>
                                    <CFOUTPUT QUERY="q_productGroups">
                                        <A HREF="?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#" CLASS="leftNav">#Trim(TitleCase(prodGrp_desc))#</A><BR>
                                        <!---for introItems in 3.inc--->
                                        <CFSET array_prodGroupDescriptions[prodGrp_id] = "#Trim(TitleCase(prodGrp_desc))#">
                                    </CFOUTPUT>
                                    <CFIF q_productGroups.RecordCount GT 40>
                                        <CFSET showContactUs = false>
                                    </CFIF>
                        </CFCASE>
                        <CFCASE VALUE="4">
                                    <CFOUTPUT QUERY="q_productGroups">
                                        <A HREF="?t=4&merchCls_id=#merchCls_id#&prodGrp_id=#prodGrp_id#" CLASS="leftNav<CFIF prodGrp_desc IS q_cookieCrumb.prodGrp_desc>_on</CFIF>">#Trim(TitleCase(prodGrp_desc))#</A><BR>
                                    </CFOUTPUT>
                                    <CFIF q_productGroups.RecordCount GT 40>
                                        <CFSET showContactUs = false>
                                    </CFIF>
                        </CFCASE>
                        <CFCASE VALUE="5">
                                    <CFOUTPUT>
                                        <CFLOOP QUERY="q_items">
                                            <!---there's a bug causing carriage returns if you don't assign the returned value of the function to a var first--->
                                            <CFSET debuggedDescription_all = fixDescription(description)>
                                            <A HREF="?t=5&itemNumber=#stk_num#" CLASS="leftNav<CFIF stk_num IS q_detail.stk_num>_on</CFIF>">#debuggedDescription_all#</A><BR>
                                        </CFLOOP>
                                    </CFOUTPUT>
                                    <CFIF q_items.RecordCount GT 40>
                                        <CFSET showContactUs = false>
                                    </CFIF>
                        </CFCASE>
                        <CFDEFAULTCASE>
                        </CFDEFAULTCASE>      
                    </CFSWITCH></TD>	
            </TR>
        </TABLE></TD>
</TR>

<CFIF showContactUs><!--- 
    <CFIF IsDefined("SESSION.isLoggedIn")>
        <CFIF SESSION.isloggedin>
        <TR>
        	<TD>
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"><BR>
                <CFINCLUDE TEMPLATE="sideBox_welcomeLoggedIn.inc"></TD>
        </TR>
        </CFIF>                            
    </CFIF> ---><!--- 
    <CFIF thisTemplate NEQ "1">
        <TR>
        	<TD>
                <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"><BR>
                <IMG SRC="images/sideBox_ups.gif" ALT="" WIDTH="166" HEIGHT="75" BORDER="0"></TD>
        </TR>
    </CFIF> --->
    <CFIF IsDefined("URL.t")>
        <CFIF t NEQ "content_contactUs">
            <TR>
            	<TD>
                    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"><BR>
                    <CFINCLUDE TEMPLATE="sideBox_contactUs.inc"></TD>
            </TR><!--- 
            <TR>
            	<TD ALIGN="center">
                    <IMG SRC="images/blank.gif" WIDTH="1" HEIGHT="15" ALT="" BORDER="0"><BR>
                    <iframe src="http://rcm.amazon.com/e/cm?t=eharsto-20&o=1&p=8&l=st1&mode=books&search=plumbing&fc1=000000&lt1=_blank&lc1=3366FF&bg1=FFFFFF&f=ifr" marginwidth="0" marginheight="0" width="120" height="240" border="0" frameborder="0" style="border:none;" scrolling="no"></iframe><BR></TD>
            </TR> --->
        </CFIF>
    </CFIF>
</CFIF>
</TABLE>
