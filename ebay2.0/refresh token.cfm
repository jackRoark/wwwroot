<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>

<CFHTTP URL="https://api.ebay.com/identity/v1/oauth2/token" 
        METHOD ="POST">
    <CFHTTPPARAM TYPE="header" NAME="Content-Type" VALUE="application/x-www-form-urlencoded">

    <CFSET thisClientID             = "jackroar-atmansio-PRD-ddf6191d9-a4b4a585">
    <CFSET thisClientSecret         = "PRD-df6191d9890b-650e-4de1-b2e6-3dd2">
    <CFSET thisOauthCredentials     = thisClientID & ":" &  thisClientSecret>
    <CFSET thisOauthCredentials_B64 = ToBase64(thisOauthCredentials)>
    <CFSET thisAuthorization        = "Basic " & thisOauthCredentials_B64>
    <CFHTTPPARAM TYPE="header" NAME="Authorization" VALUE="#thisAuthorization#">

    <CFSET thisGrantType         = "grant_type=refresh_token&">
    <CFSET thisRefreshTokenValue = "v^1.1##i^1##f^0##I^3##p^3##r^0##t^H4sIAAAAAAAAAOVXa2wUVRTu9kUaqGiUig2EdZCg4uzemdnZedCuWSiEBtou3VIEhHpn5k47dHZmM3On7RI1tTHADwiJITFqgo1B0ZiokDQYSCASw6s+QCUREtRAChjRqH/AENA7223Z1gi05UcTJ5ts5tzz+s75zp17QXdp2dObl22+Vh6YUtjbDboLAwFmKigrLVnwQFFhZUkByFMI9HY/0V3cU3SlyoUpMy03IjdtWy4KdqVMy5WzwmrKcyzZhq7hyhZMIVfGqpyM162Q2RCQ046NbdU2qWBtTTWlsiL5RSAvSABFWZZIrSGfTXY1BaOcKjCCyIm8HtEhQ9Zd10O1louhhaspFjAiDTiaEZqYiMzyMiOFGJFZSwWbkeMatkVUQoCKZdOVs7ZOXq53ThW6LnIwcULFauNLkw3x2pol9U1V4TxfsVwdkhhizx35ttjWULAZmh66cxg3qy0nPVVFrkuFY4MRRjqV40PJjCP9wVLzkigCheehxOscI9yXUi61nRTEd87DlxgarWdVZWRhA2fuVlFSDWUjUnHurZ64qK0J+n8rPWgauoGcamrJoviaVckljVQwmUg4doehIc1HypJH5BkqpngZug06Wid0EO166bRpIDcXbdBlrtajwi22Lc3wK+cG6228CJHU0egCMXkFIkoNVoMT17GfVr5edKiQgrDW7+xgKz3cZvnNRSlSjWD29e5tGOLFbSbcL2YwjCIKqiARUgBRYtV8ZvizPl52xPwGxROJsJ8LUmCGTkGnHeG0CVVEq6S8Xgo5hiZzvM5yoo5oLSrpdETSdVrhtSjN6AgBhBRFlcT/HUkwdgzFw2iYKKMXskirqaRqp1HCNg01Q41Wye4+OVp0udVUG8ZpORzu7OwMdXIh22kNswAw4efqViTVNpSC1LCucXdl2shyVkXEyjVknEmTbLoI/0hwq5WKcY6WgA7OJJFpEsEQe0fkFhst/Q+Qrg9ycsHz7V3iAKaNkE/ukGqnwjYkw+yLWrIZB+9FKeySAoUGR4N4DjkIarZlZsZjPAYbw+ogpLKdzHBAf9bH42AMNlBVbc/C48GYMx2Dhe6ZumGa/uyMJ2Ce+VjStKCZwYbqDoecEPHj6XStNrmIvxGq7Y4NHRriFLTI3k8nGmtoTdOjjMRoEg0jCjnQifyEcGuow1BRizHJsFueaU4IVw3qmBT9JLNelYdL4aKsIEkCLYqaRkcEjrRRinA0+fDyEhfhtIjITgh3XetkayXDRATAMmyUAyA6IWyLyYnBwk2ZyfaFWma7GGkTg0bOiZMLVHavyW01ogQUOsoDREc0xNAKi6I0p2n3zNRRgryT1r9O2uGR991YQfZhegJ9oCewl1yZQRjMY+aCx0uLVhUXTat0DYxCBtRDrtFqkWucg0LtKJOGhlNYGlg365MPWvJu2L3rwczhO3ZZETM178INZt1eKWGmP1rOiIAc1JkIyzPSWjD39moxU1H8SMWGz17+punaa9wWsN9uf6vqyWNnHwblw0qBQElBcU+goK9o95s7Zhw4tbJn9t4LJw//sCHc/gx4ZcbB83u33zi+87vyy1+Zm6rOLz/Uwq662rX+vH7y26N6/5kjFw7eeH738ZvXj+5vqKx7cf6Ov+2vT/ZNuTB7x8U12/akm098LgjbqRW7Kn6Zs7q+f0/kD9yjHHn25qeXBiq5mdOrzr0ePbLv6Be9Fxf1Hb718eaWN+b/hsMDK+c8tG65+fsBbO96AePKB3l9/+r+nfaasktXOs4e/uixL6Nn5v35s9LcGbh16lThgmDgp19bws1TG6/GXv1wGjffO1cZOb3wr4Wt77/31JbvH+wIvcv1X2483YZnDATfObZtU8m6VN+JRNG0rW/vu1730qGB+J4ft+6uGGzfP9WPusn7EAAA">
    <CFSET thisRefreshToken      = "refresh_token=" & thisRefreshTokenValue &  "&"> 
    <CFSET thisScopes            = "scope=https://api.ebay.com/oauth/api_scope/sell.account%20https://api.ebay.com/oauth/api_scope/sell.inventory">        
    <CFSET all3                  = "#thisGrantType##thisRefreshToken#">     
    <CFHTTPPARAM TYPE="Body" VALUE="#encodeForURL(all3)#">

</CFHTTP>                                                  



<cfdump var="#CFHTTP.responseHeader#" label="file Content">
<cfdump var="#CFHTTP.filecontent#" label="file Content">
<HR><!--- 
<cfset jsonData = deserializeJSON(CFHTTP.FileContent) />
<CFDUMP VAR="#jsonData#" EXPAND="yes"> --->


<!--- 
<cfdump var="#jsonData.findItemsByKeywordsResponse#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">
<!--- 
<CFOUTPUT>#jsonData.findItemsByKeywordsResponse.ack#</CFOUTPUT> --->


<cfdump var="#jsonData.findItemsByKeywordsResponse[1].ack#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes">
<cfdump var="#jsonData.findItemsByKeywordsResponse[1].ack[1]#" label="jsonData.findItemsByKeywordsResponse" EXPAND="yes"> --->
