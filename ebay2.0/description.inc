    
        <CFINCLUDE TEMPLATE="description.css">
        <TABLE class="ab3Table">
            <TR>
                <TD class="ab3TD" ID="ab3TdHeader" colspan=2 align="center">
                    <IMG src="https://storage.googleapis.com/assets.buyhardwaresupplies.com/images/logo336_short.gif"
                        style="max-height: 60%;">
                </TD>
            </TR>
            <TR>
                <TD class="ab3TD" ID="ab3TitleItem" colspan=2>
                    <!--- full title over 80, no omtext --->
                    <CFOUTPUT query="q_singleDescItems">
                        #vc_title_fixedOver80#
                    </CFOUTPUT>
                    </TD>
            </TR>
            <TR>
                <TD class="ab3TD" ID="ab3TdImage">
                    <CFOUTPUT QUERY="q_imageFirst">
                        <IMG src="https://storage.googleapis.com/assets.zuhof.com/#vc_name#" ID="ab3Image">
                    </CFOUTPUT></TD>


                <TD class="ab3TD" ID="ab3IdDesc">
                    <DIV ID="ab3IDbullets"><BR>
                        <UL>
                            <CFOUTPUT query="q_longDesc">
                                <CFIF Left(vc_bulletText,1) IS "*">
                                    <LI style="list-style-type: none;">#vc_bulletText#</LI> 
                                <CFELSE>
                                    <LI>#vc_bulletText#</LI>             
                                </CFIF>    
                            </CFOUTPUT>
                            <CFOUTPUT query="q_tb_xmasLights_features">
                                <LI>Number of bulbs (lights): #q_longDesc.NumberLlights#
                                <CFIF Len(BulbColor) GT 0>
                                    <LI>Color of bulbs (lights): #q_longDesc.BulbColor#
                                </CFIF>
                                <CFIF Len(space) GT 0>
                                    <LI>Spacing between bulbs: #q_longDesc.space# inches
                                </CFIF>    
                                <CFIF Len(LenthApprox) GT 0>
                                    <LI>Lenth (appoximate): #q_longDesc.LenthApprox# feet
                                </CFIF>
                                <CFIF Len(q_longDesc.Max) GT 0>
                                    <LI>Maximum number of sets of this model that can be connected together: #q_longDesc.Max#
                                </CFIF>
                                <CFIF Len(q_longDesc.Wirecolor) GT 0>
                                    <LI>Color of wire: #q_longDesc.Wirecolor#
                                </CFIF>
                            </CFOUTPUT>
                        </UL>
                    </DIV>
                    <BR><BR><BR>
            </TR>
            <CFIF q_imageList.RecordCount GT 1>
                <TR>
                    <TD class="ab3TD" ID="ab3TdImagesMore" COLSPAN="2">
                        <DIV ID=ab3IdAdditionalImg>Additional images:</DIV><BR>
                        <DIV ID="ab3IDimagesList">
                        <CFOUTPUT query="q_imageList">
                            <IMG src="https://storage.googleapis.com/assets.zuhof.com/#vc_name#" ID="ab3ImagesMore"><BR><BR>
                        </CFOUTPUT>
                        </DIV>    
                    </TD>
                </TR>        
            </CFIF>
        </TABLE>

<!--- 
<PRE>
SOLARIZED   HEX 
base03  #002b36 darker  green
base02  #073642 dark    green
base01  #586e75 light   green 
base00  #657b83 lighter green
base0   #839496 
base1   #93a1a1 
base2   #eee8d5 light   beige
base3   #fdf6e3 lighter beige
yellow  #b58900 
orange  #cb4b16 
red     #dc322f 
magenta #d33682 
violet  #6c71c4 
blue    #268bd2 
cyan    #2aa198 
green   #859900 
</PRE> --->