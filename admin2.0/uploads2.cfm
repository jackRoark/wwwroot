<!--- ==========================================================================

   Template:    \rakuten2.0\uploads2.cfm 
       from:    \admin2.0\uploads.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak 2.0
       Date:    3/10/20 1:41P Tuesday 

Description:    upload cat1, cat2, rakLiveMinimal, sol
                
      Notes:    uploads.com was deprecated bcause it was flash
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">

<STYLE>
   TABLE{border-collapse: collapse;}
   TD   {padding:4;font-family:tahoma;font-size:11px;border:1px solid gray}
</STYLE>

<CFIF isdefined("form.submit")> 
    <CFFILE action="uploadall" destination="c:\z\extractedCat2Cat1\" nameconflict="overwrite"> 
    all set.



<CFELSE>     
    <CFFORM action="#cgi.script_name#" enctype="multipart/form-data"> 
        <TABLE>
            <TR>
                <TD align="center" colspan="3">
                    <B style="font-size:17">UPLOADS 2</B></TD>
            </TR>
            <TR>
                <TD>1.) </TD>
                <TD>
                    \googleDrive\BHS\Category2\<B>archive_cat2.rar</B></TD>
                <TD>
                    <cfinput type="file" name="name_cat2" value="asdf" title="asdfdd"></TD>
            </TR>
            <TR>
                <TD>2.) </TD>
                <TD>
                    \googleDrive\BHS\Category1\<B>archive_cat1.rar</B></TD>
                <TD>
                    <cfinput type="file" name="name_cat1"></TD>
            </TR>
            <TR>
                <TD>3.) </TD>
                <TD>
                    \googleDrive\BHS\SOL\<B>sol.csv</B></TD>
                <TD>
                    <cfinput type="file" name="name_sol"></TD>
            </TR>
            <TR>
                <TD align="center" colspan="3">
                    <cfinput type="submit" name=" submit" value="Upload to Cloud Now"> </TD>
            </TR>
        </TABLE>
    </CFFORM>
</CFIF> 



<!--- 
some other time: (hide default button to use a custom one)
https://stackoverflow.com/questions/1944267/how-to-change-the-button-text-of-input-type-file
<input type="button" id="loadFileXml" value="loadXml" onclick="document.getElementById('file').click();" />
<input type="file" style="display:none;" id="file" name="file"/> --->