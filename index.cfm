<!--- <CFOUTPUT>#CGI.HTTP_HOST#</CFOUTPUT><HR> --->


<CFIF     CGI.HTTP_HOST EQ "wof.aceopa.com">
    <CFLOCATION URL="admin_item_wof_frameset.cfm" ADDTOKEN="no">



<CFELSEIF CGI.HTTP_HOST EQ "scan.aceopa.com">
    <CFLOCATION URL="admin_replenish.cfm" ADDTOKEN="no">



<CFELSEIF CGI.HTTP_HOST EQ "www.aceopa.com"      OR 
          CGI.HTTP_HOST EQ     "aceopa.com"      OR
          CGI.HTTP_HOST EQ "www.opahardware.com" OR
          CGI.HTTP_HOST EQ     "opahardware.com" OR
          CGI.HTTP_HOST EQ "www.acehardwareofopalocka.com">
    <CFLOCATION URL="http://acehardwareofopalocka.com?#CGI.HTTP_HOST#" ADDTOKEN="no">



<CFELSEIF CGI.HTTP_HOST EQ "acehardwareofopalocka.com">
    <CFLOCATION URL="https://www.google.com/maps/dir//Ace+Hardware+of+Opa+Locka,+700+Opa-locka+Blvd,+Opa-locka,+FL+33054/@25.9035593,-80.2528752,16z" ADDTOKEN="no">


<!--- DEP...points to bigcommerce now --->
<CFELSEIF CGI.HTTP_HOST EQ "www.jejco.com" OR CGI.HTTP_HOST EQ "jejco.com"><!--- 
    <meta name="google-site-verification" content="Ow1CJXGbAc0wBSySHRO3u6EFzcwDI9H2sFP7RQOc2Aw" />
    <SPAN STYLE='color:white'>jejco.com</SPAN> --->
    <CFLOCATION URL="https://rakuten.com/shop/jejco" ADDTOKEN="no">



<CFELSEIF CGI.HTTP_HOST EQ "phoenixrisen.com" OR CGI.HTTP_HOST EQ "www.phoenixrisen.com">
    <!--- nothing --->



<CFELSEIF CGI.HTTP_HOST EQ "www.casequantitydiscount.com" OR CGI.HTTP_HOST EQ "casequantitydiscount.com"><!--- 
    <meta name="google-site-verification" content="Ow1CJXGbAc0wBSySHRO3u6EFzcwDI9H2sFP7RQOc2Aw" />
    <SPAN STYLE='color:white'>jejco.com</SPAN> --->        
    <!--- comodo --->    <!--- but it's forwarding to rak right now below --->
    <script type="text/javascript"> //<![CDATA[ 
        var tlJsHost = ((window.location.protocol == "https:") ? "https://secure.comodo.com/" : "http://www.trustlogo.com/");
        document.write(unescape("%3Cscript src='" + tlJsHost + "trustlogo/javascript/trustlogo.js' type='text/javascript'%3E%3C/script%3E"));
        //]]>
    </script>
    <script language="JavaScript" type="text/javascript">
        TrustLogo("https://casequantitydiscount.com/comodo_secure_seal_113x59_transp.png", "CL1", "none");
    </script><!--- 
    <a  href="https://www.positivessl.com/" id="comodoTL">Positive SSL</a> ---><!---     
    <CFLOCATION URL="https://rakuten.com/shop/jejco" ADDTOKEN="no"> --->


<!--- 
<CFELSEIF CGI.REMOTE_ADDR EQ application.myCurrentIP_att>
    <!--- for orders admin --->
    CGI.REMOTE_ADDR EQ application.myCurrentIP_att --->


    
<CFELSE><!--- 
    the default document or block others? --->
    Twentieth Century Motor Co.<!--- 
    <SPAN STYLE='color:white'>
        <BR>vm<BR>
        <CFOUTPUT>#GetCurrentTemplatePath()#--#GetFileFromPath(GetCurrentTemplatePath())#---#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></SPAN><BR>
        <BR><BR> --->
</CFIF>










<!--- 
https://www.google.com/maps/dir/''/700+Opa-locka+Blvd,+Opa-locka,+FL+33054/@25.9002997,-80.3202735,16z/data=!4m8!4m7!1m0!1m5!1m1!1s0x88d9b0a400000001:0x5908ff8116540ad!2m2!1d-80.2502332!2d25.9003165
https://www.google.com/maps/dir/''/Ace+Hardware+of+Opa+Locka,+700+Opa-locka+Blvd,+Opa-locka,+FL+33054/@25.9035593,-80.2528752,16z/data=!4m9!4m8!1m0!1m5!1m1!1s0x88d9b0a400000001:0x5908ff8116540ad!2m2!1d-80.2502332!2d25.9003165!3e0

                            /directions
                               /user location or "choose a starting point", blank for user location
                                 /destination
                                                                                                   /longitue,latitude,[1-20]zoom
https://www.google.com/maps/dir//Ace+Hardware+of+Opa+Locka,+700+Opa-locka+Blvd,+Opa-locka,+FL+33054/@25.9035593,-80.2528752,16z

http://www.google.com/maps        /place/                                 <lat>        ,<lng>        /@<lat>,<lng>,<zoom>z

For example http://www.google.com/maps/place/49.46800006494457,17.11514008755796/@49.46800006494457,17.11514008755796,7z
 --->