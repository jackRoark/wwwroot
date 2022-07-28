    <CFFILE action="read" file="C:\Z\extractedCat2Cat1\error_cat2_noBullshit.txt" variable="var_errorFile">
    <CFIF Find("Row",var_errorFile) EQ true>
        <H5>ERROR! TELL TONY!</H5>
    <CFELSE>
        no error
    </CFIF>   
    <CFOUTPUT><pre>#var_errorFile#</pre></CFOUTPUT><BR>