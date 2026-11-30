<STYLE>
    A.linksInDiv,A.linksInDiv:visited{color:black;text-decoration:underline;}
    A.linksInDiv:hover{color:red;text-decoration:none}
    .TD_menu{padding:3;font-family:tahoma;font-size:11px}
    /* MENU label: white box so it stays readable on any page background (incl. dark mode) */
    A.menuLink{background:#fff;color:#000;padding:1px 4px;z-index:1000}

    /* dropdown: white background, black text, and immune to the host page's table/td/tr rules.
       #linksDiv in every selector (ID specificity) beats the page's th,td / tbody tr:nth-child(even) / table rules. */
    #linksDiv{background-color:#fff !important;color:#000;z-index:1000;line-height:normal;text-align:left;box-shadow:0 2px 6px rgba(0,0,0,.25)}
    #linksDiv table{width:auto;border-collapse:separate;border-spacing:0;background:#fff;font-size:11px;margin:0}
    #linksDiv tr,#linksDiv tr:nth-child(even){background:#fff}
    #linksDiv td,#linksDiv .TD_menu{background:#fff;color:#000;padding:3px;border:0;min-width:0;white-space:normal;text-align:left;font-family:tahoma,sans-serif;font-size:11px}

    /* don't print the menu */
    @media print{A.menuLink,#linksDiv{display:none !important}}
</STYLE>
<A HREF="##" CLASS="menuLink"
    onmouseover="getElementById('linksDiv').style.visibility='visible'"
    style="position: absolute;left:2px;top:0;
           font-family:verdana;font-size:10px;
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
<TR>
    <TD class="TD_menu"></TD>
    <TD class="TD_menu">
        <A HREF="/opa/priceSheets/copper.cfm" CLASS="linksInDiv" TARGET="_top">price sheet - copper</A>
    </TD>
</TR>
<TR>
    <TD class="TD_menu"></TD>
    <TD class="TD_menu">
        <A HREF="/opa/priceSheets/pvcLength.cfm" CLASS="linksInDiv" TARGET="_top">price sheet - pvc - by-the-length</A>
    </TD>
</TR>
<TR>
    <TD class="TD_menu">&nbsp;</TD>
    <TD class="TD_menu">
        <A HREF="/opa/priceSheets/pvcFoot.cfm" CLASS="linksInDiv" TARGET="_top">price sheet - pvc - by-the-foot</A>
    </TD>
</TR>
    </TABLE>
</DIV>