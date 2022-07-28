<!--- ==========================================================================

Template:           largerImage.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/10/2004 

Description:        view larger image popup

Notes:              pass in thisImageVirtualPath
                        
=========================================================================== --->
<CFPARAM NAME="URL.title" DEFAULT="Buy Hardware Supplies" TYPE="string">
<CFIF NOT IsDefined("URL.WIDTH")>
    <CFLOCATION URL="http://uccplay.com5" ADDTOKEN="No">
</CFIF>

<CFOUTPUT>


<HTML>
<HEAD>
<TITLE>#URL.title# at BuyHardwareSupplies.com</TITLE>
    <CFINCLUDE TEMPLATE="headCommonContents.inc">
</HEAD>
<BODY ONLOAD="self.focus()">
<BR>
<DIV ALIGN="center">
    <DIV STYLE="background-color:black;width:#URL.width#;height:#URL.height#"><IMG SRC="#URL.path#" ALT="#URL.title#" BORDER="0" WIDTH="#URL.width#" HEIGHT="#URL.height#"></DIV>
    <BR>
    <A HREF="javascript:self.close()">(close)</A>
    <BR><BR>
</DIV>
</CFOUTPUT>
     <SPAN CLASS="footerCopyright">© Copyright 2004<CFIF Year(now()) GT 2004> - <CFOUTPUT>#Year(now())#</CFOUTPUT></CFIF> BuyHardwareSupplies.com.&nbsp; All rights reserved.<BR></SPAN> 
</BODY>
</HTML>