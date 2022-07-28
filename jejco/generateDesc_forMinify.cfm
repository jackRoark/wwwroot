<CFQUERY NAME="q_bulletsMake" DATASOURCE="#application.bhs_inventory1#">
    
SELECT * 
    --WeightInOunces
    --ValueInUSD
    --Barcode
    --SKU 
    --ItemName
    --ItemDescription
    --desc
    --BulbColor 
    --NumberLlights
    --space
    --LenthApprox
    --Wirecolor 
    --Max
    --bareTitle
    --b_reel



    FROM tb_xmasLights
</CFQUERY>

<CFLOOP query="q_bulletsMake">
    <CFSAVECONTENT variable="var_desc"><SPAN style="font-size:135%;font-weight:bold"><CFOUTPUT>#ItemDescription#</CFOUTPUT></SPAN><BR><BR><BR><B>PRODUCT DETAILS</B> <BR> <BR><CFQUERY NAME="q_longDesc" DATASOURCE="#application.bhs_inventory1#"> SELECT * FROM tb_longDesc_jejco WHERE ti_descNumber=#desc# </CFQUERY><UL><CFOUTPUT query="q_longDesc"><CFIF Left(vc_bulletText,1) IS "*"><LI style="list-style-type: none;">#vc_bulletText#</LI><CFELSE><LI>#vc_bulletText#</LI></CFIF></CFOUTPUT><CFOUTPUT><LI>Number of bulbs (lights): #NumberLlights# <CFIF Len(BulbColor) GT 0><LI>Color of bulbs (lights): #BulbColor# </CFIF><CFIF Len(space) GT 0><LI>Spacing between bulbs: #space# inches </CFIF><CFIF Len(LenthApprox) GT 0><LI>Lenth (appoximate): #LenthApprox# feet </CFIF><CFIF Len(Max) GT 0><LI>Maximum number of sets of this model that can be connected together: #Max# </CFIF></CFOUTPUT></UL></CFSAVECONTENT>
    <CFQUERY NAME="u_desc" DATASOURCE="#application.bhs_inventory1#">
        UPDATE tb_xmasLights
        SET vc_desc = '<CFOUTPUT>#var_desc#</CFOUTPUT>'
        WHERE SKU = '<CFOUTPUT>#q_bulletsMake.SKU#</CFOUTPUT>'
    </CFQUERY>
    yup <CFOUTPUT><B>#SKU#</B><BR>#var_desc#</CFOUTPUT><BR>
    <CFFLUSH>
</CFLOOP>
