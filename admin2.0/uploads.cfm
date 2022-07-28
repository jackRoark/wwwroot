<!--- 10/04/18 9:25A Thursday
remember that max upload size is set here as well as cf admin
and that only rar and csv are accepted --> correction: FILTERED in the file select dialog
also, there's  a MAXFILESELECT
--->

<CFINCLUDE TEMPLATE="/notPublic.inc">

<TITLE>Uploads</TITLE>
<STYLE>body { background-color: lightblue; }</STYLE>
<SCRIPT>
    function notifyOfError(STATUS, MESSAGE, FILENAME ){
        alert(STATUS + MESSAGE + FILENAME )
    }
</SCRIPT>
<CFIF Isdefined("form.FIELDNAMES")> 
    <CFFILE action = "upload" destination = "C:\Z\extractedCat2Cat1\" nameconflict="overwrite">
</CFIF>

<CFFILEUPLOAD <!--- 
    URL="" ---> 
    WIDTH="580" 
    TITLE="Uploads" 
    EXTENSIONFILTER="*.rar, *.csv" 
    UPLOADBUTTONLABEL="Upload to Cloud Now"
    PROGRESSBAR="true" <!--- 
    HEIGHT=""  --->
    MAXUPLOADSIZE="100" 
    MAXFILESELECT="4" <!--- 
    STYLE="" 
    BGCOLOR=""  --->
    ADDBUTTONLABEL="Add a File" 
    NAME="name_cffileupload1" <!--- 
    ONCOMPLETE=""  ---><!--- 
    this one keeps page from loading
    ONERROR="notifyOfErrorr(STATUS, MESSAGE, FILENAME )"
    this one is triggered when page loads
    ONERROR="alert('test')" --->
    CLEARBUTTONLABEL="Start Over" 
    DELETEBUTTONLABEL="Remove from List" 
    ALIGN="left" WMODE="window" 
    STOPONERROR="true" 
    HIDEUPLOADBUTTON="false"<!--- 
    ONUPLOADCOMPLETE="" --->>
    