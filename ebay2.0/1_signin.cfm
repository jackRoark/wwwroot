<!--- ==========================================================================

   Template:    1_signin.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    3/19/18 2:24P Monday   

Description:    sign in to get auth code (which is then used to get auth token)
                
      Notes:    1_signin.cfm
                2_receiveAuthCode.cfm

                url was copied from "Your branded eBay Production Sign In (OAuth)"
                https://developer.ebay.com/my/auth?env=production&index=0&auth_type=oauth
                after selecting "Production" and "OAuth (new security)"

                "...the scope value in this request match the scope value you 
                used for the user grant request..." (from: 
                https://developer.ebay.com/api-docs/static/oauth-refresh-token-request.html)

                sign in with regular ebay credentials, not developer credentials
                (case-quantity-discount/usual)
                    
=========================================================================== --->

actual: -----------------------------

https://signin.ebay.com/authorize

?client_id=jackroar-atmansio-PRD-ddf6191d9-a4b4a585
&response_type=code
&redirect_uri=jack_roark-jackroar-atmans-esbjzh
&scope=https://api.ebay.com/oauth/api_scope 
 https://api.ebay.com/oauth/api_scope/sell.marketing.readonly 
 https://api.ebay.com/oauth/api_scope/sell.marketing 
 https://api.ebay.com/oauth/api_scope/sell.inventory.readonly 
 https://api.ebay.com/oauth/api_scope/sell.inventory 
 https://api.ebay.com/oauth/api_scope/sell.account.readonly 
 https://api.ebay.com/oauth/api_scope/sell.account 
 https://api.ebay.com/oauth/api_scope/sell.fulfillment.readonly 
 https://api.ebay.com/oauth/api_scope/sell.fulfillment 
 https://api.ebay.com/oauth/api_scope/sell.analytics.readonly <!--- 
 <CFSCRIPT>
     theURL = this & thus2 and 
 </CFSCRIPT> --->

<A HREF="https://signin.ebay.com/authorize?client_id=jackroar-atmansio-PRD-ddf6191d9-a4b4a585&response_type=code&redirect_uri=jack_roark-jackroar-atmans-esbjzh&scope=https://api.ebay.com/oauth/api_scope https://api.ebay.com/oauth/api_scope/sell.marketing.readonly https://api.ebay.com/oauth/api_scope/sell.marketing https://api.ebay.com/oauth/api_scope/sell.inventory.readonly https://api.ebay.com/oauth/api_scope/sell.inventory https://api.ebay.com/oauth/api_scope/sell.account.readonly https://api.ebay.com/oauth/api_scope/sell.account https://api.ebay.com/oauth/api_scope/sell.fulfillment.readonly https://api.ebay.com/oauth/api_scope/sell.fulfillment https://api.ebay.com/oauth/api_scope/sell.analytics.readonly">here I am</A>

docs: -----------------------------

GET https://auth.ebay.com/oauth2/authorize

client_id  The client_id value for the environment you're targeting.
redirect_uri    The RuName value for the environment you're targeting.
response_type   Set to "code" to have eBay generate and return an authorization code.
scope           A list of OAuth scopes that specify the resources needing access.
state           An opaque value used by the client to maintain state between the request and callback.