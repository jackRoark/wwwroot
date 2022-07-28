    <CFFILE action="read" file="C:\Z\extractedCat2Cat1\error_cat2_noBullshit.txt" variable="var_errorFile">
    <CFIF Len(var_errorFile) GT 1>
        <H5>ERROR! TELL TONY!</H5>
    <CFELSE>
        no error?
    </CFIF>   
    <CFOUTPUT><pre>#var_errorFile#</pre></CFOUTPUT><BR>