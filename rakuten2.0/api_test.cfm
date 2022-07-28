<!--- ==========================================================================

   Template:    api_test.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/19/18 11:38A Sunday

Description:    test rak api key, license, Authentication Key, whatever the fuck
                from email:
                Authentication Key:
                NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk
                
      Notes:    from api_bulkCreateOffer.cfm 
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">

<FORM method="post">
    <INPUT type="submit" name="api_test" value="api_test">
</FORM>



<CFIF IsDefined("FORM.api_test")>
        <!--- api send vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv api --->
        <CFSCRIPT>  
            thisURI_ohneURLparameters = "https://openapi-rms.global.rakuten.com/2.0/products/";
            thisofferId               = "HASNTFYH04";
          //thisofferId               = "inventories?baseSku=HASNTFYH04&stockType=ALL_STOCK";
            thisURI_mitURLparameters  = thisURI_ohneURLparameters & thisofferId;
            thisMethodVerb            = "GET";
          //thisOauthToken            = ToBase64('NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk') & ":" & ToBase64('BBBBBB');
          //thisOauthToken            = ToBase64('NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk');
          //thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk";
          //thisAuthorization         = "ESA " & thisOauthToken;
            thisAuthorization         = "ESA " & "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk"; //see emails
         // thisAuthorization         = "NnZqTGg3dERQVkxWaTN5ZDpLWndMaXFFdXZtNlRRVHpk";
        </CFSCRIPT>
        <CFDUMP VAR="#thisURI_mitURLparameters#" EXPAND="yes">
        <CFDUMP VAR="#thisAuthorization#" EXPAND="yes">
        <CFHTTP URL    ="#thisURI_mitURLparameters#" 
                METHOD ="#thisMethodVerb#" timeout="3">
            <CFHTTPPARAM TYPE="header" NAME="Authorization"     VALUE="#thisAuthorization#">
            <CFHTTPPARAM TYPE="header" NAME="Accept"            VALUE="application/json"><!--- 
            <CFHTTPPARAM TYPE="header" NAME="Content-Type"      VALUE="application/json">
            <CFHTTPPARAM TYPE="header" NAME="Content-Language"  VALUE="en-US">
            <CFHTTPPARAM TYPE="Body"                            VALUE="#var_thisJSON#"> --->
        </CFHTTP>
        <CFDUMP VAR="#CFHTTP#" EXPAND="yes">

<CFELSE>
    nothing submited yet
</CFIF>