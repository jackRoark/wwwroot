<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
    SELECT COUNT(*) AS numberOfRows
    FROM tb_detail4
</CFQUERY> 
<TEXTAREA rows="1" cols="50" 
    onclick="this.select()" 
     READONLY
    style="color:darkgreen;font-weight:bold;background-color:lightgreen">
fresh rows in tb_4 --> <CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT> (9) compare to above
</TEXTAREA>