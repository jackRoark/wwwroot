<!--- 
  Filename:     NextNIncludeBackNext.cfm
  Created by:   Nate Weiss (NMW)
  Purpose:      Displays Back and Next links for record navigation
  Please Note:  Included by the NextN.cfm templates in this folder
--->

<!--- Provide Next/Back links --->
<CFOUTPUT>
  <!--- Show link for Back, if appropriate --->
  <CFIF StartRowBack GT 0>
    <A HREF="#CGI.SCRIPT_NAME#?StartRow=#StartRowBack#">
      previous #RowsPerPage# items</A>
  </CFIF>
  <!--- Show link for Next, if appropriate --->
  <CFIF StartRowNext LTE TotalRows>
    <A HREF="#CGI.SCRIPT_NAME#?StartRow=#StartRowNext#">
      Next #RowsPerPage# items</A>
  </CFIF>
</CFOUTPUT>