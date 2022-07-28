test
<CFSPREADSHEET
        action = "read"
        src = "C:\temp\150909_MasterCrossReference.xlsx"
        query = "queryObject_cfspreadsheet"<!--- 
        headerrow = "4"
        excludeHeaderRow = "true"
        sheet = "1"
        rows = "5-100000"
        columns ="1-5" --->
        >

<CFDUMP var="#queryObject_cfspreadsheet#" /><!--- 
recordcount:<CFDUMP var="#queryObject_cfspreadsheet.RecordCount#" /><BR> --->
<CFSET thisMaxRows = queryObject_cfspreadsheet.RecordCount - 8><!--- 
thisMaxRow<CFDUMP var="#thisMaxRows#" /> --->
<!--- 

<CFQUERY  dbtype="query" name="detail">  
    select DISTINCT  [Deliverable Unit] AS DeliverableUnit
    FROM queryObject_cfspreadsheet
    
</CFQUERY>


<CFOUTPUT query="">#DeliverableUnit#<BR></CFOUTPUT> --->

<!--- 
    <CFOUTPUT query="queryObject_cfspreadsheet">
       #[Deliverable Unit]#
    </CFOUTPUT>
 --->