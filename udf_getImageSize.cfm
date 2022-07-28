<!--- ==========================================================================

Template:           udf_getImageSize.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        passing in path of image to get width and height

Notes:              ----- Original Message ----- 
                    From: "Benoit Hediard" <ben@benorama.com>
                    To: "'Tony Bilbao'" <tony@tonybilbao.com>
                    Sent: Thursday, July 08, 2004 4:08 AM
                    Subject: RE: ijGetType, ijGetHeight, ijGetWidth
                    
                    to reduce:
                    match longest side of original to its target
                    find percent
                    reduce remaining side by percent
                    
                    **trying to see if a udf is faster than a cfc**

                        
=========================================================================== ---><!---
<CFCOMPONENT>--->
    <CFFUNCTION name="function_makeThumbnailDimensions" access="public"> 
         
        <CFARGUMENT name="arg_fileLocation"  type="string" required="no">
        <CFARGUMENT name="arg_maxWidth"  type="string" required="no">
        <CFARGUMENT name="arg_maxHeight" type="string" required="no">
        
        <CFTRY>
            <CFSET jFileIn = createObject("java","java.io.File").init("#ARGUMENTS.arg_fileLocation#")> 
                 
            <CFSET imageInfo = StructNew()> 
            <CFSET ImageObject = createObject("java","javax.imageio.ImageIO").read(jFileIn)> 
             
            <CFSET originalWidth = ImageObject.getWidth()> 
            <CFSET originalHeight = ImageObject.getHeight()>
            <CFSET maxWidth = #ARGUMENTS.arg_maxWidth#> 
            <CFSET maxHeight = #ARGUMENTS.arg_maxHeight#> 
      
            <!---if original is smaller than thumb, don't change size--->
            <CFIF originalWidth LT maxWidth AND originalHeight LT maxHeight>
                <CFSET newWidth = originalWidth>
                <CFSET newHeight = originalHeight>
                <CFSET imageInfo.isReduced = false>
            
            <CFELSEIF originalWidth GT originalHeight>
                <!---match longest side of original to its target--->
                <CFSET newWidth = maxWidth>
                <!---find percent--->
                <CFSET percent = newWidth / originalWidth>
                <!--- reduce remaining side by percent--->
                <CFSET newHeight = originalHeight * percent>
            <CFELSE>
                <CFSET newHeight = maxHeight>
                <CFSET percent = newHeight / originalHeight>
                <CFSET newWidth = originalWidth * percent>
            </CFIF>
            
            <CFSET imageInfo.newWidth = Round(newWidth)>
            <CFSET imageInfo.newHeight = Round(newHeight)>
            <CFSET imageInfo.isReduced = true>
            <!---for popup--->
            <CFSET imageInfo.originalWidth = originalWidth>
            <CFSET imageInfo.originalHeight = originalHeight>
         
            <CFCATCH>
                <CFSET imageInfo.newWidth = "none"> 
                <CFSET imageInfo.newHeight = "none">
                <CFSET imageInfo.isReduced = false>
            </CFCATCH>
            
        </CFTRY>
        
        <CFRETURN imageInfo> 
    
    </CFFUNCTION>  <!---
</CFCOMPONENT>--->
