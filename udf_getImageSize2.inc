<!--- ==========================================================================

Template:           udf_getImageSize2.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/16/2004 

Description:        pass in imageNumber, maxWidth and maxHeight and new dimensions
                    are returned 

Notes:              from T:\code\coldfusion\imaging\Quick and Dirty Way to get Image Dimensions - SitePoint ColdFusion Blog.mht

                    seems to be a little faster than the one from the email
                    reply which doesn't use CFOBJECT (see udf_getImageSize.inc)
                    and doesn't throw an exception when image doesn't exist 
                    (returns a -1)
                    
                    to reduce:
                    1.) match longest side of original to its target
                    2.) find percent
                    3.) reduce remaining side by percent
                    
                    for froogle feed, which only needs path, use: 
                        arg_maxWidth = "froogleFeed" 
                        
=========================================================================== --->
<CFFUNCTION name="function_makeThumbnailDimensions" returnType="struct" access="public"> 
     
    <CFARGUMENT name="arg_aceNumber"    type="string" required="Yes">
    <CFARGUMENT name="arg_imageNumber"  type="string" required="Yes">
    <CFARGUMENT name="arg_maxWidth"     type="string" required="no" DEFAULT="100">
    <CFARGUMENT name="arg_maxHeight"    type="string" required="no" DEFAULT="100">
    
    <!---get paths of this image----------------------------------------------->
    <!---if newer, final method for new jpgs--->
    <CFIF (ARGUMENTS.arg_imageNumber IS "getNew") OR (ARGUMENTS.arg_imageNumber EQ ARGUMENTS.arg_aceNumber)><!---imageNumber = aceNumber if getNew and coming from 3.inc--->
        <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\newJPGs\" & Mid(ARGUMENTS.arg_aceNumber, "1", "2") & "\" & Trim(ARGUMENTS.arg_aceNumber) & ".jpg">
        <CFSET thisImageVirtualPath = "images/products/newJPGs/" & Mid(ARGUMENTS.arg_aceNumber, "1", "2") & "/" & Trim(ARGUMENTS.arg_aceNumber) & ".jpg">
        <CFSET thisImageType = "jpg">
    <CFELSE>                
            	<!---if I made a new image, the itm_graph_num exists in this table, which means that the image is to be gotten from the newImages directory using the aceNumber, but  --->
                <CFQUERY NAME="q_doesNewExist" DATASOURCE="#application.bhs_inventory1#">
                    SELECT *
                    FROM tb_newImages
                    WHERE ch_imageNumber = '#ARGUMENTS.arg_imageNumber#'
                </CFQUERY>
            	<CFIF q_doesNewExist.RecordCount GT 0>
                    <CFQUERY NAME="q_newImage" DATASOURCE="#application.bhs_inventory1#">
                        SELECT stk_num
                        FROM tb_detail
                        WHERE itm_graph_num = '#ARGUMENTS.arg_imageNumber#'
                    </CFQUERY>
                    <!---...for images assigned to more than one item, are to be gotten from image number --->
                    <CFIF q_newImage.RecordCount GT 1>
                        <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\newJPGs\" & ARGUMENTS.arg_imageNumber & ".jpg">
                        <CFSET thisImageVirtualPath = "images/products/newJPGs/" & ARGUMENTS.arg_imageNumber & ".jpg">
                    <CFELSE>
                        <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\newJPGs\" & Trim(q_newImage.stk_num) & ".jpg">
                        <CFSET thisImageVirtualPath = "images/products/newJPGs/" & Trim(q_newImage.stk_num) & ".jpg">
                    </CFIF>
                    <CFSET thisImageType = "jpg">
                <CFELSEIF (Mid(ARGUMENTS.arg_imageNumber, "1", "1") IS "1") OR (Mid(ARGUMENTS.arg_imageNumber, "1", "1") IS "2")>
                    <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\GIFs\" & ARGUMENTS.arg_imageNumber & ".gif">
                    <CFSET thisImageVirtualPath = "images/products/GIFs/" & ARGUMENTS.arg_imageNumber & ".gif">
                    <CFSET thisImageType = "gif">
                <CFELSE>
                    <CFSET thisImagePhysicalPath = application.webrootPhysicalPath & "images\products\JPGs\" & Mid(ARGUMENTS.arg_imageNumber, "1", "2") & "\" & Mid(ARGUMENTS.arg_imageNumber, "3", "2") & "\" & ARGUMENTS.arg_imageNumber & ".JPG">
                    <CFSET thisImageVirtualPath = "images/products/JPGs/" & Mid(ARGUMENTS.arg_imageNumber, "1", "2") & "/" & Mid(ARGUMENTS.arg_imageNumber, "3", "2") & "/" & ARGUMENTS.arg_imageNumber & ".JPG">
                    <CFSET thisImageType = "jpg">
                </CFIF>
    </CFIF>

    <CFIF (ARGUMENTS.arg_maxWidth NEQ "froogleFeed")>
        <!---<CFOUTPUT>#thisImageVirtualPath#<BR>#thisImagePhysicalPath#</CFOUTPUT>--->
        <cfobject type="JAVA" action="Create" name="tk" class="java.awt.Toolkit">
        <cfobject type="JAVA" action="Create" name="img" class="java.awt.Image">
        <cfscript>
            img = tk.getDefaultToolkit().getImage("#thisImagePhysicalPath#");
            width = img.getWidth();
            height = img.getHeight();
        </cfscript><!---
        <CFDUMP VAR="#width#">--->
        <!---A "-1" is returned when no image exists--->
        <CFIF width NEQ -1>
            <CFSET originalWidth = width> 
            <CFSET originalHeight = height>
            <CFSET maxWidth = #ARGUMENTS.arg_maxWidth#> 
            <CFSET maxHeight = #ARGUMENTS.arg_maxHeight#> 
      
            <!---if original is smaller than thumb, don't change size--->
            <CFIF originalWidth LT maxWidth AND originalHeight LT maxHeight>
                <CFSET newWidth = originalWidth>
                <CFSET newHeight = originalHeight>
                <CFSET wasReduced = false>
            
            <CFELSEIF originalWidth GT originalHeight>
                <!---match longest side of original to its target--->
                <CFSET newWidth = maxWidth>
                <!---find percent--->
                <CFSET percent = newWidth / originalWidth>
                <!--- reduce remaining side by percent--->
                <CFSET newHeight = originalHeight * percent>
                <CFSET wasReduced = true>
            <CFELSE>
                <CFSET newHeight = maxHeight>
                <CFSET percent = newHeight / originalHeight>
                <CFSET newWidth = originalWidth * percent>
                <CFSET wasReduced = true>
            </CFIF>
            
            <CFSET imageInfo = StructNew()> 
            <CFSET imageInfo.newWidth = Round(newWidth)>
            <CFSET imageInfo.newHeight = Round(newHeight)>
            <CFSET imageInfo.isReduced = wasReduced>
            <!---for popup--->
            <CFSET imageInfo.originalWidth = originalWidth>
            <CFSET imageInfo.originalHeight = originalHeight>     
        <CFELSE>
            <CFSET imageInfo.newWidth = "none"> 
            <CFSET imageInfo.newHeight = "none">
            <CFSET imageInfo.isReduced = false>
        </CFIF>
    </CFIF>
                  
    <CFSET imageInfo.virtualPath = thisImageVirtualPath>
    <CFSET imageInfo.type = thisImageType>

    <CFRETURN imageInfo> 

</CFFUNCTION>