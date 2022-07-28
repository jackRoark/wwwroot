mehh...just convert the xlsx to csv from the command line
<CFSETTING requestTimeOut = "25200">
<!--- <Cfset FilePath = "C:\_\CSVsAsDbs\test_ibm.csv"> --->
<Cfset FilePath = "Z:\cats\BHS\Category1\10_46.xlsx">

<cfquery name="q_xlsxData" datasource="dsn_excel_cat1">
    SELECT *
    FROM [Export$]
    IN '#FilePath#' 'Excel 12.0 Xml;HDR=YES'
</cfquery>

<CFDUMP VAR="#q_xlsxData.RecordCount#"></CFDUMP> 


<CFSPREADSHEET
        action = "read"
        src = "#FilePath#"
        query = "queryObject_cfspreadsheet"<!--- 
        format = "csv"
        headerrow = "4"
        excludeHeaderRow = "true"
        sheet = "1"
        rows = "5-100000"
        columns ="1-5" --->
        >
        <!--- 
<CFDUMP VAR="#queryObject_cfspreadsheet#"></CFDUMP>  --->
recordcount:<CFDUMP var="#queryObject_cfspreadsheet.RecordCount#" />