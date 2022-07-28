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
    SELECT *
    FROM tb_sellerCentral_live
    WHERE sku NOT IN (
        SELECT stk_num
        FROM tb_detail
    )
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
    top.frame_right.location.href = "http://sellercentral.amazon.com/gp/ezdpc-gui/inventory-status/status.html";
    top.frame_bottom.location.href = "admin_amzPriceUpdates_bottom.cfm?aceNumber=" + thisAceNumber;
}

            function copyToClipBoard(thisObject){
                thisObject.innerText = thisObject.value;
                thisValue = thisObject.createTextRange();
                thisValue.execCommand("Copy");
                thisObject.style.backgroundColor = 'FFFFCC';
            }
            function selectThis(thisObject){
                thisObject.select();
            }
</SCRIPT>
        <STYLE>INPUT{font-family:verdana;font-size:11px;background-color:white;width:65}</STYLE>
<A HREF="admin_amzPriceUpdates_topHome.cfm">home</A><BR><BR>
Special Project:<BR>
delete from amz what has been canceled deleted (cd) in bhs<BR><BR>



<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
            <TD ALIGN="right">
            </TD>
            <TD>SKU</TD>
            <TD>ASIN</TD>
            <TD>quantity</TD>
            <TD>price</TD>

            <CFOUTPUT QUERY="q_nonSellingItems">
                <TR>
                    <TD ALIGN="right">#q_nonSellingItems.CurrentRow#.)</TD>
                    <TD ALIGN="center"><INPUT VALUE="#sku#" STYLE="font-size" ONCLICK="copyToClipBoard(this);loadBottomAndRightFrames(#sku#)"></TD>
                    <TD ALIGN="center">#asin#</TD>
                    <TD ALIGN="center">#quantity#</TD>
                    <TD ALIGN="center">#DollarFormat(price)#</TD>
                </TR>
            </CFOUTPUT>
    
Items in this set: 

<CFOUTPUT>#q_nonSellingItems.RecordCount#</CFOUTPUT><BR>

</TABLE>






























