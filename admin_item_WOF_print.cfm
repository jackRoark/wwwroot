<!--- ==========================================================================

Template:            
Author:              
Site:                
Date:               4/28/2009  

Description:        

Notes:              from thankYou_printThisInvoice.cfm 
                        
=========================================================================== --->
    <CFSET tuesdayOrder = "4/28/09">


<CFINCLUDE TEMPLATE="notPublic.inc"> <!--- 
<CFDUMP VAR="#URL#"> --->
<CFINCLUDE TEMPLATE="udf_cleanFormat.cfm">
<CFPARAM NAME="insertQ" DEFAULT="no">
<CFPARAM NAME="alreadyInserted" DEFAULT="no">



<HTML>
<HEAD>
<TITLE>WOF - Print</TITLE>
<SCRIPT LANGUAGE="JavaScript" TYPE="text/javascript" SRC="printThisPage.js"></SCRIPT>

<STYLE>
    BODY{10 10 10 10;font-family:tahoma;font-size:11px}
    TD      {padding:4;font-family:tahoma;font-size:11px;xtext-align:center}
    .TDmoney{padding:4;font-family:tahoma;font-size:11px;text-align:right}
    .textBox_small{font-size:10px;font-family:tahoma;text-align:right;
                            border-left:1px solid black;
                            border-top:1px solid black;
                            border-right:1px solid #cccccc;
                            border-bottom:1px solid #cccccc}
</STYLE>

</HEAD>
<BODY ONLOAD="printThisPage()">

</BODY>
</HTML>




                    document.getElementById("id_iframe_printMoved").focus();
                    document.getElementById("id_iframe_printMoved").print(); = theWholeThing;