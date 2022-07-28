<STYLE>
    A.linksInDiv,A.linksInDiv:visited{color:black;text-decoration:underline;}
    A.linksInDiv:hover{color:red;text-decoration:none}
    .TD_menu{padding:3;font-family:tahoma;font-size:11px}
</STYLE>
<A HREF="##" 
    onmouseover="getElementById('linksDiv').style.visibility='visible'"
    style="position: absolute;left:2;top:0;
           font-family:verdana;font-size:10;
           color:black;;text-decoration:none">MENU</A>

<DIV ID="linksDiv" 
    STYLE="position:absolute;visibility:hidden;
        left:0;top:0;
        background-color:aliceblue;
        border:1px solid gray;
        font-family:tahoma;font-size:11px;
        padding:3"
    ONMOUSEOUT="this.style.visibility='hidden';"
    ONMOUSEOVER="this.style.visibility='visible';">
    <TABLE CELLPADDING="0" CELLSPACING="0" BORDER="0" STYLE="background-color:none;background-color:aliceblue">
        <TR>
            <TD class="TD_menu">
                <A HREF="/admin_item_wof_frameset.cfm" CLASS="linksInDiv" TARGET="_top">WOF</A>
            <TD class="TD_menu">
                Warehouse Order Form
        </TR>
        <TR>
            <TD class="TD_menu">
                <A HREF="/opa/wof2/SR_MD_downUp.cfm"   CLASS="linksInDiv" TARGET="_top">DU</A>
            </TD>
            <TD class="TD_menu">
                Download/Upload Stock Reserve & MD
            </TD>
        </TR><!--- 
        <TR>
            <TD class="TD_menu">
                <A HREF="javascript:void()"   CLASS="linksInDiv" TARGET="_top">MD</A>
            </TD>
            <TD class="TD_menu">
                Print MD (coming 2019)
            </TD>
        </TR> --->
    </TABLE>
</DIV>