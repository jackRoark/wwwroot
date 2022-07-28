<!--- ==========================================================================

Template:       test_regex3.cfm
Author:         Tony Bilbao (tony@tonybilbao.com)
Site:           buyhardwaresupplies.com
Date:           Tony 3/15/15 11:22A Sunday

Description:    nevermind the name, just rough-drafting the script for grabbing
                the cookie crumb

Notes:          see test_4amigos.cfm

                DEPRECATED! this convoluted piece of shit was written because
                CF doesn't support look-behind regexs so I had to use strings
                before and after the desired string and use Mid()...was work-
                ing ok and continued to fix bugs. all SKUs worked until 74370
                came along.

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<BODY style="font-family:verdana;font-size:11px;">

<CFINCLUDE template="udf_getValueZwischenPhrases.inc">
<CFSCRIPT>                             /* vv - vvvvvvvvvvvvvvvvvvvvvvvvvvvv       ^^^ - ^^^^^^^^^^^^^^^       vv - vvvvvvvvvvvvvvvvvv  *//*
    thisLine = 'Click to view items from: 46 - Heating And Cooling Supplies  arrow 432 - Furnace Filters  arrow 01 - Standard Filters 1"';*//*
    thisLine = 'Click to view items from: 40 - Plumbing Supplies And Fixtures  arrow 401 - Faucet Parts  arrow 03 - Aerators/Adapters ';*//*
    thisLine = 'Click to view items from: 94 - Notions And Miscellaneous  arrow 955 - Christmas Deco - Indoor  arrow 09 - Porcelain House Access ';*//*
    thisLine = 'Click to view items from: 70 - Lawn / Garden / Farm Supplies  arrow 778 - Farm Supplies  arrow 02 - Stall Mats-Utility Mats  ';
    thisLine = 'Click to view items from: 64 - Housewares And Gifts  arrow 636 - Storage And Organization  arrow 05 - Sinkware  ';
    thisLine = 'Click to view items from: 70 - Lawn / Garden / Farm Supplies  arrow 782 - Animal Feed-Forage-Treats  arrow 02 - Equine  Search result for 7407687';
    thisLine = 'Click to view items from: 80 - Sporting Goods  arrow 899 - Outdoor Decor/Trend  arrow 11 - Patio Torches & Lights  Search result for 8414922';
    thisLine = 'Click to view items from: 20 - Hand Tools And Tool Accessories  arrow 224 - Doweling Jigs/Accs  arrow 02 - Specialty Doweling Accs  Search result for 2301927';
    thisLine = 'Click to view items from: 20 - Hand Tools And Tool Accessories  arrow 245 - Punches/Chisels  arrow 06 - Specialty Chisels ';*/
    thisLine = 'Click to view items from: 76 - Outdoor Equipment And Power Tools  arrow 736 - Wheelbarrows/Yard Carts  arrow 02 - Steel Tub  Search result for 74370';

    

    cookieCrumb = thisLine;

    /*
    cookieCrumb_number = Find("arrow", cookieCrumb, "1");
    merchClass = Find("arrow", cookieCrumb, comGroup);
    prodGroup = Find("arrow", cookieCrumb, comGroup);
    */

    /*between "Click..." and the first " - "*/
    comGroup_number  = fn_getValueZwischenPhrases(cookieCrumb,"Click to view items from:","-");
    writeOutput("comGroup_number:" & comGroup_number &"|<BR>");

	/*between the first dash and "arrow"*/
	comGroup_name    = fn_getValueZwischenPhrases(cookieCrumb,"-","arrow");
    writeOutput("comGroup_name:" & comGroup_name &"|<BR>");

	/*between arrow and pos of arrow + 4*/
	merchClass_number= fn_getValueZwischenPhrases(cookieCrumb,"arrow","4");
    writeOutput("merchClass_number:" & merchClass_number &"|<BR>");

	/*between above phrase + dash and pos of second arrow (by starting at merch# pos) but we gotta send length, so subtract the merch# pos of from the pos of second arrow */
	merchClass_name  = fn_getValueZwischenPhrases(cookieCrumb,
	                                              merchClass_number & " -",
	                                              /*position of second arrow                                    minus  position of merch# as well as its length and spaces*//*
	                                              Find("arrow",cookieCrumb,Find(merchClass_number,cookieCrumb))   -    Find(merchClass_number,cookieCrumb)-3-2);*/
                                                  "arrow",
                                                  Find(merchClass_number,cookieCrumb));
    writeOutput("merchClass_name:" & merchClass_name &"|<BR>");





    /*between above phrase + "  arrow" and third dash (by starting at pos of above phrase PLUS ITS LENGTH, IN CASE ABOVE PHRASE CONTAINS DASHES). here's is where I edited 
      the fucntion to accept rightSidePos..should prolly go back up and simpify previous stuff*/
    writeOutput("prodNum is BETWEEN THIS-->" & merchClass_number & " - " & merchClass_name & "  arrow " & "|<BR>");
    writeOutput("AND THIS-->" & " -" & "|<BR>");
    writeOutput("start looking for RIGHT phrase at this pos:" & Find(merchClass_number & " - " & merchClass_name,cookieCrumb) + Len(merchClass_number & " - " & merchClass_name) & "|<BR>");
	prodGroup_number = fn_getValueZwischenPhrases
                                                (
                                                    cookieCrumb,                                              //entireLine
    	                                            merchClass_number & " - " & merchClass_name & "  arrow ",                             //leftSidePhrase
    	                                            " -",                                                     //rightSidePhrase
                                                    Find(merchClass_number & " - " & merchClass_name,cookieCrumb) + Len(merchClass_number & " - " & merchClass_name)  //rightSidePhraseStatrPos
                                                );                               
    writeOutput("prodGroup_number:" & prodGroup_number &"|<HR>");




    /*starting between second "arrow " + prodGroup_number + " -" until the end of the line*/
    writeOutput("cookieCrumb:" & cookieCrumb &"|<BR>");
    writeOutput("leftSidePhrase:" & "arrow " & prodGroup_number & " - " &"|<br>");
    writeOutput("rightSidePhrase:" & Len(cookieCrumb) &"|<HR>");
	prodGroup_name   = fn_getValueZwischenPhrases(
                                                    /*entire line    */cookieCrumb, 
                                                    /*leftSidePhrase */"arrow " & prodGroup_number & " - ", 
                                                    /*rightSidePhrase*/Len(cookieCrumb));
</CFSCRIPT>

<CFOUTPUT>
    <B>cookieCrumb      </B>  |#cookieCrumb#|       <br>
    <B>comGroup_number  </B>  |#comGroup_number#|   <br>
    <B>comGroup_name    </B>  |#comGroup_name#| <br><br>
    <B>merchClass_number</B>  |#merchClass_number#| <br>
    <B>merchClass_name  </B>  |#merchClass_name#| <br><br>
    <B>prodGroup_number </B>  |#prodGroup_number#| <br>
    <B>prodGroup_name  </B>   |#prodGroup_name#| <br>
</CFOUTPUT>