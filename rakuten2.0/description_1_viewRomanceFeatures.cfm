<!--- ==========================================================================

   Template:    description_1.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rakuten2.0
       Date:    9/14/18 5:30P Friday

Description:    html for desc
                
      Notes:    from description_12.1.cfm
                                   
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<style>
    BODY{font-family:verdana;fon-size:13px; }
    IMG   {max-width: 300;max-height: 300;padding:10;}

</style>
        
<!--- <FORM method="post">
    <INPUT type="submit" name="engage" value="description_1">
</FORM>
<CFIF IsDefined("FORM.engage")> --->

    <CFPARAM name="iteratorStart" default = 1>
    <CFSET chunkSize   = 25>
    <CFQUERY NAME="q_description_1" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 200
            vc_sku          ,
            base_SKU        ,
            description_1   ,
            price
        FROM 
            tb_rakConsoleAdd 
        WHERE vc_sku IN (
'1004172',
'1014281',
'1207000',
'1558147',
'1558840',
'1558881',
'1558899',
'1558964',
'1559012',
'1559277',
'1559285',
'1559327',
'1559350',
'1559475',
'1561182',
'1607845',
'1615459',
'1829928',
'1829936',
'1888676',
'19365',
'6046932',
'6047021',
'6047294',
'6124267',
'61316',
'61318',
'61320',
'61323',
'6169460',
'62601',
'62882',
'6598429'

        )

    </CFQUERY>
    <CFOUTPUT query="q_description_1" startrow="#iteratorStart#" maxrows="#chunkSize#">
        #CurrentRow#/#RecordCount#<BR>
        <IMG src="https://storage.googleapis.com/assets.zuhof.com/#vc_sku#a.jpg"><BR>
        <H4><B>$#decimalFormat(price)#</B></H4><BR>
        #vc_sku#/#base_SKU#<BR>
        #description_1# <HR>
    </CFOUTPUT>

    <CFSET iteratorStart = iteratorStart + chunkSize><!--- 
    <CFOUTPUT>
        <A HREF="description_1_viewRomanceFeatures.cfm?iteratorStart=#iteratorStart#">next</A>
    </CFOUTPUT> --->