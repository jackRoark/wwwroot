<!--- ==========================================================================

Template:           resizeImage.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/7/2004 

Description:        from T:\code\coldfusion\imaging\Quick and Dirty Way to get Image Dimensions - SitePoint ColdFusion Blog.mht

Notes:              
                        
=========================================================================== --->
<cfobject type="JAVA" action="Create" name="tk" class="java.awt.Toolkit">
<cfobject type="JAVA" action="Create" name="img" class="java.awt.Image">
<cfscript>
    img = tk.getDefaultToolkit().getImage("C:\buyHardwareSupplies\testSite\images\products\GIFs\288904.gif");
    width = img.getWidth();
    height = img.getHeight();
</cfscript>
<cfoutput>#width#<br>#height#</cfoutput>
 