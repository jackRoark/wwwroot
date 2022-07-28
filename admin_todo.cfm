<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html>
<head>
<title>bhs todo</title>
<style>
SELECT,OPTION,INPUT,TD{font-family:verdana;font-size:13px;}
SELECT{width:370;height:750;border:1px solid #FF9933}
OPTION{border:1px solid #FF9933}

</style>
<script language="JavaScript" src="sort.js"></script>
<SCRIPT>
    function submit4(){
        selectall('code');selectall('tday');selectall('misc');selectall('trsh');
        document.name_form.submit();
    }
</SCRIPT>
</head>

<body>
<FORM NAME="name_form" method="post" action="">
<TABLE CELLPADDING="0" CELLSPACING="0" BORDER="1" BORDERCOLORDARK="white" BORDERCOLORLIGHT="cccccc">
    <TR>
        <TD VALIGN="top">
            <DIV ALIGN="center">code</DIV>
            <SELECT name="code" multiple="multiple" id="code" onmousewheel="mousewheel(this);" ondblclick="selectnone(this);">
                <CFQUERY NAME="q_todos" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_todo
                    WHERE vc_group = 'code'
                    ORDER BY in_sort
                </CFQUERY>	
                <CFOUTPUT QUERY="q_todos">
                    <OPTION value="#pk_todoID#" id="" TITLE="#vc_desc#">#vc_desc#<!---  ID:#pk_todoID# SORT:#in_sort# ---></option>
                </CFOUTPUT>
            </SELECT><BR>
            <input type="button" value="Add"  title="Add" onclick="additem('code',prompt('WaddaYaGottaDo? CODE','admin:'));submit4()">
            <input type="button" value="Trash" onclick="selectUser(document.name_form.code,document.name_form.trsh);submit4()" title="Remove">
            <input type="button" value="Up" onclick="up('code');" title="Up">
            <input type="button" value="Down" onclick="down('code');" title="Down"><BR>
            <input type="button" value="Top" onclick="top('code');" title="Top">
            <input type="button" value="Bottom" onclick="bottom('code');" title="Bottom">
            <input type="button" value="Sort" onclick="listsort('code',0, false, true);" title="Sort">
            <INPUT TYPE="button" VALUE="Save" onclick="submit4()"></TD>
        <TD VALIGN="top" STYLE="padding-top:40">
            <input type="button" name="push" value=">>"  onClick="selectUser(document.name_form.code,document.name_form.tday)">
            <BR>
            <input type="button" name="pull" value="<<" onClick="selectUser(document.name_form.tday,document.name_form.code)"></TD>
        <TD VALIGN="top">
            <DIV ALIGN="center">today</DIV>
            <SELECT name="tday" multiple="multiple" id="tday" onmousewheel="mousewheel(this);" ondblclick="selectnone(this);" STYLE="height:350;font-weight:bold">
                <CFQUERY NAME="q_todos" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_todo
                    WHERE vc_group = 'tday'
                    ORDER BY in_sort
                </CFQUERY>	
                <CFOUTPUT QUERY="q_todos">
                    <OPTION value="#pk_todoID#" id="" TITLE="#vc_desc#">#vc_desc#<!---  ID:#pk_todoID# SORT:#in_sort# ---></option>
                </CFOUTPUT>
            </SELECT>
            <DIV ALIGN="center" STYLE="z-index:3">
                <input type="button" value="Add"  title="Add" onclick="additem('tday',prompt('WaddaYaGottaDo? tday','admin:'));submit4()">
                <input type="button" value="Trash" onclick="selectUser(document.name_form.tday,document.name_form.trsh);submit4()" title="Remove">
                <input type="button" value="Up" onclick="up('tday');" title="Up">
                <input type="button" value="Down" onclick="down('tday');" title="Down">
                <input type="button" value="Top" onclick="top('tday');" title="Top">
                <input type="button" value="Bottom" onclick="bottom('tday');" title="Bottom">
                <input type="button" value="Sort" onclick="listsort('tday',0, false, true);" title="Sort"><BR>
                <INPUT TYPE="button" VALUE="Save" onclick="submit4()" STYLE="width:100;height:25">
            </DIV>
            <iframe src="http://www.google.com/calendar/embed?showTitle=0&amp;height=500&amp;wkst=1&amp;bgcolor=%23FFFFFF&amp;color=%235229A3&amp;color=%23A32929&amp;ctz=America%2FNew_York" style=" border-width:0 " width="400" height="500" frameborder="0" scrolling="no"></iframe>
            </TD>
        <TD VALIGN="top" STYLE="padding-top:40">
            <INPUT type="button" name="push" value=">>"  onClick="selectUser(document.name_form.tday,document.name_form.misc)">
            <BR>
            <INPUT type="button" name="pull" value="<<" onClick="selectUser(document.name_form.misc,document.name_form.tday)"></TD>
        <TD VALIGN="top">
            <DIV ALIGN="center">misc</DIV>
            <select name="misc" multiple="multiple" id="misc" onmousewheel="mousewheel(this);" ondblclick="selectnone(this);">
                <CFQUERY NAME="q_todos" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_todo
                    WHERE vc_group = 'misc'
                    ORDER BY in_sort
                </CFQUERY>	
                <CFOUTPUT QUERY="q_todos">
                    <OPTION value="#pk_todoID#" id="">#vc_desc#</option>
                </CFOUTPUT>
            </SELECT><BR>
            <input type="button" value="Add"  title="Add" onclick="additem('misc',prompt('WaddaYaGottaDo? misc',''));submit4()">
            <input type="button" value="Trash" onclick="selectUser(document.name_form.misc,document.name_form.trsh);submit4()" title="Remove">
            <input type="button" value="Up" onclick="up('misc');" title="Up">
            <input type="button" value="Down" onclick="down('misc');" title="Down"><BR>
            <input type="button" value="Top" onclick="top('misc');" title="Top">
            <input type="button" value="Bottom" onclick="bottom('misc');" title="Bottom">
            <input type="button" value="Sort" onclick="listsort('misc',0, false, true);" title="Sort">
            <INPUT TYPE="button" VALUE="Save" onclick="submit4()"></TD>
    </TR>
    <TR>
        <TD COLSPAN="5">
            <SELECT NAME="trsh">
                <CFQUERY NAME="q_todos" DATASOURCE="#application.bhsOrderInfo1#">
                    SELECT *
                    FROM tb_todo
                    WHERE vc_group = 'trsh'
                    ORDER BY in_sort
                </CFQUERY>	
                <CFOUTPUT QUERY="q_todos">
                    <OPTION value="#pk_todoID#" id="">#vc_desc#</option>
                </CFOUTPUT>
            </SELECT></TD>
    </TR>
</TABLE>
</FORM>

<CFIF IsDefined("FORM.CODE")<!---  OR IsDefined("FORM.tday") OR IsDefined("FORM.misc") --->><!--- 
    <CFDUMP VAR="#FORM#"> --->
    <CFSET thisList = FORM.CODE & "," & FORM.TDAY & "," & FORM.MISC & "," & FORM.TRSH><!--- 
    <CFDUMP VAR="#thisList#"><BR> --->
    <CFSET counter = 1> 
    <CFLOOP INDEX="i" LIST="#thisList#">
        
        <!--- since values are groupID, extract ID --->
        <CFSET idOnly = RemoveChars(i,1,4)>
        <CFSET groupOnly = Left(i,4)>
        
        <CFIF Left(idOnly,7) NEQ "newItem">
            <CFOUTPUT>
                <CFQUERY NAME="u_todos" DATASOURCE="#application.bhsOrderInfo1#">
                    UPDATE tb_todo
                    SET 
                        in_sort = #counter#, 
                        vc_group = '#groupOnly#'
                    WHERE pk_todoID = #idOnly#
                </CFQUERY>
                <CFSET counter = counter + 1>
            </CFOUTPUT>
        <CFELSE>
            <CFQUERY NAME="i_todos" DATASOURCE="#application.bhsOrderInfo1#">
                INSERT tb_todo(
                    vc_group,
                    in_sort,
                    vc_desc,
                    sdt_dateEntered
                )
                VALUES(
                    '#groupOnly#',
                    #counter#,
                    '#RemoveChars(i,1,11)#',
                    '#DateFormat(CreateODBCDateTime(Now()),"m/d/yy")#'                       
                )
            </CFQUERY>
            <CFSET counter = counter + 1>
        </CFIF>
    </CFLOOP>
    <SCRIPT>location.href = 'http://buyhardwaresupplies.com/admin_todo.cfm'; </SCRIPT>
<CFELSE>
    NO UPDATE<BR><!--- 
    <CFDUMP VAR="#FORM#"> --->
</CFIF>

</body>
</html>
