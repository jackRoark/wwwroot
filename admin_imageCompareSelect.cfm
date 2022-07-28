<!--- ==========================================================================

   Template:    admin_imageCompareSelect.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    between rakuten and google/bigcommerce
       Date:    9/17/19 6:14A Tuesday

Description:    compare live images on clound to live images on acenet and select
                which need updating
                
      Notes:    for images that are already in tb_liveImages
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">

<CFIF IsDefined("URL.sku")><!--- form is get so it's also URL --->
    <CFQUERY NAME="q_neededForSite" DATASOURCE="#application.bhs_inventory1#">
        SELECT '#sku#' AS vc_sku
    </CFQUERY>
    <!--- coming from "go back to" --->
    <CFIF IsDefined("URL.deleteFrom__tb_saysAce")>
        <CFSET lenSKU = Len(URL.sku)>
        <CFQUERY NAME="d_" DATASOURCE="#application.bhs_inventory1#" RESULT="result_query_delete">
            DELETE FROM tb_saysAce WHERE LEFT(vc_name,#lenSKU#) = '#sku#'
            SELECT vc_name FROM tb_saysAce WHERE LEFT(vc_name,#lenSKU#) = '#sku#'
        </CFQUERY>
        <CFDUMP VAR="#result_query_delete#" EXPAND="yes" label="IsDefinedxxx">
        <CFDUMP VAR="#URL#" EXPAND="yes" label="url">
    </CFIF>    
<CFELSE>
    <CFQUERY NAME="q_neededForSite" DATASOURCE="#application.bhs_inventory1#">
        SELECT TOP 50 vc_sku
        FROM tb_rakConsoleAdd tbrc
        WHERE EXISTS(
            SELECT top 1 1
            FROM tb_liveImages  tbl
            WHERE tbrc.vc_sku = tbl.vc_sku
        )
        AND EXISTS(
            SELECT top 1 1
            FROM tb_detail2  tb2
            WHERE tbrc.vc_sku = tb2.vc_AceStockNumber
            AND tb2.ch_imageDefault IS NULL
        )
    </CFQUERY>
</CFIF>    

<STYLE>
   TABLE {border-collapse: collapse;}
   TD    {padding:4;font-family:tahoma;font-size:11px;border:1px solid gray;vertical-align: top;padding-bottom: 15}
   IMG   {max-width: 150;max-height: 150;padding:10;}
   .buttonBreak,#id_button_mismatch{display:block;margin-top: 10}
   .buttonHR{width: 50%}
   .rowsEven{background-color: aliceblue}
   .rowsOdd{background-color: PapayaWhip}
   #id_button_mismatch{color:red;background-color: beige}
</STYLE>
<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></SCRIPT>
<SCRIPT>
    // instructions for "says ace"
    function fn_saysAce(thisSKU){
        thisID_show = "id_saysAce_"      + thisSKU;
        thisID_hide = "buttonsDefault3_" + thisSKU;
        document.getElementById(thisID_show).style.display = "inline";
        document.getElementById(thisID_hide).style.display = "none";
    }
    // process "says ace"
    function hideInBHS(thisID,thisName){
        document.getElementById(thisID).style.display = "none";
        fn_updateImageStatus(thisName,'saysAce');
    }
    // finished with "says ace"
    function fn_doneWithRow(thisID){
        document.getElementById(thisID).style.display = "none";
    }
    //after clicking button to update db
    function fn_updateImageStatus(thisSKU,thisStatus) {
        $.ajax({
            type: "POST",
            url: "ajax_updateImageStatus.cfm",
            data: { thisSKU: thisSKU, thisStatus: thisStatus}
        }).done(function(returnresult) {
            // alert( returnresult );
            // document.getElementById(id_td_result).innerHTML  = returnresult;
            $("#id_td_result").html(returnresult);
            //for the status updates (saysAce does it elsewhere)
            if(thisStatus.length == 1){
                thisID_hide = "id_row_" + thisSKU;
                document.getElementById(thisID_hide).style.display = "none";
            }
        })
    }



</SCRIPT>
<TABLE>
    <TR>
        <TD>
            <A HREF="admin_imageCompareSelect.cfm">reload</A></TD>
        <TD colspan=2 ALIGN="right">
            <FORM method="get">
                <INPUT type="text" name="sku" ONCLICK="this.select()" STYLE="WIDTH:100">
            </FORM></TD>
    </TR>
    <TR>
        <TD ID="id_td_result" colspan=3 style="background-color:LightGoldenRodYellow">
            </TD>
    </TR>
    <CFLOOP query="q_neededForSite">
    <TR class="<CFIF CurrentRow Mod 2 EQ true>rowsEven<CFELSE>rowsOdd</CFIF>" id="id_row_<CFOUTPUT>#vc_sku#</CFOUTPUT>">
        <TD align="center">
            bhs
            <HR class="buttonHR">
            <CFQUERY NAME="q_liveImages" DATASOURCE="#application.bhs_inventory1#">
                SELECT vc_name
                FROM tb_liveImages
                WHERE vc_sku = '#vc_sku#'
            </CFQUERY>
            <CFOUTPUT query="q_liveImages">
                <IMG ID="id_#vc_name#" 
                    src="http://assets.zuhof.com/#vc_name#" 
                    onclick="hideInBHS('id_#vc_name#','#vc_name#')"
                    alt="#vc_name#"><BR>
            </CFOUTPUT></TD>

        <CFOUTPUT>
        <TD align="center">
            ace
            <HR class="buttonHR">
            <IMG ID="id_#vc_sku#_01" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A.eps_High.jpg"     
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_01')"
                onclick="hideInBHS('id_#vc_sku#_01','#vc_sku#_A')"><BR id="id_#vc_sku#_01b">
            <IMG ID="id_#vc_sku#_02" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v1.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_02')"
                onclick="hideInBHS('id_#vc_sku#_02','#vc_sku#_A_v1')"><BR id="id_#vc_sku#_02b">
            <IMG ID="id_#vc_sku#_03" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v2.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_03')"
                onclick="hideInBHS('id_#vc_sku#_03','#vc_sku#_A_v2')"><BR id="id_#vc_sku#_03b">
            <IMG ID="id_#vc_sku#_04" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v3.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_04')"
                onclick="hideInBHS('id_#vc_sku#_04','#vc_sku#_A_v3')"><BR id="id_#vc_sku#_04b">
            <IMG ID="id_#vc_sku#_05" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v4.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_05')"
                onclick="hideInBHS('id_#vc_sku#_05','#vc_sku#_A_v4')"><BR id="id_#vc_sku#_05b">
            <IMG ID="id_#vc_sku#_06" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v5.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_06')"
                onclick="hideInBHS('id_#vc_sku#_06','#vc_sku#_A_v5')"><BR id="id_#vc_sku#_06b">
            <IMG ID="id_#vc_sku#_07" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v6.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_07')"
                onclick="hideInBHS('id_#vc_sku#_07','#vc_sku#_A_v6')"><BR id="id_#vc_sku#_07b">
            <IMG ID="id_#vc_sku#_08" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v7.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_08')"
                onclick="hideInBHS('id_#vc_sku#_08','#vc_sku#_A_v7')"><BR id="id_#vc_sku#_08b">
            <IMG ID="id_#vc_sku#_09" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v8.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_09')"
                onclick="hideInBHS('id_#vc_sku#_09','#vc_sku#_A_v8')"><BR id="id_#vc_sku#_09b">
            <IMG ID="id_#vc_sku#_10" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v9.eps_High.jpg"  
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_10')"
                onclick="hideInBHS('id_#vc_sku#_10','#vc_sku#_A_v9')"><BR id="id_#vc_sku#_10b">
            <IMG ID="id_#vc_sku#_11" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v10.eps_High.jpg" 
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_11')"
                onclick="hideInBHS('id_#vc_sku#_11','#vc_sku#_A_v10')"><BR id="id_#vc_sku#_11b">
            <IMG ID="id_#vc_sku#_12" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v11.eps_High.jpg" 
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_12')"
                onclick="hideInBHS('id_#vc_sku#_12','#vc_sku#_A_v11')"><BR id="id_#vc_sku#_12b">
            <IMG ID="id_#vc_sku#_13" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_A_v12.eps_High.jpg" 
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_13')"
                onclick="hideInBHS('id_#vc_sku#_13','#vc_sku#_A_v12')"><BR id="id_#vc_sku#_13b">
            <IMG ID="id_#vc_sku#_14" 
                src="https://images.aceservices.com/#Left(vc_sku,2)#/#Mid(vc_sku,3,2)#/#Trim(vc_sku)#_LA.eps_High.jpg"    
                onerror="fn_hideImagePlaceholder('id_#vc_sku#_14')"
                onclick="hideInBHS('id_#vc_sku#_14','#vc_sku#_LA')"><BR id="id_#vc_sku#_14b">

            <!--- hide the image placeholders, along with their <BR>s, when images don't exist --->
            <SCRIPT type='text/javascript'>
                function fn_hideImagePlaceholder(thisID){

                    // the image
                    document.getElementById(thisID).hidden = true;
                    // document.getElementById(thisID).display = none;

                    // the <BR>
                    thisID2 = thisID + "b";
                    document.getElementById(thisID2).hidden = true;
                    // document.getElementById(thisID2).display = none;
                }
            </SCRIPT>
        </TD>
        <TD>

            <DIV id="id_" class="buttonBreak">
                <B><A 
                    HREF="javascript:void(0)" 
                    onclick="window.open('https://acenet.aceservices.com/appLauncher/itemdetailhost?MenuCode=PH0013&SKU=#vc_sku#', 
                         'newwindow', 
                         'width=867,height=921',
                         top=0, left=567); 
              return false;">#vc_sku#</A></B></DIV>


            <DIV id="buttonsDefault3_#vc_sku#">
                <!--- saysAce --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON 
                        onclick="fn_saysAce('#vc_sku#')">one of bhs says "ace"</BUTTON></DIV>

                <DIV id="id_" class="buttonBreak">
                    <BUTTON 
                        onclick="fn_saysAce('#vc_sku#')">one of bhs is duplicate</BUTTON></DIV>

                <!--- aceBigger --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON 
                        onclick="fn_updateImageStatus('#vc_sku#','u')">ace is bigger</BUTTON></DIV>

                <!--- bhsBigger --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON 
                        onclick="fn_updateImageStatus('#vc_sku#','z')">bhs is bigger</BUTTON></DIV>

                <!--- mistmatch --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON
                        id="id_button_mismatch"
                        onclick="fn_updateImageStatus('#vc_sku#','u')">mismatch</BUTTON></DIV>

                <!--- perfectMatch --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON
                        onclick="fn_updateImageStatus('#vc_sku#','z')">perfect match</BUTTON></DIV>
            </DIV>



            <DIV id="id_saysAce_#vc_sku#" class="asdfasdfasdf" style="display:none">
                <BR><BR>
                1.) click on the bhs image that you want to remove<BR><BR>
                2.) choose one:<BR>
                <!--- done --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON
                        onclick="fn_doneWithRow('id_row_#vc_sku#')">done</BUTTON></DIV>
                <!--- mistmatch --->
                <DIV id="id_" class="buttonBreak">
                    <BUTTON
                        onclick="fn_updateImageStatus('#vc_sku#','u')">mismatch</BUTTON></DIV>
            </DIV>
        </TD>

        </CFOUTPUT>
    </TR>
    <CFFLUSH>
    </CFLOOP>
</TABLE>