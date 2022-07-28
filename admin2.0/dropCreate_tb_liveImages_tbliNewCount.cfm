<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFQUERY NAME="q_success" DATASOURCE="#application.bhs_inventory1#">
    SELECT COUNT(*) AS numberOfRows
    FROM tb_liveImages
</CFQUERY> 
<TEXTAREA rows="1" cols="50" 
    onclick="this.select()" 
     READONLY
    style="color: #666600;font-weight:bold;background-color:#ffffcc">
fresh rows in tb_liveImages --> <CFOUTPUT>#NumberFormat(q_success.numberOfRows,'___,__,___')#</CFOUTPUT>
</TEXTAREA>