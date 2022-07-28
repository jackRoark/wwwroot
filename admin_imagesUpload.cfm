<!--- ==========================================================================

Template:           admin_imagesUpload.cfm  
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/9/2005 

Description:        to make live new images that have been saved locally 

Notes:              list images in directory 
                    loop through list
                    define where each will go
                    upload each one
                    move it to "done" folder 
                    
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFPARAM NAME="URL.howManyAtAtime" DEFAULT="12" TYPE="numeric">

<CFIF Find("192.168.1.50", CGI.SERVER_NAME) GT 0>
    <CFSET dir_write    = "C:\buyHardwareSupplies\testSite\images\products\newJPGs\">
    <CFSET theLocalImagesFolder = "testRead\\">
<!---alex--->    
<CFELSE>
    <CFSET dir_write    = "E:\sites\buyHardwareSupplies\testSite\images\products\newJPGs\">
    <CFSET theLocalImagesFolder = "BHS Images\\">
</CFIF>                   

                      <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1">

<CFIF IsDefined("FORM.submit_uploadImages")>
    <CFSET counter = 1>
    <CFLOOP LIST="#FORM.Fieldnames#" INDEX="i">
        
        <CFSET thisImageName = i>
        <CFSET thisImageTempFile = Evaluate("FORM." & i)>
        <!---skip the submit button field  --->
        <CFIF i NEQ "submit_uploadImages" AND thisImageTempFile NEQ "">
            <CFOUTPUT>
                <CFSET fullDirectoryUpload = dir_write & Mid(thisImageName, "1", "2") & "\" & thisImageName>
                <CFSET thisAceNumber = Reverse(RemoveChars(Reverse(thisImageName),1,4))>
                <CFFILE ACTION="UPLOAD" FILEFIELD="#i#" DESTINATION="#fullDirectoryUpload#" NAMECONFLICT="OVERWRITE">
                #counter#.)  
                <CFIF CFFILE.FileWasSaved EQ "YES">
                    #CFFILE.ServerFile# <SPAN STYLE="color:green">was uploaded!<BR>
                     <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#thisAceNumber#" TARGET="_blank" STYLE="color:green" TITLE="Click here to see it on the live site.">You should see it below:</A></SPAN><BR>
                    <CFQUERY NAME="u_imageNumber" DATASOURCE="#application.bhs_inventory1#">
                        UPDATE tb_detail
                        SET itm_graph_num = 'getNew'
                        WHERE stk_num = '#thisAceNumber#'                        
                    </CFQUERY>
                <CFELSE>
                    #i# <SPAN STYLE="color:red">This one did <B>NOT</B> work! Tell Tony! (Do not bring it down to "BHS Images - LIVE" yet)
                    <CFIF CFFILE.FileExisted EQ "Yes">
                        It's already live! <A HREF="http://www.buyhardwaresupplies.com/?t=5&itemNumber=#thisAceNumber#" TARGET="_blank" STYLE="color:red" TITLE="Click here to see it on the live site.">You should see it below:</A>
                    <CFELSE>
                        (I don't know why.)
                    </CFIF>
                    </SPAN><BR>
                </CFIF>
                <TR>
                    <TD>
                      #counter#.) #i#:<BR>
                    <IMG SRC="images/products/newJPGs/#Mid(thisImageName, "1", "2")#/#thisImageName#" BORDER="0"><HR>
                </TD>	</TR>
                <CFSET counter = counter + 1>
            </CFOUTPUT>
        <CFELSE>
        </CFIF>
    </CFLOOP>
        <B STYLE="color:brown">Now do Step 4 and Step 5!</B>
</CFIF> 

</TABLE>
<TITLE>Upload Images</TITLE>
<STYLE>
    BODY, TD,input{font-family:tahoma;font-size:11px}
    BODY{background-color:aliceblue}
</STYLE>
<SCRIPT>
function saveImageNumber(thisObject){
    if(thisObject != ''){
        thisID = thisObject.id;
        thisValue = document.getElementById(thisID).value;
        thisValueSplit = thisValue.split("<CFOUTPUT>#theLocalImagesFolder#</CFOUTPUT>");
        thisFileNameOnly = thisValueSplit[1];    
        thisNewName = thisFileNameOnly;
        if(thisNewName.length != 9 && thisNewName.length != 11){
            alert("Hey, what are you trying to do?  There\'s something wrong with this filename: " + thisNewName + "\nRename it and try again!")
            
        }    
        document.getElementById(thisID).name = thisNewName;
        //alert(thisName);
    }
}
</SCRIPT>
<BODY>
<FORM ENCTYPE="multipart/form-data" METHOD="post">
   
        <CFLOOP INDEX="i" FROM="1" TO="#URL.howManyAtAtime#" STEP="1">
        <CFIF i LT 10> </CFIF>
        <CFOUTPUT>        
            <CFIF i LT 10>&nbsp;&nbsp;</CFIF>#i# <INPUT TYPE="file" NAME="#i#" ID="#i#" STYLE="width:500"  onChange="saveImageNumber(this)">     #i# <BR>  
            <INPUT TYPE="hidden" NAME="hidden#i#" ID="hidden#i#" VALUE="">      
        </CFOUTPUT>
    </CFLOOP>
    <INPUT TYPE="Submit" NAME="submit_uploadImages" VALUE="Upload Images Now" ONCLICK="this.value='Please wait.  Don\'t click again!';">
</FORM>
    
<CFQUERY NAME="c_totalImages" DATASOURCE="#application.bhs_inventory1#">
    SELECT COUNT(*) AS totalGetNew
    FROM tb_detail
    WHERE itm_graph_num = 'getNew'                    
</CFQUERY>

Total images uploaded: <CFOUTPUT>#c_totalImages.totalGetNew#</CFOUTPUT>
</BODY>