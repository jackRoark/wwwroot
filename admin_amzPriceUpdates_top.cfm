<!--- ==========================================================================

Template:           admin_amzPriceUpdates_top.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               1/27/2005 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "1800">
<CFIF NOT IsDefined("SESSION.employee")>
    <CFSET SESSION.isLoggedIn = false>
    <CFSET SESSION.employee = "none">
    <CFLOCATION URL="admin_amzPriceUpdates_framset.cfm" ADDTOKEN="No">
</CFIF>


<CFPARAM NAME="URL.firstNumber" DEFAULT="6">
<CFPARAM NAME="URL.thisStartRow" DEFAULT="1">
<CFPARAM NAME="URL.thisEndRow" DEFAULT="8000">
<CFPARAM NAME="URL.orderBy" DEFAULT="in_aceNumber">
<CFPARAM NAME="SESSION.masterGroup" DEFAULT="60"><!---
<CFPARAM NAME="URL.changeMasterGroup" DEFAULT="74">--->


<CFIF IsDefined("URL.changeMasterGroup")>
    <CFSWITCH EXPRESSION="#URL.changeMasterGroup#">
        <CFCASE VALUE="74">
            <CFSET SESSION.masterGroup = "74">
        </CFCASE>
        <CFCASE VALUE="73">
            <CFSET SESSION.masterGroup = "73">
        </CFCASE>
        <CFCASE VALUE="1">
            <CFSET SESSION.masterGroup = "1">
        </CFCASE>
        <CFCASE VALUE="272">
            <CFSET SESSION.masterGroup = "2 OR (tb_amzOpenListingsLite.in_quantity >= 2 AND tb_amzOpenListingsLite.in_quantity <= 72)">
        </CFCASE>
        <CFCASE VALUE="60">
            <CFSET SESSION.masterGroup = "60">
        </CFCASE>
        <CFDEFAULTCASE></CFDEFAULTCASE>  
    </CFSWITCH>
</CFIF>

<CFSWITCH EXPRESSION="#SESSION.masterGroup#">
    <CFCASE VALUE="74">
        <STYLE>
        BODY{background-color:white}
        .mg74{font-size:10px;font-weight:bold;text-decoration:none}
        .mg71{font-size:10px}
        .mg1{font-size:10px}
        .mg272{font-size:10px}
        .mg60{font-size:10px}
        </STYLE>
    </CFCASE>
    <CFCASE VALUE="73">
        <STYLE>BODY{background-color:ivory}
        .mg74{font-size:10px}
        .mg71{font-size:10px;font-weight:bold;text-decoration:none}
        .mg1{font-size:10px}
        .mg272{font-size:10px}
        .mg60{font-size:10px}
        </STYLE>
    </CFCASE>
    <CFCASE VALUE="1">
        <STYLE>BODY{background-color:Mintcream}
        .mg74{font-size:10px}
        .mg71{font-size:10px}
        .mg1{font-size:10px;font-weight:bold;text-decoration:none}
        .mg272{font-size:10px}
        .mg60{font-size:10px}
        </STYLE>
    </CFCASE>
    <CFCASE VALUE="2 OR (tb_amzOpenListingsLite.in_quantity >= 2 AND tb_amzOpenListingsLite.in_quantity <= 72)">
        <STYLE>BODY{background-color:mistyrose}
        .mg74{font-size:10px}
        .mg71{font-size:10px}
        .mg1{font-size:10px}
        .mg272{font-size:10px;font-weight:bold;text-decoration:none}
        .mg60{font-size:10px}
        </STYLE>
    </CFCASE>
    <CFCASE VALUE="60">
        <STYLE>BODY{background-color:Thistle}
        .mg74{font-size:10px}
        .mg71{font-size:10px}
        .mg1{font-size:10px}
        .mg272{font-size:10px}
        .mg60{font-size:10px;font-weight:bold;text-decoration:none}
        </STYLE>
    </CFCASE>
    <CFDEFAULTCASE></CFDEFAULTCASE>  
</CFSWITCH>


<CFQUERY NAME="q_nonSellingItems" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(0, 0, 0, 0)#">
    SELECT in_aceNumber, sm_price
    FROM  tb_amzOpenListingsLite         
    WHERE tb_amzOpenListingsLite.in_aceNumber LIKE '#URL.firstNumber#%'         
    ORDER BY #URLDecode(URL.orderBy)#
</CFQUERY>

<LINK REL="StyleSheet" HREF="styleSheet_admin.css" type="text/css">
<STYLE>
    .TD_topTable{padding:2}
    .TD_formTable{padding:5}
    .gray{color:gray}
    .formElements{font-size:11px;font-family:tahoma;width:50}
    .tiny{font-size:10px}
    TD{padding-right:5}
    HR{border:0}
</STYLE>
<SCRIPT>
function loadBottomAndRightFrames(thisAceNumber){
    top.frame_right.location.href = "http://catalog.amazon.com/abis/edit/DisplayLanding?sku=" + thisAceNumber;
    top.frame_bottom.location.href = "admin_amzPriceUpdates_bottom.cfm?aceNumber=" + thisAceNumber;
}
</SCRIPT>
<A HREF="test/test_amzLTL.html" TARGET="frame_top">special project: LTL </A><BR>
<A HREF="?firstNumber=1" CLASS="tiny"<CFIF URL.firstNumber IS "1" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 1</A>&nbsp;
<A HREF="?firstNumber=2" CLASS="tiny"<CFIF URL.firstNumber IS "2" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 2</A>&nbsp;
<A HREF="?firstNumber=3" CLASS="tiny"<CFIF URL.firstNumber IS "3" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 3</A>&nbsp;
<A HREF="?firstNumber=4" CLASS="tiny"<CFIF URL.firstNumber IS "4" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 4</A>&nbsp;
<A HREF="?firstNumber=5" CLASS="tiny"<CFIF URL.firstNumber IS "5" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 5</A>&nbsp;
<A HREF="?firstNumber=6" CLASS="tiny"<CFIF URL.firstNumber IS "6" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 6</A>&nbsp;
<A HREF="?firstNumber=7" CLASS="tiny"<CFIF URL.firstNumber IS "7" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 7</A>&nbsp;
<A HREF="?firstNumber=8" CLASS="tiny"<CFIF URL.firstNumber IS "8" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 8</A>&nbsp;
<A HREF="?firstNumber=9" CLASS="tiny"<CFIF URL.firstNumber IS "9" AND URL.orderBy EQ "in_aceNumber"> STYLE=font-weight:bold</CFIF> TITLE="Order by number">Set 9</A>
<HR>
<A HREF="?firstNumber=1&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "1" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 1</A>&nbsp;
<A HREF="?firstNumber=2&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "2" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 2</A>&nbsp;
<A HREF="?firstNumber=3&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "3" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 3</A>&nbsp;
<A HREF="?firstNumber=4&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "4" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 4</A>&nbsp;
<A HREF="?firstNumber=5&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "5" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 5</A>&nbsp;
<A HREF="?firstNumber=6&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "6" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 6</A>&nbsp;
<A HREF="?firstNumber=7&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "7" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 7</A>&nbsp;
<A HREF="?firstNumber=8&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "8" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 8</A>&nbsp;
<A HREF="?firstNumber=9&orderBy=sm_price%20DESC" CLASS="tiny"<CFIF URL.firstNumber IS "9" AND URL.orderBy EQ "sm_price DESC"> STYLE=font-weight:bold</CFIF> TITLE="Order by price, descending">Set 9</A>&nbsp;
<HR>


<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
            <TD ALIGN="right"></TD>
            <TD></TD>
            <TD>last updated</TD>
            <TD>employee</TD>
            <TD>original price</TD>
            <TD>new price</TD>
    <CFSET counter = 1>
    <CFLOOP QUERY="q_nonSellingItems" STARTROW="#thisStartRow#" ENDROW="#thisEndRow#">
    
        <CFQUERY NAME="q_updatedItem" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM  tb_amzUpdated 
            WHERE in_aceNumber = #q_nonSellingItems.in_aceNumber#
            AND dt_updated = (SELECT MAX(dt_updated)
                                    FROM  tb_amzUpdated 
                                    WHERE in_aceNumber = #q_nonSellingItems.in_aceNumber#
                             )
            <CFIF SESSION.masterGroup EQ "60">
            AND dt_updated < #DateAdd("D",-70 ,Now())#
            </CFIF>                                    
        </CFQUERY>
            
        
        <CFIF q_updatedItem.RecordCount GT 0>
            <CFSET lastUpdated = q_updatedItem.dt_updated>
            <CFSET employee    = q_updatedItem.vc_employee>
            <CFSET newPrice    = q_updatedItem.sm_newPrice>
        <CFELSE>
            <CFSET lastUpdated = "">
            <CFSET employee = "">
            <CFSET newPrice = "">
        </CFIF>
        
        <CFIF q_updatedItem.RecordCount GT 0>
            <CFOUTPUT>
                <TR>
                    <TD ALIGN="right">#counter#.)</TD>
                    <TD ALIGN="center"><A HREF="javascript:loadBottomAndRightFrames(#in_aceNumber#)" ONCLICK="this.style.backgroundColor = 'ffffc0';">#in_aceNumber#</A></TD>
                    <TD ALIGN="center">#DateFormat(lastUpdated,"m/dd/yy")#</TD>
                    <TD ALIGN="center">#employee#</TD>
                    <TD ALIGN="center">#DollarFormat(sm_price)#</TD>
                    <TD ALIGN="center">#DollarFormat(newPrice)#</TD>
                </TR>
            </CFOUTPUT>
            <CFSET counter = counter + 1>
        </CFIF>
    </CFLOOP>
    
Items in this set: 

            <CFSET counter = counter - 1>
<CFOUTPUT>#counter#</CFOUTPUT>

</TABLE>






























