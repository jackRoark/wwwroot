<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
    SELECT COUNT(*) AS numberOfRows
    FROM tb_detail6
</CFQUERY> 
<TEXTAREA rows="1" cols="35" 
    onclick="this.select()" 
    readonly="readonly"
    style="color:blue;font-weight:bold;background-color:aliceblue">
fresh rows in tb_6 --> <CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT> (12)
</TEXTAREA>