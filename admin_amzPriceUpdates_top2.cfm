<!--- ==========================================================================

Template:           admin_amzPriceUpdates2.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               10/31/2005  

Description:        

Notes:              this time using q of q 
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc"><!---
<CFSETTING requestTimeOut = "1800">--->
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



<!--111----sku, qty, livePrice, ASIN --->
<CFQUERY NAME="q_liveItems" DATASOURCE="#application.bhs_inventory1#" CACHEDWITHIN="#CreateTimeSpan(1, 0, 0, 0)#">
    SELECT *
    FROM  tb_amzOpenListingsLite
    WHERE <!---in_quantity = 84
    AND---> sm_price > 9.99
    AND in_aceNumber LIKE '[#URL.firstNumber#]%'         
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
            <TD>quantity</TD>
            <TD>price</TD>
<CFSET counter = 1>
<CFOUTPUT QUERY="q_liveItems">
            <TR>
                <TD ALIGN="right">#counter#.)</TD>
                <TD ALIGN="center"><A HREF="javascript:loadBottomAndRightFrames(#in_aceNumber#)" ONCLICK="this.style.backgroundColor = 'ffffc0';">#in_aceNumber#</A></TD>
                <TD ALIGN="center">#in_quantity#</TD>
                <TD ALIGN="center">#DollarFormat(sm_price)#</TD>
            </TR>
        <CFSET counter = counter + 1>
</CFOUTPUT>
    
Items in this set: 
<CFSET counter = counter - 1>
<CFOUTPUT>#counter#</CFOUTPUT>

</TABLE>






























