<!--- ==========================================================================

   Template:    authorization_basic.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:     

Description:    for the Authorization header where it starts with "Basic"
                
      Notes:    <CFHTTPPARAM TYPE="header" NAME="Authorization" VALUE="#thisAuthorization#">
                    
=========================================================================== --->
<CFSET thisClientID             = "jackroar-atmansio-PRD-ddf6191d9-a4b4a585">
<CFSET thisClientSecret         = "PRD-df6191d9890b-650e-4de1-b2e6-3dd2">
<CFSET thisOauthCredentials     = thisClientID & ":" &  thisClientSecret>
<CFSET thisOauthCredentials_B64 = ToBase64(thisOauthCredentials)>
<CFSET thisAuthorization        = "Basic " & thisOauthCredentials_B64>