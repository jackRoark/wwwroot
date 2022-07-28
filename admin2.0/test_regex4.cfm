<!--- ==========================================================================

Template:       test_regex4.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 11/21/16 5:40P Monday

Description:    use regex to grab 6 cookie crumb values

Notes:          supercedes test_regex3.cfm/udf_getValueZwischenPhrases.inc
                and lines 102-113 in updateFrom_qtysDesc.cfm after I learned
                java regex in CF
                this is how it was being called:
                /*
                if(Find("Click to view items from:", thisLine) GT 0){
                    cookieCrumb      = thisLine;
                    comGroup_number  = fn_getValueZwischenPhrases(cookieCrumb,"Click to view items from:"," - ");
                    comGroup_name    = fn_getValueZwischenPhrases(cookieCrumb," - ","arrow");
                    merchClass_number= fn_getValueZwischenPhrases(cookieCrumb,"arrow","4");
                    merchClass_name  = fn_getValueZwischenPhrases(cookieCrumb,merchClass_number & " - "                               ,"arrow",Find(merchClass_number,cookieCrumb));
                    prodGroup_number = fn_getValueZwischenPhrases(cookieCrumb,merchClass_number & " - " & merchClass_name & "  arrow "," -"   ,Find(merchClass_number & " - " & merchClass_name,cookieCrumb) + Len(merchClass_number & " - " & merchClass_name));                               
                    prodGroup_name   = fn_getValueZwischenPhrases(cookieCrumb, "arrow " & prodGroup_number & " - ", Len(cookieCrumb));
                    // if(i EQ 2){
                    //     skuIsOn = 5;
                    // }
                }*/

                see:
                https://regex101.com/r/eZ1gT7/591
                https://regex101.com/r/eZ1gT7/590
                https://regex101.com/r/eZ1gT7/592
=========================================================================== --->
<CFSCRIPT>

    thisLine = 'Click to view items from: 70 - Lawn / Garden / Farm Supplies  arrow 782 - Animal Feed-Forage-Treats  arrow 02 - Equine  Search result for 7407687';
    xthisLine = 'Click to view items from: 20 - Hand Tools And Tool Accessories  arrow 224 - Doweling Jigs/Accs  arrow 02 - Specialty Doweling Accs  Search result for 2301927';
    thisLine = 'Click to view items from: 20 - Hand Tools And Tool Accessories  arrow 245 - Punches/Chisels  arrow 05 - Wood Chisels ';
    thisLine = 'Click to view items from: 76 - Outdoor Equipment And Power Tools  arrow 736 - Wheelbarrows/Yard Carts  arrow 02 - Steel Tub  Search result for 74370';
    thisLine = 'Click to view items from: 76 - Outdoor Equipment And Power Tools  arrow 736 - Wheelbarrows/Yard Carts  arrow 03 - Wheelbarrow Tires/Wheels ';
    thisLine = 'Click to view items from: 34 - Electrical Supplies  arrow 333 - Wall Plates  arrow 01 - Carded Metal';
    thisLine = 'Click to view items from: 14 - Paint And Paint Supplies  arrow 181 - Rental Accessories  arrow 03 - Parts/Supplies';

    regex_grabbSearchResultsFor = "Search result for +([0-9]+)";
    thisLine = REReplace(thisLine, regex_grabbSearchResultsFor,"","ALL");

    /////////commodity group//////////////////////////////////////
    regex_grabbCGNumber = "(?<=:\s)(\d{2})(?=\s)"; 
    regexCompiled_grabbCGNumber = createObject("java","java.util.regex.Pattern").compile(regex_grabbCGNumber);
    Matcher = regexCompiled_grabbCGNumber.matcher(thisLine);
    while (Matcher.find()){
        cgNumber = matcher.group();
                comGroup_number = cgNumber;
    } 
    regex_grabbCGName = "(?<=\s-\s)(.*)(?=\s\sarrow\s\d{3})"; 
    regexCompiled_grabbCGName = createObject("java","java.util.regex.Pattern").compile(regex_grabbCGName);
    Matcher = regexCompiled_grabbCGName.matcher(thisLine);
    while (Matcher.find()){
        cgName = matcher.group();
                comGroup_name = cgName;
    } 

    /////////merchandise class/////////////////////////////////////
    regex_grabbMCnumber = "(?<=arrow\s)(\d{3})(?=\s)"; 
    regexCompiled_grabbMCnumber = createObject("java","java.util.regex.Pattern").compile(regex_grabbMCnumber);
    Matcher = regexCompiled_grabbMCnumber.matcher(thisLine);
    while (Matcher.find()){
        mcNumber = matcher.group();
                merchClass_number = mcNumber;
    }
    regex_grabbMCname = "(?<=\d{3}\s-\s)(.*)(?=\s\sarrow)"; 
    regexCompiled_grabbMCname = createObject("java","java.util.regex.Pattern").compile(regex_grabbMCname);
    Matcher = regexCompiled_grabbMCname.matcher(thisLine);
    while (Matcher.find()){
        mcName = matcher.group();
                merchClass_name = mcName;
    } 

    /////////product group/////////////////////////////////////
    regex_grabbPGnumber = "(?<=arrow\s)(\d{2})(?=\s)"; 
    regexCompiled_grabbPGnumber = createObject("java","java.util.regex.Pattern").compile(regex_grabbPGnumber);
    Matcher = regexCompiled_grabbPGnumber.matcher(thisLine);
    while (Matcher.find()){
        pcNumber = matcher.group();
                prodGroup_number = pcNumber;
    }
    regex_grabbPGname = "(?<=arrow\s\d{2}\s-\s)(.*)"; 
    regexCompiled_grabbPGname = createObject("java","java.util.regex.Pattern").compile(regex_grabbPGname);
    Matcher = regexCompiled_grabbPGname.matcher(thisLine);
    while (Matcher.find()){
        pgName = matcher.group();
                prodGroup_name = pgName;
    } 
</CFSCRIPT> 
 

<BODY style=font-family:tahoma;font-size:11px>
<CFOUTPUT>
   <B>thisLine:</B> #thisLine#<BR><!--- 
    cgNumberName              |#cgNumberName#|<BR> --->
    <B>comGroup_number  </B>  |#cgNumber#|   <br>
 
    <B>comGroup_name    </B>  |#cgName#| <br><br>
<!--- 
    mcNumberName              |#mcNumberName#|<BR> --->
 
    <B>merchClass_number</B>  |#mcNumber#| <br>
    <B>merchClass_name  </B>  |#mcName#| <br><br>
    <B>prodGroup_number </B>  |#pcNumber#| <br>
    <B>prodGroup_name  </B>   |#pgName#| <br> 
</CFOUTPUT>

<!--- 4of5 tb_prod, merch, comm---------------------------------------- --->
<CFQUERY NAME="q_exists_commGrp" DATASOURCE="#application.bhs_inventory1#">
    SELECT TOP 1 commGrp_id
    FROM tb_commGrp
    WHERE commGrp_id = '#comGroup_number#'
</CFQUERY>
<CFIF q_exists_commGrp.RecordCount GT 0>
    <CFQUERY name="u_commGrp" datasource="#application.bhs_inventory1#">
        UPDATE tb_commGrp
        SET commGrp_desc = '#comGroup_name#'
        WHERE commGrp_id = '#comGroup_number#'
    </CFQUERY>
    <DIV style="background-color:yellow">
         updated tb_commGrp
    </DIV>
<CFELSE>
    <CFQUERY NAME="i_commGrp" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_commGrp(
            commGrp_id,
            commGrp_desc
            )
        VALUES(
            '#comGroup_number#',
            '#comGroup_name#'
            )
    </CFQUERY>
    <DIV style="background-color:red">
         inserted into tb_commGrp
    </DIV>
</CFIF>
<CFQUERY NAME="q_exists_merchCls" DATASOURCE="#application.bhs_inventory1#">
    SELECT TOP 1 merchCls_id
    FROM tb_merchCls
    WHERE merchCls_id = '#merchClass_number#'
</CFQUERY>
<CFIF q_exists_merchCls.RecordCount GT 0>
    <CFQUERY name="u_merchCls" datasource="#application.bhs_inventory1#">
        UPDATE tb_merchCls
        SET merchCls_desc = '#merchClass_name#'
        WHERE merchCls_id = '#merchClass_number#'
    </CFQUERY>
    <DIV style="background-color:yellow">
         updated tb_merchCls
    </DIV>
<CFELSE>
    <CFQUERY NAME="i_merchCls" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_merchCls(
            merchCls_id,
            merchCls_desc
            )
        VALUES(
            '#merchClass_number#',
            '#merchClass_name#'
            )
    </CFQUERY>
    <DIV style="background-color:red">
         inserted into tb_merchCls
    </DIV>
</CFIF>
<CFQUERY NAME="q_exists_prodGrp" DATASOURCE="#application.bhs_inventory1#">
    SELECT TOP 1 prodGrp_id
    FROM tb_prodGrp
    WHERE merchCls_id = '#merchClass_number#'
    AND prodGrp_id = '#prodGroup_number#'
</CFQUERY>
<CFIF q_exists_prodGrp.RecordCount GT 0>
    <CFQUERY name="u_prodGrp" datasource="#application.bhs_inventory1#">
        UPDATE tb_prodGrp
        SET prodGrp_desc = '#prodGroup_name#'
        WHERE merchCls_id = '#merchClass_number#'
            AND prodGrp_id = '#prodGroup_number#'
    </CFQUERY>
    <DIV style="background-color:yellow">
         updated tb_prodGrp
    </DIV>
<CFELSE>
    <CFQUERY NAME="i_prodGrp" DATASOURCE="#application.bhs_inventory1#">
        INSERT INTO tb_prodGrp(
            merchCls_id,
            prodGrp_id,
            prodGrp_desc
            )
        VALUES(
            '#merchClass_number#',
            '#prodGroup_number#',
            '#prodGroup_name#'
            )
    </CFQUERY>
    <DIV style="background-color:red">
         inserted into tb_prodGrp
    </DIV>
</CFIF>