<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFDIRECTORY ACTION="LIST" DIRECTORY="E:\sites\tonyBilbao\FTPnotSepal\Images" NAME="fileList_radioHead">

<CFOUTPUT QUERY="fileList_radioHead">
    <CFSET sku = Left(fileList_radioHead.name,  7)>
     #fileList_radioHead.CurrentRow#) 
    <A HREF="http://buyhardwaresupplies.com/admin_hotsheetsProcessingNW.cfm?FIELDNAMES=TEXT_CHANGEDNUMBER&TEXT_CHANGEDNUMBER=#sku#" TARGET="win_cnNW" ONCLICK="this.style.backgroundColor = 'ffffc0';">#sku#</A>
    &nbsp;&nbsp;&nbsp;
</CFOUTPUT>


    
    
    <CFLOOP LIST="#fileList_radioHead#" INDEX="i">
        
        <CFSET thisImageName = fileList_radioHead.name>
        <CFSET sku = Left(fileList_radioHead.name,  7)>
        <CFSET dir_read    = "E:\sites\tonyBilbao\FTPnotSepal\Images\" & >
        <CFSET dir_write    = "E:\sites\buyHardwareSupplies\testSite\images\products\newJPGs\">
        
            <CFOUTPUT>
                <CFSET fullDirectoryUpload = dir_write & Mid(thisImageName, "1", "2") & "\" & thisImageName>
                <CFSET thisAceNumber = Reverse(RemoveChars(Reverse(thisImageName),1,4))>
                <CFFILE ACTION="MOVE" SOURCE="" DESTINATION="#fullDirectoryUpload#" NAMECONFLICT="OVERWRITE">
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
    </CFLOOP>