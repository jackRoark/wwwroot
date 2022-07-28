<!--- ==========================================================================

Template:           dropCreate_tb_detail6.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               bhs 2.0 (ehardwarestore.com?) 
Date:               1/29/17 5:19P Sunday

Description:        cat1

Notes:              deleteHeaders_cat1_live.bat
                    drop-create tb6
                    runBcp_live_cat1.bat                                
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE>tb_6</TITLE>
<STYLE>BODY{font-family: verdana}</STYLE>
<SPAN style="color:orange;font-size:16px;font-family:verdana"><SPAN STYLE="color:black">tb_6</SPAN> -- date/time now is: <CFOUTPUT>#DateFormat(now(),"m/d/yy")# - #TimeFormat(Now(), "h:mmt")#</CFOUTPUT></SPAN><BR>
<HR>
<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>

<!--- 444444444444444444444444444444444444444444444444444444444444444444444 --->
<CFIF IsDefined("URL.bcpFillIt")>
    1.) Wait about <!--- 3 seconds --->1 minute for box to appear below:<BR>
    start: <CFOUTPUT>#Now()#</CFOUTPUT><BR>
    <CFFLUSH>
    <CFEXECUTE <!--- 
        NAME     ="c:\WINDOWS\system32\cmd.exe"  --->
        NAME     ="C:\Z\extractedCat2Cat1\runBcp_live_cat1.bat" <!--- 
        ARGUMENTS="/c Z:\extractedCat2Cat1\runBcp_live_cat1.bat"  --->
        TIMEOUT  ="180" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE> <BR>
    end:<CFOUTPUT>#Now()#</CFOUTPUT><BR>
    <TEXTAREA STYLE="width:400;height:100;" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT></TEXTAREA>
    <BR><BR>
    2.) Copy the contents of the box above and send to Tony<BR><BR>

    3.) Copy the contents of the box below and send to Tony:

    <DIV align=left>
        <IFRAME name="left" src="dropCreate_tb_detail6_tb6NewCount.cfm" style="height:50;width:300">
        </IFRAME>
    </DIV><!--- 
        <BLOCKQUOTE>
            <!--- if not, click this button:<BR>
                <button onclick="var ifr=document.getElementsByName('Right')[0]; ifr.src=ifr.src;">
                    Refresh Iframe</button><BR> --->
            a.) If Part 1 + Part 2 = Fresh, copy blue message and IM to Tony
            <BR>    <BR>or<BR><BR>
            b.) If they are NOT equal (L.C.), start over from <A HREF="dropCreate_tb_detail6.cfm">here</A>
        </BLOCKQUOTE>     
        4.) Close calculator<BR><BR> ---><BR>
    4.) Close this window and go back to DT
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(4 of 4)</SPAN>
<!--- 333333333333333333333333333333333333333333333333333333333333333333333 --->
<CFELSEIF IsDefined("URL.go")>
    <CFQUERY NAME="q_dropCreate" DATASOURCE="#application.bhs_inventory1#">
        IF OBJECT_ID('dbo.tb_detail6', 'U') IS NOT NULL
            DROP TABLE tb_detail6; 

        CREATE TABLE tb_detail6(
            vc_sku            varchar     (8)   ,
            vc_shortDesc      varchar     (48)  ,-- 24 * 2 for quotes
            vc_mfg            varchar     (20)  ,
            
            sm_eachCost       smallmoney        ,
            sm_tempCost       smallmoney        ,
            sm_omCost         smallmoney        ,

            sm_eachCostDS     smallmoney        ,
            sm_omCostDS       smallmoney        ,

            si_om             smallint          ,
            si_RU             smallint          ,

            si_omDS           smallint          ,
           
            vc_GTIN           varchar     (14)  ,
            vc_status         varchar     (23)  ,-- "NOT CARRIED IN YOUR RSC" is longest
            in_rscQty         int               ,
            ch_mcVelocity     char        (1)   ,
            vc_vendorNumber   varchar     (5)   ,
            vc_vendorName     varchar     (70)  ,-- 35 * 2 for quotes

            vc_freightTerms   varchar     (100) ,-- 50 * 2 for quotes
            vc_vendorMinimum  varchar     (100) ,-- 10 * 2 for quotes
            vc_replacementSKU varchar     (8)   ,
            vc_title          varchar     (200) ,-- 100 * 2 for quotes

            ch_location       char        (1)   ,           
            sm_retail_level1  smallmoney        ,      
            sm_retail_level2  smallmoney        ,      
            sm_retail_ace     smallmoney        ,      
            sm_retail_store   smallmoney        ,        
            sm_retail_MRU     smallmoney        ,      
            ch_storeQOH       char        (1)   ,                
            ch_onRstrctMyStr  char        (1)
        )
    </CFQUERY>
    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_detail6
    </CFQUERY>  
    total rows in <B>tb_6</B> -->  <SPAN style="color:blue"><CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT></SPAN><BR><BR>
    If the blue number above = 0, click here:<BR>
    <A HREF="?bcpFillIt">bcpFillIt execute runBcp_live_cat1.bat</A><BR>
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(3 of 4)</SPAN>
<!--- 222222222222222222222222222222222222222222222222222222222222222222222 ---> 
<CFELSEIF IsDefined("URL.delHead")>
    takes about 3 sec....<BR>
    <CFFLUSH>
    <CFEXECUTE 
        NAME     ="C:\Z\extractedCat2Cat1\deleteHeaders_cat1_live.bat" 
        TIMEOUT  ="180" 
        VARIABLE ="var_cmdLineResults"<!--- 
    outputFile = "Z:\theRealTemp\output.txt" ---> >
    </CFEXECUTE> 
    <TEXTAREA STYLE="width:400;height:100;"><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT></TEXTAREA><BR>
    <BR><BR>
    If the last line of above message says "tol!",<BR>
     click here:<BR>
    <A HREF="?go">drop/create tb_detail6</A><BR>
   <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(2 of 4)</SPAN>

<!--- 000000000000000000000000000000000000000000000000000000000000000000000 --->    
<CFELSE>
    Ok, let's go. we're skipping (1 of 4), letTheCatsOut, and going straight to 2.<BR><BR>
    Click here:
    <A HREF="?delHead">del. head.</A><BR>
    <BR><BR><BR><BR><SPAN style=font-size:8px;color:gray>(0 of 4)</SPAN>


</CFIF>


<SCRIPT src="https://code.jquery.com/jquery-1.10.2.js"></SCRIPT>
<SCRIPT>
    $("a").click(function() {
        $("a").html("please wait :-)");
        $("a").css('color', 'red');
    });
</SCRIPT>   