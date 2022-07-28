<!--- ==========================================================================

   Template:    
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    
       Date:    1/27/19 6:40A Sunday

Description:    to see what images are live for this sku
               
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFPARAM NAME="vc_sku" TYPE="string" DEFAULT="12354" MAXLENGTH="13">

<FORM method="post">
    <!--- will be polulated by form.sku if it exists, otherwise, it takes cfparam --->
    <INPUT type="text"   name="vc_sku"      value="<CFOUTPUT>#vc_sku#</CFOUTPUT>" ONCLICK="this.select()">
    <INPUT type="submit" name="displayLiveImagesOfSku" value="displayLiveImagesOfSku">
</FORM>
<CFIF IsDefined("FORM.displayLiveImagesOfSku")>

    <CFQUERY NAME="q_imageList" DATASOURCE="#application.bhs_inventory1#">
        SELECT vc_size, ch_date, vc_name, vc_sku  
        FROM tb_liveImages 
        WHERE vc_sku = '#FORM.vc_sku#' 
        ORDER BY vc_name ASC
    </CFQUERY>
    <CFDUMP VAR="#q_imageList#" EXPAND="yes">
    <CFOUTPUT query="q_imageList">
        <IMG src="http://assets.zuhof.com/#vc_name#" style="height: 150" ALT="#vc_name#" TITLE="#vc_name#"><BR>        
    </CFOUTPUT>
    <CFOUTPUT query="q_imageList">
        <IMG src="http://assets.zuhof.com/#vc_name#" ALT="#vc_name#" TITLE="#vc_name#"><BR>        
    </CFOUTPUT>

<CFELSE>
    nothing submited yet
</CFIF>

