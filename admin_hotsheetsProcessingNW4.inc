<!--- ==========================================================================

Template:           admin_hotsheetsProcessingNW4.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               5/18/2006 

Description:        upload image 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFQUERY name="q_detail" datasource="#application.bhs_inventory1#">
    SELECT *
    FROM tb_detail
    WHERE stk_num = '#FORM.hidden_aceNumber#'
</CFQUERY>


<SCRIPT>
    function validateImage(){
        if(!isNotBlank(document.form_uploadImage.file_image.value)){
            alert("You skipped Step 4!");
            return false;
        }else{
            return true;
        }
    }
</SCRIPT>    



<CFOUTPUT>
    <BR><BR><B STYLE="color:green">Current image for #FORM.hidden_aceNumber#:</B><BR><BR>
    
    
<CFIF Trim(q_detail.itm_graph_num) NEQ "">
    <CFSET rv_newWidthOrHeight = function_makeThumbnailDimensions(q_detail.stk_num,q_detail.itm_graph_num,"300","200")>
    <CFIF rv_newWidthOrHeight.newHeight IS "none">
        <DIV ALIGN="center" STYLE='width:100;height:150;font-family:"MS Sans Serif";font-size:10px;border:1px solid gray';color:gray><BR><BR>Image<BR><BR><BR><!---<A HREF="javascript:void(0)" CLASS="link">(more info)</A>---></DIV><BR>
    <CFELSE>
        <DIV STYLE="background-color:black;width:#rv_newWidthOrHeight.newWidth#;height:#rv_newWidthOrHeight.newHeight#" ALIGN="center"><IMG SRC="#rv_newWidthOrHeight.virtualPath#" ALT="" BORDER="0" WIDTH="#rv_newWidthOrHeight.newWidth#" HEIGHT="#rv_newWidthOrHeight.newHeight#"></DIV>
    </CFIF>
<CFELSE>
    
        <IMG SRC="http://www.buyhardwaresupplies.com/images/products/newJpgs/#Left(FORM.hidden_aceNumber,2)#/#FORM.hidden_aceNumber#.jpg" BORDER="0">
        <CFQUERY NAME="u_imageNumber" DATASOURCE="#application.bhs_inventory1#">
            UPDATE tb_detail
            SET itm_graph_num = 'getNew'
            WHERE stk_num = '#FORM.hidden_aceNumber#'                        
        </CFQUERY>
    
</CFIF>
    
    
    
    
    <FORM NAME="form4" METHOD="post">
        <INPUT TYPE="Hidden" NAME="hidden_noChangesImage">
        <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#FORM.hidden_aceNumber#">
        <INPUT TYPE="Submit" VALUE="ok as is">    
    </FORM>
    <HR>
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0">
        <TR>
            <TD ALIGN="center" COLSPAN="2">
                <B>Upload image for #FORM.hidden_aceNumber#</B><BR><BR></TD>	
        </TR>
        <TR>
            <TD STYLE="padding-right:5">    
                If the image is NOT saved on your hard drive:
                <OL>
                	<LI>find new image, enlarge it, and move it to the right side of your screen
                	<LI><A HREF="##" ONCLICK="popWindow_writesToOpener('admin_hotsheetsProcessingNW4b.cfm','win_imageUpload','600','400','10','5','yes') ">pop open</A> new small window</LI>
                    <LI>drag new image into the  small window and copy the url</LI>
                	<LI>paste the url below</LI>
                	<LI>click "upload"</LI>
                </OL></TD>
            <TD STYLE="color:999999;border-left:1px solid ##999999;padding-left:15" VALIGN="top"> 
                If the image is already saved on your hard drive:
                <OL>
                	<LI>click "Browse" to find the image</LI>
                	<LI>click "upload"</LI>
                </OL></TD>	
        </TR>
    </TABLE>
    <FORM NAME="form_uploadImage" ENCTYPE="multipart/form-data" METHOD="post" ONSUBMIT="return validateImage()">
        <INPUT TYPE="file" NAME="file_image" STYLE="width:400"ONCLICK="<!--- document.getElementById('id_upload').disabled = false;--->document.getElementById('id_upload').value = 'Upload';">
        <INPUT TYPE="Submit" NAME="submit_uploadImages" VALUE="Upload" ONCLICK="this.value='Please wait.  Don\'t click again!'<!---;this.disabled = true--->" ID="id_upload">
        <INPUT TYPE="Hidden" NAME="hidden_aceNumber" VALUE="#FORM.hidden_aceNumber#">
    </FORM>
</CFOUTPUT>
<HR>

    <CFSET bullets          = getBullets(FORM.hidden_aceNumber)>
    <CFSET firstBullet      = bullets.firstBullet>
<CFOUTPUT QUERY="q_detail">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="position:absolute"><TR><TD>
    <form style="margin-bottom:0;" method="get" action="http://amazon.com/gp/search/ref=br_ss_hs/" TARGET="_blank" name="searchBrick">
    <input type="hidden" name="platform" value="gurupa" />
    <input  type="hidden" name="url" value="index=blended">
    <input type="hidden" id="twotabsearchtextbox" name="keywords" value="#mfr_num#" size="25" style="width:100%" />
    <INPUT TYPE="image" SRC="asdf" WIDTH="1" HEIGHT="1">
    </form>
    <form style="margin-bottom:0;" method="get" action="http://amazon.com/gp/search/ref=br_ss_hs/" TARGET="_blank" name="searchBrick2">
    <input type="hidden" name="platform" value="gurupa" />
    <input  type="hidden" name="url" value="index=blended">
    <input type="hidden" id="twotabsearchtextbox" name="keywords" value="#upc#" size="25" style="width:100%" />
    <INPUT TYPE="image" SRC="asdf" WIDTH="1" HEIGHT="1">
    </form>
</TD></TR></TABLE>
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0"><TR>
<TD><B STYLE="color:green">find new image on:</B><BR>
<BR>
<B STYLE="font-size:10px">acehardware.com</B>
<A HREF="javascript:popWindow_writesToOpener('http://www.acehardware.com/search/index.jsp?kwCatId=&kw=#stk_num#&origkw=#stk_num#','win_imageAcehardware','600','800','600','5','no','yes')">by SKU (#stk_num#)</A><BR>
<B STYLE="font-size:10px">acehardware.com</B>
<A HREF="javascript:popWindow_writesToOpener('http://www.acehardware.com/search/index.jsp?kwCatId=&kw=#mfr_num#&origkw=#mfr_num#','win_imageAcehardware','600','800','600','5','no','yes')">by MFG (#mfr_num#)</A><BR><!---
<B STYLE="font-size:10px">acehardware.com</B>
<A HREF="javascript:popWindow_writesToOpener('http://www.acehardware.com/search/index.jsp?kwCatId=&kw=#HTMLEditFormat(firstBullet)#&origkw=#HTMLEditFormat(firstBullet)#','win_imageAcehardware','600','800','600','5','no','yes')">by Desc (#firstBullet#)</A><BR>--->
<BR>
<B STYLE="font-size:10px">amazon</B>
<A HREF="javascript:document.searchBrick2.submit()">by UPC (#upc#)</A><BR>
<B STYLE="font-size:10px">amazon</B>
<A HREF="javascript:document.searchBrick.submit()">by MFG (#mfr_num#)</A><BR>
<BR>
<B STYLE="font-size:10px">froogle</B>    
<A HREF="javascript:popWindow_writesToOpener('http://froogle.google.com/froogle?q=#upc#','win_imageFroogle','600','800','600','5','no','yes')">by UPC (#upc#)</A><BR>
<B STYLE="font-size:10px">froogle</B>    
<A HREF="javascript:popWindow_writesToOpener('http://froogle.google.com/froogle?q=#mfr_num#','win_imageFroogle','600','800','600','5','no','yes')">by MFG (#mfr_num#)</A><BR><!---
<B STYLE="font-size:10px">froogle</B>    
<A HREF="javascript:popWindow_writesToOpener('http://froogle.google.com/froogle?q=#HTMLEditFormat(firstBullet)#','win_imageFroogle','600','800','600','5','no','yes')">by Desc (#firstBullet#)</A><BR>--->
<BR>
<B STYLE="font-size:10px">google</B>
<A HREF="javascript:popWindow_writesToOpener('http://images.google.com/images?q=#upc#','win_imageFroogle','600','800','600','5','no','yes')">by UPC (#upc#)</A><BR>
<B STYLE="font-size:10px">google</B>
<A HREF="javascript:popWindow_writesToOpener('http://images.google.com/images?q=#mfr_num#','win_imageFroogle','600','800','600','5','no','yes')">by MFG (#mfr_num#)</A><BR><!---
<B STYLE="font-size:10px">google</B>
<A HREF="javascript:popWindow_writesToOpener('http://images.google.com/images?q=#HTMLEditFormat(firstBullet)#','win_imageFroogle','600','800','600','5','no','yes')">by Desc (#firstBullet#)</A><BR>--->
<BR>    
<B STYLE="font-size:10px">polsteins.com</B>
<A HREF="javascript:popWindow_writesToOpener('http://polsteins.com/','win_aceimagesolutions','600','800','600','5','no','yes')">enter either the UPC or the MFG by hand</A><BR>
<BR>    
<B STYLE="font-size:10px">aceimagesolutions.com</B>
<A HREF="javascript:popWindow_writesToOpener('http://www.aceimagesolutions.com','win_aceimagesolutions','600','800','600','5','no','yes')">enter info by hand</A><BR></TD>	
<TD VALIGN="top">
    <DIV STYLE="border:1px solid gray;background-color:wheat;font-size:10px;padding:3;color:red;font-weight:bold">NEW RULE: If only one UPC on Acenet -- use image from Acenet. (Don't search for others.)</DIV><BR>
    <DIV STYLE="border:1px solid gray;background-color:wheat;font-size:10px;padding:3">If more than one UPC on Acenet, don't trust image on Acenet.</DIV><BR>
    <DIV STYLE="border:1px solid gray;background-color:wheat;font-size:10px;padding:3">If Amz by UPC image is the same as Amz by MFG image, then that is definitely the correct image.</DIV><BR>
    <DIV STYLE="border:1px solid gray;background-color:wheat;font-size:10px;padding:3">When the description says "ACE", the image usually has to be from Acenet.</DIV></TD>
</TR></TABLE>
</CFOUTPUT> 