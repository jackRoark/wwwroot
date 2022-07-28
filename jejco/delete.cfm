    
<CFSAVECONTENT variable="var_desc">
<CFOUTPUT>#ItemDescription#
<BR>
</CFOUTPUT>
<CFQUERY NAME="q_longDesc" DATASOURCE="#application.bhs_inventory1#"> SELECT * FROM tb_longDesc_jejco WHERE ti_descNumber=#desc# </CFQUERY>
<UL>
<CFOUTPUT query="q_longDesc">
<CFIF Left(vc_bulletText,1) IS "*">
<LI style="list-style-type: none;">#vc_bulletText#</LI>
<CFELSE>
<LI>#vc_bulletText#</LI>
</CFIF>
</CFOUTPUT>
<CFOUTPUT>
<LI>Number of bulbs (lights): #NumberLlights# 
<CFIF Len(BulbColor) GT 0>
<LI>Color of bulbs (lights): #BulbColor# 
</CFIF>
<CFIF Len(space) GT 0>
<LI>Spacing between bulbs: #space# inches 
</CFIF>
<CFIF Len(LenthApprox) GT 0>
<LI>Lenth (appoximate): #LenthApprox# feet 
</CFIF>
<CFIF Len(Max) GT 0>
        <LI>Maximum number of sets of this model that can be connected together: #Max# 
        </CFIF>
</CFOUTPUT>
</UL>
</CFSAVECONTENT>