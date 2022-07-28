<!--- 
FUCKIT starts it as system instead of administrator. running as system doesn't 
do shit. prolly don't even need it as long as it stays running as administrator
 --->

<CFOUTPUT>#rand()#</CFOUTPUT><CFEXECUTE 
    NAME     ="c:\WINDOWS\system32\WindowsPowerShell\v1.0\powershell.exe" 
    ARGUMENTS="/c Z:\cats\BHS\SOL\resetGDonServer.bat" 
    TIMEOUT  ="20">
</CFEXECUTE>
    