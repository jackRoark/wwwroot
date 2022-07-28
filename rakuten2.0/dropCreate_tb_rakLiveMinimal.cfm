<!--- ==========================================================================

Template:           dropCreate_tb_rakLiveMinimal.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               rakuten 2.0
Date:               10/24/18 2:49P Wednesday

Description:        

Notes:              
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>Rak QP3</CFOUTPUT></TITLE>
<STYLE>
    BODY{font-family: verdana}
    HR{border:2px solid darkgreen;/*background-color: purple; height: 10px;*/}
    .fileInfo{color:darkgreen;font-weight:bold}
    .willDoThis{color:grat;font-size:11px;color:brown;}
</STYLE>
<cfset startTime = getTickCount() />

now it's: <CFOUTPUT>#DateFormat(Now(),"m/d/yy")#, #TimeFormat(Now(), "h:mmt")# </CFOUTPUT>
<SPAN class="willDoThis">(ignore anything in brown)</SPAN><HR>

<!--- 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111 --->
<CFIF IsDefined("URL.begin")>
    <CFSETTING requestTimeOut = "3000">
    <CFQUERY NAME="none" DATASOURCE="#application.bhs_inventory1#">
        IF OBJECT_ID('tb_rakLiveMinimal', 'U') IS NOT NULL
            DROP TABLE tb_rakLiveMinimal; 
        CREATE TABLE [dbo].[tb_rakLiveMinimal](
            [sku] [char](10) NULL,
            [base_SKU] [char](10) NULL,
            [name] [varchar](255) NULL,
            [price] [smallmoney] NULL,
            [MSRP] [smallmoney] NULL,
            [attribute_1] [char](1) NULL,
            [attribute_2] [char](1) NULL,
            [attribute_3] [char](1) NULL,
            [attribute_4] [char](1) NULL,
            [attribute_5] [char](1) NULL,
            [operator_for_quantity] [char](1) NULL,
            [quantity] [smallint] NULL
        ) 
    </CFQUERY>
    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_rakLiveMinimal
    </CFQUERY>  
    1.) Total rows in tb_rakLiveMinimal after dropCreate: <SPAN style="color:blue;font-weight:bolder"><CFOUTPUT>#q_success.numberOfRows#</CFOUTPUT></SPAN><BR>
    If the blue number above = 0, click button #2 below:
    <FORM method="post" action="dropCreate_tb_rakLiveMinimal.cfm?removed"> <!--- this once to remove URL.begin --->
        <INPUT type="submit" name="moveRename_prodMinimal"       value="2.) move-rename_prod-minimal"> <SPAN 
        class="willDoThis">(will move and rename)</SPAN>
    </FORM>
</CFIF>


<!--- 2222222222222222222222222222222222222222222222222222222222222222222222222222222222222 --->
<CFIF IsDefined("FORM.moveRename_prodMinimal")>
    <CFEXECUTE 
        NAME     ="C:\Z\bcp_feeds\rakuten\inventory\moveRename_product-minimal-YYYYMMDDnnnn.bat"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\bcp_feeds\rakuten\inventory\csv2tsv\" NAME="fileList_liveAll" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_liveAll">
        <CFIF FindNoCase("products-minimal-today.csv", name)>
            <SPAN class="fileInfo">#name#, #DateFormat(dateLastModified,"m/d/yy")#, #TimeFormat(dateLastModified, "h:mmt")#</SPAN><BR>
        </CFIF>
    </CFOUTPUT>
    2.) If above file has date from now, click button #3 below#:
    <FORM method="post">
        <INPUT type="submit" name="csv2tsv"                      value="3.) csv2tsv execute vbs"> <SPAN 
        class="willDoThis">(will convert to tsv)</SPAN>
    </FORM>
</CFIF> 

<!--- 3333333333333333333333333333333333333333333333333333333333333333333333333333333333333 --->
<CFIF IsDefined("FORM.csv2tsv")>
    3.) Wait for two green files to appear below. If they BOTH have today's date, click button 
    #4 at the bottom.<BR>
    <CFFLUSH>
    <CFEXECUTE 
        NAME     ="C:\Z\bcp_feeds\rakuten\inventory\csv2tsv\cd_then_vbs.cmd"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>

    <CFDIRECTORY ACTION="LIST" DIRECTORY="C:\Z\bcp_feeds\rakuten\inventory\csv2tsv\" NAME="fileList_liveAll" SORT="datelastmodified ASC" TYPE="file">
    <CFOUTPUT QUERY="fileList_liveAll">
        <CFIF FindNoCase("prod", name)>
            <SPAN class="fileInfo">#name#, #DateFormat(dateLastModified,"m/d/yy")#</SPAN><BR>
        </CFIF>
    </CFOUTPUT>
    <FORM method="post">
        <INPUT type="submit" name="runBcp_rakLiveMinimal_bat"                        value="4.) runBcp_rakLiveMinimal_bat"> <SPAN 
        class="willDoThis">(will fill table with products-minimal-today.tsv)</SPAN>
    </FORM>
</CFIF> 

<!--- 4444444444444444444444444444444444444444444444444444444444444444444444444444444444444 --->
<CFIF IsDefined("FORM.runBcp_rakLiveMinimal_bat")>
    4.) Wait about 25 seconds for instructions:....<BR><CFFLUSH>
    <CFEXECUTE 
        NAME     ="C:\Z\bcp_feeds\rakuten\inventory\runBcp_rakLiveMinimal.bat"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
        SELECT COUNT(*) AS numberOfRows
        FROM tb_rakLiveMinimal
    </CFQUERY>
    <TEXTAREA rows="1" cols="65" 
        onclick="this.select()" 
        READONLY
        style="color:darkgreen;font-weight:bold;background-color:lightgreen">
Total rows in tb_rakLiveMinimal after bcp in: <CFOUTPUT>#q_success.numberOfRows#</CFOUTPUT>
    </TEXTAREA><BR><!--- 
    IM Tony the green message from above, then click button #5 below#:
    <FORM method="post">
        <INPUT type="submit" name="price_rak"                    value="5.) price_rak"> <SPAN 
        class="willDoThis">(update QTY & prices in tb_rakConsoleAdd for when below pulls from it)</SPAN>
    </FORM> --->
    IM Tony the green message above.<BR><!--- , then click button #6 below:
        <FORM method="post">
            <INPUT type="submit" name="feed_qtyPrice_sql"            value="6.) feed_qtyPrice_sql"> <SPAN
            class="willDoThis">uses sqlcmd to run feed_qtyPrice_(((i))).sql which drops/creates/fills 
                    tb_rakLiveMinimal_temp_QPupdate from which to create rakFeedQP_rowsBottom.tsv afterwards</SPAN>
        </FORM> ---><!--- 
    This is the new stopping point for now. <BR> --->
    Close this window and go back to DT.
</CFIF>

<!--- 5555555555555555555555555555555555555555555555555555555555555555555555555555555555555 --->
<CFIF <!--- IsDefined("FORM.price_rak") AND  --->IsDefined("URL.nonZeroes")>
    5.) Wait about 5 minutes for table to appear, then read message below it:....<BR><CFFLUSH>
    <CFINCLUDE TEMPLATE="price_rak.cfm">
    IM Tony the pink message above, then click button #6 below:
    <FORM method="post" action="http://casequantitydiscount.com/rakuten2.0/dropCreate_tb_rakLiveMinimal.cfm?nonZeroes2">
        <INPUT type="submit" name="feed_qtyPrice_sql"            value="6.) feed_qtyPrice_sql"> <SPAN
        class="willDoThis">uses sqlcmd to run feed_qtyPrice_(((i))).sql which drops/creates/fills 
                tb_rakLiveMinimal_temp_QPupdate from which to create rakFeedQP_rowsBottom.tsv afterwards</SPAN>
    </FORM>
</CFIF>



<!--- 6666666666666666666666666666666666666666666666666666666666666666666666666666666666666 --->
<CFIF IsDefined("FORM.feed_qtyPrice_sql")>    
    6.) wait about 15 seconds, then see message under tan box: <BR><CFFLUSH><!--- 
    <CFINCLUDE the output text file/> ---><!--- 
    sqlcmd to run feed_qtyPrice_(((i))).sql to dropCreate tb_rakLiveMinimal_temp_QPupdate --->
    <CFEXECUTE 
        NAME     ="C:\Z\sqlcmd\sqlcmd__feed_qtyPrice.bat"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults"
        errorFile = "C:\Z\sqlcmd\error.txt">
    </CFEXECUTE>
    <TEXTAREA STYLE="width:400;height:100;background-color:wheat" readonly
        onclick="this.select()"><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
also wrote this to /rakuten2.0/sqlcmd_output.txt:
<CFINCLUDE template="/rakuten2.0/sqlcmd_output.txt">
response 6: feed_qtyPrice_(((i))).sql: (update QTY & prices in tb_rakConsoleAdd for when below pulls from it)
    </TEXTAREA><BR>
    IM Tony the tan message above, then click button #7 below#:
    <FORM method="post">
        <INPUT type="submit" name="runBcp_rakFeedQP_bat"                        value="7.) runBcp_rakFeedQP_bat"> <SPAN 
        class="willDoThis">(builds rakFeedQP_rowsBottom from tb_rakLiveMinimal_temp_QPupdate<BR>
        could be zero, non-zero or both)</SPAN>
    </FORM>
</CFIF>

<!--- 7777777777777777777777777777777777777777777777777777777777777777777777777777777777777 --->
<CFIF IsDefined("FORM.runBcp_rakFeedQP_bat")>
    7.)  wait for box to appear below:<BR><CFFLUSH>
    <!--- --*******************************7777777777777 --->
    <CFSET zeroOrNonZero = "C:\Z\bcp_feeds\rakuten\inventory\runBcp_rakFeedQP.bat">
    <CFIF IsDefined("URL.nonZeroes2")>
        <CFSET zeroOrNonZero = "C:\Z\bcp_feeds\rakuten\inventory\runBcp_rakFeedQP_nonZeroes.bat">
    </CFIF>    
    <CFEXECUTE 
        NAME     ="#zeroOrNonZero#"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <!--- *********************************7777777777777$ --->
    <TEXTAREA STYLE="width:400;height:300;background-color:#ffffcc" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
response 7 runBcp_rakFeedQP_bat was used to create rakFeedQP_rowsBottom.tsv
could've been zero, non-zero or both)</TEXTAREA><BR>
    IM Tony the yellow message above, then click this button:
    <FORM method="post">
        <INPUT type="submit" name="qtyPrice_appendTopRowAboveHeaders_bat"        value="8.) qtyPrice_appendTopRowAboveHeaders_bat"> <SPAN 
        class="willDoThis">(put two flat files together)</SPAN>
    </FORM>
</CFIF>

<!--- 8888888888888888888888888888888888888888888888888888888888888888888888888888888888888 --->
<CFIF IsDefined("FORM.qtyPrice_appendTopRowAboveHeaders_bat")>
    8.) Wait for box to appear, then read message below it:.... <BR><CFFLUSH>
    <!--- --*******************************8888888888888888 --->
    <CFSET zeroOrNonZero = "C:\Z\bcp_feeds\rakuten\inventory\qtyPrice_appendTopRowAboveHeaders.bat">
    <CFIF IsDefined("URL.nonZeroes2")>
        <CFSET zeroOrNonZero = "C:\Z\bcp_feeds\rakuten\inventory\qtyPrice_appendTopRowAboveHeaders_nonZeroes.bat">
    </CFIF>    
    <CFEXECUTE 
        NAME     ="#zeroOrNonZero#"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <!--- *********************************8888888888888888$ --->
    <TEXTAREA STYLE="width:400;height:300;background-color: #b3ffff" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
response 8: (qtyPrice_appendTopRowAboveHeaders_bat used to put together and put in ftp 
folder</TEXTAREA><BR>
    IM Tony the aqua message above, then click button #9 below:
    <FORM method="post">
        <INPUT type="submit" name="ftpSendPQ_bat"                               value="9.) ftpSendPQ_bat"> <SPAN 
        class="willDoThis">(this move-rename into ftp folder, then ftp via winscp)</SPAN>
    </FORM>    
</CFIF> 
<!--- 9999999999999999999999999999999999999999999999999999999999999999999999999999999999999 --->
<CFIF IsDefined("FORM.ftpSendPQ_bat")>
    9.) Wait for box to appear, then read message below it:.... <BR><CFFLUSH>
    <!--- --*******************************999999999999999999 --->
    <CFSET zeroOrNonZero = "C:\Z\bcp_feeds\rakuten\inventory\ftp\ftpSendPQ.bat">
    <CFIF IsDefined("URL.nonZeroes2")>
        <CFSET zeroOrNonZero = "C:\Z\bcp_feeds\rakuten\inventory\ftp\ftpSendPQ_nonZeroes.bat">
    </CFIF>    
    <CFEXECUTE 
        NAME     ="#zeroOrNonZero#"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <!--- *********************************999999999999999999$ --->
    <TEXTAREA STYLE="width:400;height:300;background-color:violet" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
response 9: moved, renamed, ftp'd</TEXTAREA><BR>
    IM Tony the violet message above, then click button #10 below:
    <FORM method="post">
        <INPUT type="submit" name="ftpGet_checkFirst_bat"                       value="10.) ftpGet_checkFirst_bat"> <SPAN
        class="willDoThis">(check if resp ready)</SPAN>
    </FORM>
</CFIF>
<!--- 10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10  10--->
<CFIF IsDefined("FORM.ftpGet_checkFirst_bat")>
    10.) wait for box, read below it...: <BR><CFFLUSH>
    <CFEXECUTE 
        NAME     ="C:\Z\bcp_feeds\rakuten\inventory\ftp\ftpGetPQ_checkFirst.bat"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <TEXTAREA STYLE="width:400;height:300;background-color:ffb380" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT></TEXTAREA><BR>
    IM Tony the orange message above.<BR>

    Done with 
    <CFIF IsDefined("URL.nonZeroes")>
        <B>Rak QP3 - Non-Zeroes</B>.
    <CFELSE>
        <B>Rak QP3 - Zeroes</B>.
    </CFIF> 
    <BR>
    Close this window and go back to DT.
<!--- 
    <FORM method="post">
        <INPUT type="submit" name="ftpGet_checkFirst_bat"                       value="11.) ftpGet_checkFirst_bat again"> <SPAN
        class="willDoThis">(check AGAIN to see if resp ready yet)</SPAN>
    </FORM>
    11.) if above says, asdf. if not, try #10 again in half an hour
    <FORM method="post">
        <INPUT type="submit" name="ftpGet_bat"                                  value="12.) ftpGet_bat">  <SPAN
        class="willDoThis">get resp file</SPAN>
    </FORM> --->
</CFIF>
<!--- 12 12 12 12 12 12 12 12 12 1212 12 12 12 12 12 12 12 12 12 12 12 12 12 12 12 12 12 12 --->
<CFIF IsDefined("FORM.ftpGet_bat")>
    12) wait: <BR><CFFLUSH>
    <CFEXECUTE 
        NAME     ="C:\Z\bcp_feeds\rakuten\inventory\ftp\ftpGetPQ.bat"
        TIMEOUT  ="420" 
        VARIABLE ="var_cmdLineResults">
    </CFEXECUTE>
    <CFSET qtyPrice_today_YYMMDD = "C:\Z\bcp_feeds\rakuten\inventory\ftp\qtyPrice_today_" & DateFormat(Now(),"yymmdd") & ".resp">
    <CFFILE ACTION="READ" FILE="#qtyPrice_today_YYMMDD#" VARIABLE="file_todaysResp">
    <TEXTAREA STYLE="width:400;height:300;background-color:violet" readonly
        onclick="this.select()" ><CFOUTPUT>#var_cmdLineResults#</CFOUTPUT>
response 12: received resp file
<CFOUTPUT>#file_todaysResp#</CFOUTPUT></TEXTAREA><BR>
CFFILE read<BR>
In the box above, make sure there all were successful
</CFIF>



<HR>
<!--- 
    <FORM method="post" action="dropCreate_tb_rakLiveMinimal.cfm?removed"> <!--- this once to remove URL.begin --->
        <INPUT type="submit" name="moveRename_prodMinimal"       value="2.) move-rename_prod-minimal"> <SPAN 
        class="willDoThis">(will move and rename)</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="csv2tsv"                                     value="3.) csv2tsv execute vbs"><SPAN 
        class="willDoThis">(will convert to tsv)</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="runBcp_rakLiveMinimal_bat"                   value="4.) runBcp_rakLiveMinimal_bat"><SPAN 
        class="willDoThis">(will fill table with products-minimal-today.tsv)</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="price_rak"                                   value="5.) price_rak"> <SPAN 
        class="willDoThis">(update QTY & prices in tb_rakConsoleAdd for when below pulls from it)</SPAN>
    </FORM>
    <FORM method="post">
        <INPUT type="submit" name="feed_qtyPrice_sql"                           value="6.) feed_qtyPrice_sql"> <SPAN
        class="willDoThis">uses sqlcmd to run feed_qtyPrice_(((i))).sql which drops/creates/fills 
                tb_rakLiveMinimal_temp_QPupdate from which to create rakFeedQP_rowsBottom.tsv afterwards</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="runBcp_rakFeedQP_bat"                        value="7.) runBcp_rakFeedQP_bat"> <SPAN 
        class="willDoThis">(builds rakFeedQP_rowsBottom from tb_rakLiveMinimal_temp_QPupdate<BR>
        could be zero, non-zero or both)</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="qtyPrice_appendTopRowAboveHeaders_bat"       value="8.) qtyPrice_appendTopRowAboveHeaders_bat"> <SPAN 
        class="willDoThis">(put two flat files together</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="ftpSendPQ_bat"                               value="9.) ftpSendPQ_bat"> <SPAN 
        class="willDoThis">(this will ftp via winscp)</SPAN>
    </FORM>    

    <FORM method="post">
        <INPUT type="submit" name="ftpGet_checkFirst_bat"                       value="10.) ftpGet_checkFirst_bat"> <SPAN
        class="willDoThis">(check if resp ready)</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="ftpGet_checkFirst_bat"                       value="11.) ftpGet_checkFirst_bat again"> <SPAN
        class="willDoThis">(check AGAIN to see if resp ready yet)</SPAN>
    </FORM>

    <FORM method="post">
        <INPUT type="submit" name="ftpGet_bat"                                  value="12.) ftpGet_bat">  <SPAN
        class="willDoThis">get resp file</SPAN>
    </FORM>
 --->


<SPAN class="willDoThis"><cfoutput>That took #(getTickCount()-startTime)#ms!</cfoutput></SPAN>

