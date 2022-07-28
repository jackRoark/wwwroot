<!--- ==========================================================================

Template:           admin_hotsheetsDisplayHeaders_EHTS.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               11/27/2004 

Description:        the table headers only of the display list 

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TR>
    <TD CLASS="header">row<BR>(EHTS row)</TD>
    
    <!---page 18 --->
	<TD CLASS="header">1<BR>rcrd<BR>ID</TD>
	<TD CLASS="header">2<BR>store<BR>#</TD>
	<TD CLASS="header">3<BR>chng<BR>ctral<BR>wrhs<BR>code</TD>
	<TD CLASS="header">4<BR>ace<BR>number</TD>
	<TD CLASS="header">5<BR>comm<BR>Group</TD>
	<TD CLASS="header">6<BR>description</TD>
	<TD CLASS="header">cost<BR>no HC</TD>
	<TD CLASS="header">cost<BR>yes HC</TD>
	<TD CLASS="header">7<BR>OMcost<BR>no HC</TD>
	<TD CLASS="header">OMcost<BR>yes HC</TD>
	<TD CLASS="header">8<BR>Level<BR>2<!---retail<BR>chk reg./<BR>matrix---></TD>
    
    <TD CLASS="header">9<BR>retail<BR>ace</TD>
	<TD CLASS="header">10<BR>units<BR>retail</TD>
	<TD CLASS="header" BGCOLOR="aliceblue">OM<BR>ace<BR>retail</TD>
	<TD CLASS="header">11<BR>mfg<BR> #</TD>
	<TD CLASS="header">12<BR>vendor<BR>#</TD>    
	<TD CLASS="header">13<BR>wrhs<BR>p.<BR>sfx</TD>
	<TD CLASS="header">14<br />OM<BR>rsc</TD>
	<TD CLASS="header">15<BR>om<BR>text</TD>
	<TD CLASS="header">16<BR>coded/<BR>blind</TD>
    
    <!---page 19 --->
    <TD CLASS="header">17<BR>merch<BR>class</TD>
	<TD CLASS="header">18<br />price<BR>strgy</TD>
	<TD CLASS="header">19<br />shelf<BR>seq</TD>
	<TD CLASS="header">20<br />excep<BR>marg</TD>
	<TD CLASS="header">21<br />wgt<BR>cube</TD>
    
    <TD CLASS="header">22<BR>retail<BR>tailrd</TD>
    <TD CLASS="header">OM<BR>retail<BR>tailrd</TD>
	<TD CLASS="header">price<BR>mode<BR>code</TD>
	<TD CLASS="header">24<br />margin<BR>actual</TD>
	<TD CLASS="header">
    <div class="couponcode">25<br />Item<br />Status<br />code<br />formerly:<br />m<BR>code
        <span class="coupontooltip">
            N = New Item<BR>
            Space = Active Item<BR>
            9 = Closeout Item<BR>
            C = Cancelled Item<BR>
            S = Cancelled for season<BR>
            T = Temporarily cancelled
        </span>
    </div></TD>
    
    <!---page 20 --->
    <TD CLASS="header"><SPAN STYLE="color:red">26<BR>change<BR>Code</SPAN></TD>
    <TD CLASS="header">27<BR>bulletin<BR>Code</TD>
    <TD CLASS="header"><SPAN STYLE="color:olive">28<BR>change<BR>Flag1<BR>(new)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:Maroon">29<BR>change<BR>Flag2<BR>(cost)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:green">30<BR>change<BR>Flag3<BR>(om)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:green">31<BR>change<BR>Flag4<BR>(mfgNum)</SPAN></TD>
    
    <!---page 21 --->
    <TD CLASS="header"><SPAN STYLE="color:green">32<BR>change<BR>Flag5<BR>(rtlUnts)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:blue">33<BR>change<BR>Flag6<BR>(cancld)</SPAN></TD>
    <TD CLASS="header" BGCOLOR="aliceblue"><SPAN STYLE="color:Maroon">34<BR>change<BR>Flag7<BR>(retailB)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:green">35<BR>change<BR>Flag8<BR>(merchCls)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:Maroon">36<BR>change<BR>Flag9<BR>(prcCode)</SPAN></TD>
    <TD CLASS="header"><SPAN STYLE="color:green">37<BR>change<BR>Flag10<BR>(prodGrp)</SPAN></TD>
    <TD CLASS="header">38<br />replacement<BR>Stock<BR>Number</TD>
    <TD CLASS="header">39<br /><SPAN STYLE="color:green">description<BR>Change<BR>Flag</SPAN></TD>
    <TD CLASS="header">40<br /><SPAN STYLE="color:Maroon">handling<BR>Charge<BR>Change<BR>Flag</SPAN></TD>
    <TD CLASS="header">41<br />defective<BR>Goods<BR>Change<BR>Flag</TD>
    
    <!---page 22 --->
    <TD CLASS="header">42<BR>defective<BR>Goods<BR>Code</TD>
    <TD CLASS="header">43<br />EHTS<BR>request<BR>Code</TD>
    <TD CLASS="header">44<br />variable<BR>Handling<BR>Charge</TD>
    <TD CLASS="header">45<br />variable<BR>Handling<BR>Charge<BR>Flag</TD>
    <TD CLASS="header">46<br />plugged<BR>Retail</TD>
    
    <TD CLASS="header"><SPAN STYLE="color:Maroon">47<BR>change<BR>Flag<BR>Price<BR>Strategy<BR>Code</SPAN></TD>
    <TD CLASS="header">48<br />change<BR>Flag<BR>Product<BR>Definition<BR>Code</TD>
    <TD CLASS="header">49<br />product<BR>Group<BR>Code</TD>
    <TD CLASS="header">50<br />product<BR>Definition<BR>Code</TD>
    <TD CLASS="header">51<br />central<BR>Warehouse<BR>Code</TD>
    
    <!---page 23 --->
    <TD CLASS="header">52<BR>release<BR>Of<BR>Software</TD>
    
</TR>