<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFQUERY NAME="q_referers" DATASOURCE="#application.bhsMarketing1#">
    SELECT * 
    FROM tb_referer
    ORDER BY dt_dateReferer DESC
</CFQUERY>

<TITLE>BHS Admin</TITLE>
<STYLE>
TD{font-family:tahoma,arial;font-size:11px;padding:3}
</STYLE>

<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
<TR>
	<TD>id</TD>
	<TD>date</TD>
	<TD>company</TD>
	<TD>search terms</TD>
	<TD>referer (myself if blank?)</TD>
</TR>

<CFOUTPUT QUERY="q_referers">

<TR <CFIF CurrentRow MOD 3> bgcolor="aliceblue"</CFIF>>
	<TD>#pk_refererID#</TD>
	<TD>#DateFormat(dt_dateReferer, "mm/dd/yy")#, #TimeFormat(dt_dateReferer, "hh:mm")#</TD>
	<TD ALIGN="center">
        <CFSWITCH EXPRESSION="#vc_marketingCompany#">
            <!---yahoo product submit--->
            <CFCASE VALUE="1">
                yahoo
            </CFCASE>
            <!---froogle--->
            <CFCASE VALUE="2">
                froogle
            </CFCASE>
            <!---google adwords--->
            <CFCASE VALUE="3">
                google
            </CFCASE>
            <!---bizrate--->
            <CFCASE VALUE="4">
                bizrate
            </CFCASE>
            <!---shopping.com --->
            <CFCASE VALUE="5">
                shopping.com
            </CFCASE>
            <!---priceGrabber--->
            <CFCASE VALUE="6">
                priceGrabber
            </CFCASE>
            <CFDEFAULTCASE>
                ?
            </CFDEFAULTCASE>
        </CFSWITCH></TD>
	<TD>#vc_searchTerms#</TD>
	<TD><A HREF="#vc_referer#" TARGET="_blank">#vc_referer#</A></TD>
</TR>

</CFOUTPUT>


</TABLE>
